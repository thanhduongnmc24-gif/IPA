import SwiftUI
import UIKit
import Photos

// MARK: - Trợ giúp tự động sao chép Nội dung Báo cáo & xuất tệp JPEG chuẩn cho Zalo Share Extension

private enum TroGiupBaoCaoChiaSe {
    @discardableResult
    static func saoChepNoiDungBaoCaoHienTai() -> String {
        let duLieu = KhoDuLieu.dungChung.duLieuBaoCao
        var vanBan = duLieu.noiDungMau.trimmingCharacters(in: .whitespacesAndNewlines)
        if vanBan.isEmpty {
            let homNay = Date()
            let goiY = TienIchLich.xacDinhKipTheoLich(cho: homNay)
            let tongSo = duLieu.tongSoNhanVien.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? "9" : duLieu.tongSoNhanVien
            let diLam = "\(max(0, (Int(tongSo) ?? 9) - TienIchLich.demSoNguoiNghiTrongLich(cho: homNay)))"
            vanBan = DuLieuBaoCaoTBM.taoVanBanMacDinh(
                kip: goiY.kip,
                ngay: homNay,
                diLam: diLam,
                tongSo: tongSo
            )
        }
        if !vanBan.isEmpty {
            UIPasteboard.general.string = vanBan
        }
        return vanBan
    }

    /// Xuất danh sách UIImage thành các tệp .jpg tạm có kích thước tối ưu để Zalo gom gửi chung 1 cụm ảnh + 1 lời nhắn duy nhất
    static func xuatTepTamChoChiaSe(images: [UIImage]) -> [URL] {
        let fm = FileManager.default
        let thuMucTam = fm.temporaryDirectory.appendingPathComponent("TimeMarkShareBatch", isDirectory: true)
        try? fm.removeItem(at: thuMucTam)
        try? fm.createDirectory(at: thuMucTam, withIntermediateDirectories: true)

        let dauThoiGian = Int(Date().timeIntervalSince1970)
        var ketQua: [URL] = []

        for (idx, img) in images.enumerated() {
            let anhChuan = thuNhoNeuCan(img, maxCanh: 2048)
            guard let data = anhChuan.jpegData(compressionQuality: 0.88) else { continue }
            let tenTep = String(format: "TimeMark_%d_%02d.jpg", dauThoiGian, idx + 1)
            let url = thuMucTam.appendingPathComponent(tenTep)
            if (try? data.write(to: url, options: .atomic)) != nil {
                ketQua.append(url)
            }
        }
        return ketQua
    }

    private static func thuNhoNeuCan(_ img: UIImage, maxCanh: CGFloat) -> UIImage {
        let maxHienTai = max(img.size.width, img.size.height)
        guard maxHienTai > maxCanh else { return img }
        let tiLe = maxCanh / maxHienTai
        let kichThuocMoi = CGSize(
            width: max(1, round(img.size.width * tiLe)),
            height: max(1, round(img.size.height * tiLe))
        )
        let format = UIGraphicsImageRendererFormat.default()
        format.scale = 1.0
        format.opaque = true
        let renderer = UIGraphicsImageRenderer(size: kichThuocMoi, format: format)
        return renderer.image { _ in
            img.draw(in: CGRect(origin: .zero, size: kichThuocMoi))
        }
    }
}

// MARK: - Quản lý đọc toàn bộ ảnh trong Thư viện iPhone (PhotoKit)

final class ThuVienAnhManager: ObservableObject {
    @Published var assets: [PHAsset] = []
    @Published var trangThaiQuyen: PHAuthorizationStatus = PHPhotoLibrary.authorizationStatus(for: .readWrite)

    private let imageManager = PHCachingImageManager()
    private let thumbCache = NSCache<NSString, UIImage>()

    init() {
        thumbCache.countLimit = 300
    }

    func yeuCauQuyenVaNap() {
        let status = PHPhotoLibrary.authorizationStatus(for: .readWrite)
        trangThaiQuyen = status
        if status == .authorized || status == .limited {
            napDanhSachAnh()
        } else if status == .notDetermined {
            PHPhotoLibrary.requestAuthorization(for: .readWrite) { [weak self] newStatus in
                DispatchQueue.main.async {
                    self?.trangThaiQuyen = newStatus
                    if newStatus == .authorized || newStatus == .limited {
                        self?.napDanhSachAnh()
                    }
                }
            }
        }
    }

    func napDanhSachAnh() {
        DispatchQueue.global(qos: .userInitiated).async { [weak self] in
            let options = PHFetchOptions()
            options.sortDescriptors = [NSSortDescriptor(key: "creationDate", ascending: false)]
            options.predicate = NSPredicate(format: "mediaType == %d", PHAssetMediaType.image.rawValue)
            let ketQua = PHAsset.fetchAssets(with: options)
            var ds: [PHAsset] = []
            ds.reserveCapacity(ketQua.count)
            ketQua.enumerateObjects { asset, _, _ in
                ds.append(asset)
            }
            DispatchQueue.main.async {
                self?.assets = ds
            }
        }
    }

    func layAnhThuNho(cho asset: PHAsset, kichThuoc: CGSize = CGSize(width: 260, height: 340), completion: @escaping (UIImage?) -> Void) {
        let key = asset.localIdentifier as NSString
        if let cached = thumbCache.object(forKey: key) {
            completion(cached)
            return
        }
        let opts = PHImageRequestOptions()
        opts.deliveryMode = .opportunistic
        opts.resizeMode = .fast
        opts.isNetworkAccessAllowed = true
        imageManager.requestImage(for: asset, targetSize: kichThuoc, contentMode: .aspectFill, options: opts) { [weak self] img, _ in
            if let img {
                self?.thumbCache.setObject(img, forKey: key)
            }
            DispatchQueue.main.async {
                completion(img)
            }
        }
    }

    func taiAnhGocChoChiaSe(assetIDs: [String], completion: @escaping ([UIImage]) -> Void) {
        let danhSach = assetIDs.compactMap { id in
            assets.first(where: { $0.localIdentifier == id })
        }
        guard !danhSach.isEmpty else {
            completion([])
            return
        }

        let group = DispatchGroup()
        var ketQua: [Int: UIImage] = [:]
        let lock = NSLock()

        let opts = PHImageRequestOptions()
        opts.deliveryMode = .highQualityFormat
        opts.isNetworkAccessAllowed = true
        opts.isSynchronous = false

        for (idx, asset) in danhSach.enumerated() {
            group.enter()
            imageManager.requestImageDataAndOrientation(for: asset, options: opts) { data, _, _, _ in
                if let data, let img = UIImage(data: data) {
                    lock.lock()
                    ketQua[idx] = img
                    lock.unlock()
                }
                group.leave()
            }
        }

        group.notify(queue: .main) {
            let ordered = (0..<danhSach.count).compactMap { ketQua[$0] }
            completion(ordered)
        }
    }
}

private struct OAnhThuVien: View {
    let asset: PHAsset
    @ObservedObject var thuVien: ThuVienAnhManager
    let isSelected: Bool
    let onTapSelect: () -> Void
    let onTapPreview: () -> Void

    @State private var thumb: UIImage? = nil

    var body: some View {
        ZStack(alignment: .topTrailing) {
            GeometryReader { geo in
                if let img = thumb {
                    Image(uiImage: img)
                        .resizable()
                        .scaledToFill()
                        .frame(width: geo.size.width, height: geo.size.height)
                        .clipped()
                } else {
                    Color(.systemGray5)
                        .overlay(
                            Image(systemName: "photo")
                                .foregroundColor(.secondary)
                        )
                }
            }
            .aspectRatio(3.0 / 4.0, contentMode: .fit)
            .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
            .overlay(
                VStack {
                    Spacer()
                    HStack {
                        Spacer()
                        Button(action: onTapPreview) {
                            Image(systemName: "arrow.up.left.and.arrow.down.right")
                                .font(.system(size: 10, weight: .bold))
                                .foregroundColor(.white)
                                .padding(6)
                                .background(Color.black.opacity(0.60))
                                .clipShape(Circle())
                        }
                    }
                    .padding(5)
                }
            )
            .overlay(
                RoundedRectangle(cornerRadius: 8, style: .continuous)
                    .stroke(
                        isSelected ? Color(red: 0.98, green: 0.42, blue: 0.0) : Color.clear,
                        lineWidth: 3
                    )
            )
            .contentShape(Rectangle())
            .onTapGesture(perform: onTapSelect)

            ZStack {
                Circle()
                    .fill(isSelected ? Color(red: 0.98, green: 0.42, blue: 0.0) : Color.black.opacity(0.45))
                    .frame(width: 24, height: 24)
                    .overlay(Circle().stroke(Color.white, lineWidth: 1.6))

                if isSelected {
                    Image(systemName: "checkmark")
                        .font(.system(size: 11, weight: .heavy))
                        .foregroundColor(.white)
                }
            }
            .padding(6)
            .allowsHitTesting(false)
        }
        .onAppear {
            if thumb == nil {
                thuVien.layAnhThuNho(cho: asset) { img in
                    self.thumb = img
                }
            }
        }
    }
}

private struct XemPhongToAnhThuVien: View {
    let asset: PHAsset
    @ObservedObject var thuVien: ThuVienAnhManager
    let onCopiedToast: (String) -> Void
    @Environment(\.presentationMode) private var presentationMode

    @State private var fullImage: UIImage? = nil

    var body: some View {
        NavigationView {
            VStack(spacing: 16) {
                if let img = fullImage {
                    Image(uiImage: img)
                        .resizable()
                        .scaledToFit()
                        .cornerRadius(12)
                        .padding(.horizontal, 12)
                        .padding(.top, 12)
                } else {
                    Spacer()
                    ProgressView("Đang tải ảnh gốc...")
                    Spacer()
                }

                Button {
                    if let img = fullImage {
                        TroGiupBaoCaoChiaSe.saoChepNoiDungBaoCaoHienTai()
                        onCopiedToast("Đã copy nội dung báo cáo — Dán vào Zalo để gửi")
                        let urls = TroGiupBaoCaoChiaSe.xuatTepTamChoChiaSe(images: [img])
                        if !urls.isEmpty {
                            ShareHelper.presentShareSheet(items: urls)
                        }
                    }
                } label: {
                    Label("Chia sẻ Zalo (Tự copy báo cáo)", systemImage: "square.and.arrow.up")
                        .font(.subheadline.weight(.bold))
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 12)
                }
                .buttonStyle(.borderedProminent)
                .tint(Color(red: 0.98, green: 0.42, blue: 0.0))
                .padding(.horizontal, 16)
                .padding(.bottom, 20)
            }
            .navigationTitle("Xem ảnh thư viện")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Đóng") {
                        presentationMode.wrappedValue.dismiss()
                    }
                }
            }
            .onAppear {
                thuVien.taiAnhGocChoChiaSe(assetIDs: [asset.localIdentifier]) { imgs in
                    self.fullImage = imgs.first
                }
            }
        }
    }
}

private struct AssetPreviewWrapper: Identifiable {
    let id: String
    let asset: PHAsset
}

// MARK: - Màn hình Bộ sưu tập Ảnh (Hỗ trợ xem toàn bộ Thư viện iPhone + Ảnh TimeMark & gom gửi nhiều ảnh Zalo)

struct AppPhotoGallerySheet: View {
    enum NguonAnh: Int, CaseIterable {
        case tatCaThuVien = 0
        case anhTimeMark = 1
    }

    @ObservedObject var capturedStore: CapturedPhotoStore
    @StateObject private var thuVien = ThuVienAnhManager()
    @Environment(\.presentationMode) private var presentationMode

    @State private var nguonDangXem: NguonAnh = .tatCaThuVien
    @State private var selectedIDs: Set<UUID> = []
    @State private var selectedLibraryIDs: [String] = []
    @State private var previewItem: CapturedPhotoItem? = nil
    @State private var previewLibraryItem: AssetPreviewWrapper? = nil
    @State private var showDeleteConfirm: Bool = false
    @State private var isPreparingShare: Bool = false
    @State private var copyToast: String? = nil

    private let columns = [
        GridItem(.flexible(), spacing: 6),
        GridItem(.flexible(), spacing: 6),
        GridItem(.flexible(), spacing: 6)
    ]

    private var tongSoDaChon: Int {
        nguonDangXem == .tatCaThuVien ? selectedLibraryIDs.count : selectedIDs.count
    }

    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                // Bộ chuyển nguồn: Tất cả thư viện | Ảnh TimeMark
                Picker("Nguồn ảnh", selection: $nguonDangXem) {
                    Text("Tất cả thư viện (\(thuVien.assets.count))").tag(NguonAnh.tatCaThuVien)
                    Text("Ảnh TimeMark (\(capturedStore.items.count))").tag(NguonAnh.anhTimeMark)
                }
                .pickerStyle(.segmented)
                .padding(.horizontal, 12)
                .padding(.vertical, 8)
                .background(Color(.secondarySystemGroupedBackground))

                if nguonDangXem == .tatCaThuVien {
                    noiDungThuVien
                } else {
                    noiDungAnhTimeMark
                }
            }
            .background(Color(.systemGroupedBackground).ignoresSafeArea())
            .overlay(alignment: .top) {
                if let msg = copyToast {
                    Text(msg)
                        .font(.caption.weight(.semibold))
                        .foregroundColor(.white)
                        .padding(.horizontal, 14)
                        .padding(.vertical, 8)
                        .background(Color.black.opacity(0.84))
                        .clipShape(Capsule())
                        .padding(.top, 56)
                        .allowsHitTesting(false)
                }
            }
            .navigationTitle(nguonDangXem == .tatCaThuVien ? "Thư viện ảnh" : "Ảnh TimeMark")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Đóng") {
                        presentationMode.wrappedValue.dismiss()
                    }
                }

                ToolbarItem(placement: .confirmationAction) {
                    if nguonDangXem == .tatCaThuVien {
                        if !selectedLibraryIDs.isEmpty {
                            Button("Bỏ chọn") {
                                selectedLibraryIDs.removeAll()
                            }
                        }
                    } else if !capturedStore.items.isEmpty {
                        Button(selectedIDs.count == capturedStore.items.count ? "Bỏ chọn" : "Chọn tất cả") {
                            if selectedIDs.count == capturedStore.items.count {
                                selectedIDs.removeAll()
                            } else {
                                selectedIDs = Set(capturedStore.items.map { $0.id })
                            }
                        }
                    }
                }
            }
            .onAppear {
                thuVien.yeuCauQuyenVaNap()
            }
            .sheet(item: $previewItem) { item in
                SinglePhotoPreviewSheet(
                    item: item,
                    capturedStore: capturedStore,
                    onDelete: {
                        capturedStore.deleteItems(withIDs: [item.id])
                        selectedIDs.remove(item.id)
                    }
                )
            }
            .sheet(item: $previewLibraryItem) { wrap in
                XemPhongToAnhThuVien(asset: wrap.asset, thuVien: thuVien) { msg in
                    hienToastCopy(msg)
                }
            }
            .alert(isPresented: $showDeleteConfirm) {
                Alert(
                    title: Text("Xóa \(selectedIDs.count) ảnh đã chọn?"),
                    message: Text("Các ảnh này sẽ bị xóa khỏi bộ sưu tập trong ứng dụng (ảnh trong Thư viện iPhone vẫn giữ nguyên)."),
                    primaryButton: .destructive(Text("Xóa")) {
                        capturedStore.deleteItems(withIDs: selectedIDs)
                        selectedIDs.removeAll()
                    },
                    secondaryButton: .cancel(Text("Hủy"))
                )
            }
        }
    }

    // MARK: - Nội dung Tất cả thư viện iPhone

    @ViewBuilder
    private var noiDungThuVien: some View {
        if thuVien.trangThaiQuyen == .denied || thuVien.trangThaiQuyen == .restricted {
            VStack(spacing: 14) {
                Spacer()
                Image(systemName: "lock.shield")
                    .font(.system(size: 46, weight: .light))
                    .foregroundColor(.secondary)
                Text("Chưa cấp quyền xem Thư viện ảnh")
                    .font(.headline)
                Text("Anh hai mở Cài đặt iPhone > Ghi chú > Ảnh và chọn Tất cả ảnh để xem toàn bộ thư viện tại đây.")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 28)
                Button("Mở Cài đặt iPhone") {
                    if let url = URL(string: UIApplication.openSettingsURLString) {
                        UIApplication.shared.open(url)
                    }
                }
                .buttonStyle(.borderedProminent)
                Spacer()
            }
        } else if thuVien.assets.isEmpty {
            VStack(spacing: 12) {
                Spacer()
                ProgressView("Đang tải thư viện ảnh...")
                Spacer()
            }
        } else {
            selectionStatusBanner
            ScrollView {
                LazyVGrid(columns: columns, spacing: 6) {
                    ForEach(thuVien.assets, id: \.localIdentifier) { asset in
                        let id = asset.localIdentifier
                        let dangChon = selectedLibraryIDs.contains(id)
                        OAnhThuVien(
                            asset: asset,
                            thuVien: thuVien,
                            isSelected: dangChon,
                            onTapSelect: {
                                if let idx = selectedLibraryIDs.firstIndex(of: id) {
                                    selectedLibraryIDs.remove(at: idx)
                                } else {
                                    selectedLibraryIDs.append(id)
                                }
                            },
                            onTapPreview: {
                                previewLibraryItem = AssetPreviewWrapper(id: id, asset: asset)
                            }
                        )
                    }
                }
                .padding(.horizontal, 10)
                .padding(.vertical, 10)
            }
            bottomActionBar
        }
    }

    // MARK: - Nội dung Ảnh TimeMark đã chụp

    @ViewBuilder
    private var noiDungAnhTimeMark: some View {
        if capturedStore.items.isEmpty {
            emptyStateView
        } else {
            selectionStatusBanner
            ScrollView {
                LazyVGrid(columns: columns, spacing: 6) {
                    ForEach(capturedStore.items) { item in
                        photoGridCell(for: item)
                    }
                }
                .padding(.horizontal, 10)
                .padding(.vertical, 10)
            }
            bottomActionBar
        }
    }

    // MARK: - Thanh trạng thái chọn ảnh

    private var selectionStatusBanner: some View {
        HStack(spacing: 6) {
            Image(systemName: tongSoDaChon == 0 ? "doc.on.clipboard.fill" : "checkmark.circle.fill")
                .foregroundColor(Color(red: 0.98, green: 0.42, blue: 0.0))
                .font(.system(size: 13, weight: .semibold))

            Text(
                tongSoDaChon == 0
                    ? "Chọn ảnh chia sẻ Zalo — Tự động copy sẵn Nội dung báo cáo"
                    : "Đã chọn \(tongSoDaChon) ảnh — Bấm Chia sẻ sẽ tự copy Nội dung báo cáo"
            )
            .font(.footnote.weight(.medium))
            .foregroundColor(tongSoDaChon == 0 ? .secondary : .primary)

            Spacer()
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 8)
        .background(Color(.secondarySystemGroupedBackground))
        .overlay(Divider(), alignment: .bottom)
    }

    // MARK: - Ô ảnh TimeMark

    private func photoGridCell(for item: CapturedPhotoItem) -> some View {
        let isSelected = selectedIDs.contains(item.id)

        return ZStack(alignment: .topTrailing) {
            GeometryReader { geo in
                if let thumb = capturedStore.thumbnailImage(for: item) {
                    Image(uiImage: thumb)
                        .resizable()
                        .scaledToFill()
                        .frame(width: geo.size.width, height: geo.size.height)
                        .clipped()
                } else {
                    Color(.systemGray5)
                        .overlay(
                            Image(systemName: "photo")
                                .foregroundColor(.secondary)
                        )
                }
            }
            .aspectRatio(3.0 / 4.0, contentMode: .fit)
            .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
            .overlay(
                VStack {
                    Spacer()
                    HStack {
                        Text(item.shortTimeBadge)
                            .font(.system(size: 10, weight: .semibold))
                            .foregroundColor(.white)
                            .padding(.horizontal, 6)
                            .padding(.vertical, 2)
                            .background(Color.black.opacity(0.62))
                            .clipShape(Capsule())

                        Spacer()

                        Button {
                            previewItem = item
                        } label: {
                            Image(systemName: "arrow.up.left.and.arrow.down.right")
                                .font(.system(size: 10, weight: .bold))
                                .foregroundColor(.white)
                                .padding(6)
                                .background(Color.black.opacity(0.62))
                                .clipShape(Circle())
                        }
                    }
                    .padding(5)
                }
            )
            .overlay(
                RoundedRectangle(cornerRadius: 8, style: .continuous)
                    .stroke(
                        isSelected ? Color(red: 0.98, green: 0.42, blue: 0.0) : Color.clear,
                        lineWidth: 3
                    )
            )
            .contentShape(Rectangle())
            .onTapGesture {
                if isSelected {
                    selectedIDs.remove(item.id)
                } else {
                    selectedIDs.insert(item.id)
                }
            }

            ZStack {
                Circle()
                    .fill(isSelected ? Color(red: 0.98, green: 0.42, blue: 0.0) : Color.black.opacity(0.45))
                    .frame(width: 24, height: 24)
                    .overlay(Circle().stroke(Color.white, lineWidth: 1.6))

                if isSelected {
                    Image(systemName: "checkmark")
                        .font(.system(size: 11, weight: .heavy))
                        .foregroundColor(.white)
                }
            }
            .padding(6)
            .allowsHitTesting(false)
        }
    }

    // MARK: - Thanh công cụ Chia sẻ & Xóa dưới cùng

    private var bottomActionBar: some View {
        VStack(spacing: 0) {
            Divider()
            HStack(spacing: 12) {
                if nguonDangXem == .anhTimeMark {
                    Button {
                        showDeleteConfirm = true
                    } label: {
                        HStack(spacing: 6) {
                            Image(systemName: "trash")
                            Text("Xóa")
                        }
                        .font(.subheadline.weight(.semibold))
                        .foregroundColor(selectedIDs.isEmpty ? .gray : .red)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 13)
                        .background(Color(.systemGray6))
                        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                    }
                    .disabled(selectedIDs.isEmpty)
                }

                Button {
                    thucHienChiaSeZalo()
                } label: {
                    HStack(spacing: 8) {
                        Image(systemName: "square.and.arrow.up")
                            .font(.system(size: 16, weight: .bold))
                        Text(
                            tongSoDaChon == 0
                                ? "Chọn ảnh để chia sẻ Zalo (Tự copy báo cáo)"
                                : (isPreparingShare ? "Đang gom ảnh chia sẻ..." : "Chia sẻ \(tongSoDaChon) ảnh (Đã copy báo cáo)")
                        )
                        .font(.subheadline.weight(.bold))
                        .lineLimit(1)
                    }
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 13)
                    .background(
                        tongSoDaChon == 0
                            ? Color.gray.opacity(0.45)
                            : Color(red: 0.98, green: 0.42, blue: 0.0)
                    )
                    .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                }
                .disabled(tongSoDaChon == 0 || isPreparingShare)
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 12)
            .background(Color(.systemBackground))
        }
    }

    private func thucHienChiaSeZalo() {
        guard tongSoDaChon > 0 && !isPreparingShare else { return }
        isPreparingShare = true

        // Mặc định tự động copy nội dung trong ô Nội dung báo cáo vào Clipboard trước khi mở Zalo
        TroGiupBaoCaoChiaSe.saoChepNoiDungBaoCaoHienTai()
        hienToastCopy("✓ Đã copy nội dung báo cáo — Dán vào Zalo để gửi")

        let xuLyVaMoBangChiaSe: ([UIImage]) -> Void = { imagesToShare in
            DispatchQueue.global(qos: .userInitiated).async {
                // Xuất thành tệp .jpg URL thay vì truyền mảng UIImage thô để Zalo gom tất cả thành 1 lần gửi duy nhất
                let fileURLs = TroGiupBaoCaoChiaSe.xuatTepTamChoChiaSe(images: imagesToShare)
                DispatchQueue.main.async {
                    isPreparingShare = false
                    guard !fileURLs.isEmpty else { return }
                    ShareHelper.presentShareSheet(items: fileURLs)
                }
            }
        }

        if nguonDangXem == .tatCaThuVien {
            thuVien.taiAnhGocChoChiaSe(assetIDs: selectedLibraryIDs, completion: xuLyVaMoBangChiaSe)
        } else {
            capturedStore.prepareImagesForSharing(ids: selectedIDs, completion: xuLyVaMoBangChiaSe)
        }
    }

    private func hienToastCopy(_ msg: String) {
        copyToast = msg
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.4) {
            if copyToast == msg {
                copyToast = nil
            }
        }
    }

    private var emptyStateView: some View {
        VStack(spacing: 14) {
            Spacer()
            Image(systemName: "photo.on.rectangle.angled")
                .font(.system(size: 52, weight: .light))
                .foregroundColor(.secondary)

            Text("Chưa có ảnh TimeMark nào")
                .font(.headline)
                .foregroundColor(.primary)

            Text("Ảnh chụp từ TimeMark sẽ xuất hiện ở đây. Anh hai có thể chuyển sang mục \"Tất cả thư viện\" ở trên để xem toàn bộ ảnh trong máy.")
                .font(.subheadline)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 32)
            Spacer()
        }
    }
}

/// Màn hình phóng to xem chi tiết 1 bức ảnh TimeMark
struct SinglePhotoPreviewSheet: View {
    let item: CapturedPhotoItem
    @ObservedObject var capturedStore: CapturedPhotoStore
    let onDelete: () -> Void
    @Environment(\.presentationMode) private var presentationMode

    @State private var fullImage: UIImage? = nil

    var body: some View {
        NavigationView {
            VStack(spacing: 16) {
                if let img = fullImage ?? capturedStore.thumbnailImage(for: item) {
                    Image(uiImage: img)
                        .resizable()
                        .scaledToFit()
                        .cornerRadius(12)
                        .padding(.horizontal, 12)
                        .padding(.top, 12)
                } else {
                    Spacer()
                    ProgressView()
                    Spacer()
                }

                if !item.captionText.isEmpty {
                    Text(item.captionText)
                        .font(.footnote)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 20)
                }

                HStack(spacing: 14) {
                    Button(role: .destructive) {
                        onDelete()
                        presentationMode.wrappedValue.dismiss()
                    } label: {
                        Label("Xóa ảnh", systemImage: "trash")
                            .font(.subheadline.weight(.semibold))
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 12)
                    }
                    .buttonStyle(.bordered)

                    Button {
                        if let img = fullImage ?? capturedStore.thumbnailImage(for: item) {
                            TroGiupBaoCaoChiaSe.saoChepNoiDungBaoCaoHienTai()
                            let urls = TroGiupBaoCaoChiaSe.xuatTepTamChoChiaSe(images: [img])
                            if !urls.isEmpty {
                                ShareHelper.presentShareSheet(items: urls)
                            }
                        }
                    } label: {
                        Label("Chia sẻ (Tự copy báo cáo)", systemImage: "square.and.arrow.up")
                            .font(.subheadline.weight(.semibold))
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 12)
                    }
                    .buttonStyle(.borderedProminent)
                }
                .padding(.horizontal, 16)
                .padding(.bottom, 20)
            }
            .navigationTitle(item.formattedTime)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Đóng") {
                        presentationMode.wrappedValue.dismiss()
                    }
                }
            }
            .onAppear {
                capturedStore.loadFullImageAsync(for: item) { loaded in
                    self.fullImage = loaded
                }
            }
        }
    }
}
