import UIKit

// MARK: - Bảng màu Công Nghiệp Hiện Đại cho Xưởng Cán (Hỗ trợ Light & Dark Mode)

private struct MauXuongCan {
    let toi: Bool

    var nen: UIColor {
        toi ? UIColor(red: 0.059, green: 0.090, blue: 0.165, alpha: 1) // #0F172A
            : UIColor(red: 0.957, green: 0.965, blue: 0.976, alpha: 1) // #F4F6F9
    }
    var the: UIColor {
        toi ? UIColor(red: 0.118, green: 0.161, blue: 0.231, alpha: 1) // #1E293B
            : .white
    }
    var oPhu: UIColor {
        toi ? UIColor(red: 0.086, green: 0.122, blue: 0.192, alpha: 1)
            : UIColor(red: 0.957, green: 0.965, blue: 0.976, alpha: 1)
    }
    var vien: UIColor {
        toi ? UIColor(red: 0.200, green: 0.255, blue: 0.333, alpha: 0.9) // #334155
            : UIColor(red: 0.886, green: 0.910, blue: 0.941, alpha: 1)   // #E2E8F0
    }
    var chuChinh: UIColor {
        toi ? UIColor(red: 0.973, green: 0.980, blue: 0.988, alpha: 1) // #F8FAFC
            : UIColor(red: 0.059, green: 0.090, blue: 0.165, alpha: 1) // #0F172A
    }
    var chuPhu: UIColor {
        toi ? UIColor(red: 0.580, green: 0.639, blue: 0.722, alpha: 1) // #94A3B8
            : UIColor(red: 0.392, green: 0.455, blue: 0.545, alpha: 1) // #64748B
    }
    var forge: UIColor {
        toi ? UIColor(red: 0.976, green: 0.451, blue: 0.086, alpha: 1) // #F97316
            : UIColor(red: 0.918, green: 0.345, blue: 0.047, alpha: 1) // #EA580C
    }
    var sky: UIColor {
        toi ? UIColor(red: 0.220, green: 0.741, blue: 0.973, alpha: 1) // #38BDF8
            : UIColor(red: 0.008, green: 0.518, blue: 0.780, alpha: 1) // #0284C7
    }
    var blue: UIColor {
        toi ? UIColor(red: 0.376, green: 0.647, blue: 0.980, alpha: 1)
            : UIColor(red: 0.145, green: 0.388, blue: 0.922, alpha: 1)
    }
    var cyan: UIColor {
        toi ? UIColor(red: 0.133, green: 0.827, blue: 0.933, alpha: 1)
            : UIColor(red: 0.055, green: 0.455, blue: 0.565, alpha: 1)
    }
    var purple: UIColor {
        toi ? UIColor(red: 0.753, green: 0.518, blue: 0.988, alpha: 1)
            : UIColor(red: 0.494, green: 0.133, blue: 0.808, alpha: 1)
    }
    var emerald: UIColor {
        toi ? UIColor(red: 0.204, green: 0.827, blue: 0.600, alpha: 1)
            : UIColor(red: 0.020, green: 0.588, blue: 0.412, alpha: 1)
    }
    var rose: UIColor {
        toi ? UIColor(red: 0.984, green: 0.443, blue: 0.522, alpha: 1)
            : UIColor(red: 0.863, green: 0.149, blue: 0.149, alpha: 1)
    }
    var chipActiveBg: UIColor {
        toi ? UIColor(red: 0.973, green: 0.980, blue: 0.988, alpha: 1)
            : UIColor(red: 0.059, green: 0.090, blue: 0.165, alpha: 1)
    }
    var chipActiveText: UIColor {
        toi ? UIColor(red: 0.059, green: 0.090, blue: 0.165, alpha: 1) : .white
    }
}

private enum CheDoXemXuongCan: String {
    case the = "card"
    case bang = "table"
}

// MARK: - Thẻ dòng hỗ trợ chạm mở chi tiết mà không chặn nút ảnh bên trong

private final class TheDongXuongCanView: UIView, UIGestureRecognizerDelegate {
    var khiChamThe: (() -> Void)?

    override init(frame: CGRect) {
        super.init(frame: frame)
        let tap = UITapGestureRecognizer(target: self, action: #selector(xuLyCham))
        tap.cancelsTouchesInView = false
        tap.delegate = self
        addGestureRecognizer(tap)
    }

    required init?(coder: NSCoder) { fatalError("Khong ho tro coder") }

    @objc private func xuLyCham() {
        khiChamThe?()
    }

    func gestureRecognizer(_ gestureRecognizer: UIGestureRecognizer, shouldReceive touch: UITouch) -> Bool {
        var v = touch.view
        while let curr = v, curr !== self {
            if curr is UIControl { return false }
            v = curr.superview
        }
        return true
    }
}

// MARK: - Màn hình Xưởng Cán (Bảng Cán & Sự Cố)

final class ManHinhXuongCan: UIViewController, UIImagePickerControllerDelegate, UINavigationControllerDelegate {
    private let hienNutDongModal: Bool
    private var chiSoBang: Int = 0
    private var canSapXepKhiQuayLaiTab: Bool = false
    private var cacMaAnhDangTaiLenDrive: Set<String> = []
    private var oAnhDangChon: (idBang: String, idDong: String, idCot: String)?

    private var cheDoXem: CheDoXemXuongCan = {
        let raw = UserDefaults.standard.string(forKey: "xuongcan_che_do_xem") ?? "card"
        return CheDoXemXuongCan(rawValue: raw) ?? .the
    }()
    private var tuKhoaCotDau: String = ""
    private var chipLocDangChon: String = "Tất cả"

    // Các nút trên thanh điều hướng (tạo 1 lần trong viewDidLoad, không ghi đè leftBarButtonItem)
    private var nutDongBoCustom: UIButton?
    private var nutMenuCustom: UIButton?
    private var nutThemCotCustom: UIButton?
    private var nutThemDongCustom: UIButton?

    // Thanh chọn bảng (Sheet Tabs Bar)
    private let thanhBangWrap = UIView()
    private let thanhChonBangCuon = UIScrollView()
    private let nganChonBang = UIStackView()
    private let vachThanhBang = UIView()

    // Khu vực Tìm kiếm + Nút chuyển Thẻ/Bảng + Quick Filter Chips
    private let thanhLocWrap = UIView()
    private let oTimKiemCotDau = UITextField()
    private let khungChuyenCheDo = UIView()
    private let nutCheDoThe = UIButton(type: .system)
    private let nutCheDoBang = UIButton(type: .system)
    private let cuonChipLoc = UIScrollView()
    private let nganChipLoc = UIStackView()
    private let vachThanhLoc = UIView()
    private var rangBuocCaoChip: NSLayoutConstraint?

    // Vùng nội dung Chế độ Thẻ
    private let cuonThe = UIScrollView()
    private let nganThe = UIStackView()

    // Vùng nội dung Chế độ Bảng (2D Scroll)
    private let cuonDocBang = UIScrollView()
    private let cuonNgangBang = UIScrollView()
    private let nganBangDuLieu = UIStackView()

    // Toast nổi ở đáy
    private let toastWrap = UIView()
    private let toastIcon = UIImageView()
    private let toastLabel = UILabel()
    private var toastTimer: Timer?

    private var mauHienTai: MauXuongCan {
        MauXuongCan(toi: KhoDuLieu.dungChung.caiDat.giaoDienToi)
    }

    init(hienNutDongModal: Bool = false) {
        self.hienNutDongModal = hienNutDongModal
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("Khong ho tro coder")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        navigationItem.title = nil
        thietLapThanhDieuHuongMotLan()
        taoGiaoDien()
        napGiaoDien()

        NotificationCenter.default.addObserver(self, selector: #selector(napGiaoDien), name: .caiDatThayDoi, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(napGiaoDien), name: .xuongCanCapNhat, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(napGiaoDien), name: .duLieuDongBoXong, object: nil)
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        if canSapXepKhiQuayLaiTab {
            canSapXepKhiQuayLaiTab = false
            KhoDuLieu.dungChung.sapXepTatCaBangXuongCanAZ(dongBoSupabase: false)
        }
        napGiaoDien()
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        let dangMoModal = (presentedViewController != nil) ||
            (navigationController?.presentedViewController != nil) ||
            (tabBarController?.presentedViewController != nil)
        if !dangMoModal {
            canSapXepKhiQuayLaiTab = true
            KhoDuLieu.dungChung.sapXepTatCaBangXuongCanAZ(dongBoSupabase: false)
        }
    }

    deinit {
        NotificationCenter.default.removeObserver(self)
        toastTimer?.invalidate()
    }

    @objc private func dongModal() {
        dismiss(animated: true)
    }

    private var bangHienTai: BangXuongCan? {
        let ds = KhoDuLieu.dungChung.danhSachBangXuongCan
        guard !ds.isEmpty else { return nil }
        if chiSoBang >= ds.count { chiSoBang = max(0, ds.count - 1) }
        return ds[chiSoBang]
    }

    // MARK: - Thanh điều hướng (Tạo đúng 1 lần trong viewDidLoad để không bao giờ nhân đôi nút)

    private func thietLapThanhDieuHuongMotLan() {
        if hienNutDongModal {
            navigationItem.leftBarButtonItem = UIBarButtonItem(
                title: "Đóng",
                style: .done,
                target: self,
                action: #selector(dongModal)
            )
        } else {
            let bSync = UIButton(type: .system)
            bSync.setImage(UIImage(systemName: "arrow.triangle.2.circlepath", withConfiguration: UIImage.SymbolConfiguration(pointSize: 15, weight: .semibold)), for: .normal)
            bSync.layer.cornerRadius = 10
            bSync.frame = CGRect(x: 0, y: 0, width: 34, height: 34)
            bSync.addTarget(self, action: #selector(dongBoThuCong), for: .touchUpInside)
            nutDongBoCustom = bSync
            let itemSync = UIBarButtonItem(customView: bSync)
            itemSync.accessibilityIdentifier = "nut_dong_bo_xuong_can"
            navigationItem.leftBarButtonItem = itemSync
        }

        let bMenu = UIButton(type: .system)
        bMenu.setImage(UIImage(systemName: "ellipsis", withConfiguration: UIImage.SymbolConfiguration(pointSize: 15, weight: .bold)), for: .normal)
        bMenu.layer.cornerRadius = 10
        bMenu.layer.borderWidth = 1
        bMenu.frame = CGRect(x: 0, y: 0, width: 34, height: 34)
        bMenu.addTarget(self, action: #selector(moMenuTuyChonBang), for: .touchUpInside)
        nutMenuCustom = bMenu

        let bThemDong = UIButton(type: .system)
        var cfgDong = UIButton.Configuration.filled()
        cfgDong.title = "Dòng"
        cfgDong.image = UIImage(systemName: "plus", withConfiguration: UIImage.SymbolConfiguration(pointSize: 12, weight: .bold))
        cfgDong.imagePadding = 4
        cfgDong.baseForegroundColor = .white
        cfgDong.cornerStyle = .medium
        cfgDong.contentInsets = NSDirectionalEdgeInsets(top: 6, leading: 10, bottom: 6, trailing: 11)
        cfgDong.titleTextAttributesTransformer = UIConfigurationTextAttributesTransformer { inc in
            var out = inc
            out.font = UIFont.systemFont(ofSize: 12.5, weight: .bold)
            return out
        }
        bThemDong.configuration = cfgDong
        bThemDong.addTarget(self, action: #selector(moHopThoaiThemDongMoi), for: .touchUpInside)
        nutThemDongCustom = bThemDong

        let bThemCot = UIButton(type: .system)
        var cfgCot = UIButton.Configuration.plain()
        cfgCot.title = "+ Cột"
        cfgCot.contentInsets = NSDirectionalEdgeInsets(top: 6, leading: 9, bottom: 6, trailing: 9)
        cfgCot.titleTextAttributesTransformer = UIConfigurationTextAttributesTransformer { inc in
            var out = inc
            out.font = UIFont.systemFont(ofSize: 12.5, weight: .semibold)
            return out
        }
        bThemCot.configuration = cfgCot
        bThemCot.layer.cornerRadius = 10
        bThemCot.layer.borderWidth = 1
        bThemCot.addTarget(self, action: #selector(hienHopThoaiThemCot), for: .touchUpInside)
        nutThemCotCustom = bThemCot

        navigationItem.rightBarButtonItems = [
            UIBarButtonItem(customView: bMenu),
            UIBarButtonItem(customView: bThemDong),
            UIBarButtonItem(customView: bThemCot)
        ]

        capNhatMauThanhDieuHuong(mau: mauHienTai)
    }

    private func capNhatMauThanhDieuHuong(mau: MauXuongCan) {
        nutDongBoCustom?.tintColor = mau.sky
        nutDongBoCustom?.backgroundColor = mau.sky.withAlphaComponent(mau.toi ? 0.14 : 0.08)

        nutMenuCustom?.tintColor = mau.chuChinh
        nutMenuCustom?.backgroundColor = mau.the
        nutMenuCustom?.layer.borderColor = mau.vien.cgColor

        nutThemDongCustom?.configuration?.baseBackgroundColor = mau.forge

        nutThemCotCustom?.configuration?.baseForegroundColor = mau.chuChinh
        nutThemCotCustom?.backgroundColor = mau.oPhu
        nutThemCotCustom?.layer.borderColor = mau.vien.cgColor
    }

    // MARK: - Dựng khung giao diện chính

    private func taoGiaoDien() {
        // 1. Thanh chọn bảng (Sheet Tabs Bar)
        thanhBangWrap.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(thanhBangWrap)

        thanhChonBangCuon.showsHorizontalScrollIndicator = false
        thanhChonBangCuon.translatesAutoresizingMaskIntoConstraints = false
        thanhBangWrap.addSubview(thanhChonBangCuon)

        nganChonBang.axis = .horizontal
        nganChonBang.spacing = 8
        nganChonBang.alignment = .center
        nganChonBang.translatesAutoresizingMaskIntoConstraints = false
        thanhChonBangCuon.addSubview(nganChonBang)

        vachThanhBang.translatesAutoresizingMaskIntoConstraints = false
        thanhBangWrap.addSubview(vachThanhBang)

        // 2. Thanh tìm kiếm + Chuyển chế độ Thẻ/Bảng + Quick Filter Chips
        thanhLocWrap.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(thanhLocWrap)

        oTimKiemCotDau.borderStyle = .none
        oTimKiemCotDau.layer.cornerRadius = 12
        oTimKiemCotDau.layer.borderWidth = 1
        oTimKiemCotDau.font = .systemFont(ofSize: 13.5, weight: .medium)
        oTimKiemCotDau.clearButtonMode = .whileEditing
        oTimKiemCotDau.returnKeyType = .done
        oTimKiemCotDau.autocorrectionType = .no
        oTimKiemCotDau.autocapitalizationType = .none
        oTimKiemCotDau.translatesAutoresizingMaskIntoConstraints = false

        let khungIconTim = UIView(frame: CGRect(x: 0, y: 0, width: 34, height: 38))
        let iconTim = UIImageView(image: UIImage(systemName: "magnifyingglass"))
        iconTim.tintColor = .secondaryLabel
        iconTim.contentMode = .scaleAspectFit
        iconTim.frame = CGRect(x: 11, y: 11, width: 16, height: 16)
        khungIconTim.addSubview(iconTim)
        oTimKiemCotDau.leftView = khungIconTim
        oTimKiemCotDau.leftViewMode = .always
        oTimKiemCotDau.addTarget(self, action: #selector(khiThayDoiTimKiemCotDau), for: .editingChanged)
        oTimKiemCotDau.addTarget(self, action: #selector(anBanPhimTimKiem), for: .editingDidEndOnExit)

        khungChuyenCheDo.layer.cornerRadius = 12
        khungChuyenCheDo.layer.borderWidth = 1
        khungChuyenCheDo.translatesAutoresizingMaskIntoConstraints = false

        nutCheDoThe.setImage(UIImage(systemName: "square.grid.2x2", withConfiguration: UIImage.SymbolConfiguration(pointSize: 14, weight: .semibold)), for: .normal)
        nutCheDoThe.layer.cornerRadius = 9
        nutCheDoThe.addTarget(self, action: #selector(chonCheDoThe), for: .touchUpInside)

        nutCheDoBang.setImage(UIImage(systemName: "tablecells", withConfiguration: UIImage.SymbolConfiguration(pointSize: 14, weight: .semibold)), for: .normal)
        nutCheDoBang.layer.cornerRadius = 9
        nutCheDoBang.addTarget(self, action: #selector(chonCheDoBang), for: .touchUpInside)

        let nganCheDo = UIStackView(arrangedSubviews: [nutCheDoThe, nutCheDoBang])
        nganCheDo.distribution = .fillEqually
        nganCheDo.spacing = 3
        nganCheDo.translatesAutoresizingMaskIntoConstraints = false
        khungChuyenCheDo.addSubview(nganCheDo)

        let hangTim = UIStackView(arrangedSubviews: [oTimKiemCotDau, khungChuyenCheDo])
        hangTim.axis = .horizontal
        hangTim.spacing = 8
        hangTim.alignment = .fill
        hangTim.translatesAutoresizingMaskIntoConstraints = false
        thanhLocWrap.addSubview(hangTim)

        cuonChipLoc.showsHorizontalScrollIndicator = false
        cuonChipLoc.translatesAutoresizingMaskIntoConstraints = false
        thanhLocWrap.addSubview(cuonChipLoc)

        nganChipLoc.axis = .horizontal
        nganChipLoc.spacing = 6
        nganChipLoc.alignment = .center
        nganChipLoc.translatesAutoresizingMaskIntoConstraints = false
        cuonChipLoc.addSubview(nganChipLoc)

        vachThanhLoc.translatesAutoresizingMaskIntoConstraints = false
        thanhLocWrap.addSubview(vachThanhLoc)

        // 3. Nội dung Chế độ Thẻ
        cuonThe.alwaysBounceVertical = true
        cuonThe.keyboardDismissMode = .onDrag
        cuonThe.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(cuonThe)

        nganThe.axis = .vertical
        nganThe.spacing = 12
        nganThe.translatesAutoresizingMaskIntoConstraints = false
        cuonThe.addSubview(nganThe)

        // 4. Nội dung Chế độ Bảng (2D Scroll)
        cuonDocBang.alwaysBounceVertical = true
        cuonDocBang.keyboardDismissMode = .onDrag
        cuonDocBang.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(cuonDocBang)

        cuonNgangBang.showsHorizontalScrollIndicator = true
        cuonNgangBang.alwaysBounceHorizontal = false
        cuonNgangBang.translatesAutoresizingMaskIntoConstraints = false
        cuonDocBang.addSubview(cuonNgangBang)

        nganBangDuLieu.axis = .vertical
        nganBangDuLieu.spacing = 0
        nganBangDuLieu.translatesAutoresizingMaskIntoConstraints = false
        cuonNgangBang.addSubview(nganBangDuLieu)

        // 5. Toast nổi
        toastWrap.layer.cornerRadius = 18
        toastWrap.layer.shadowColor = UIColor.black.cgColor
        toastWrap.layer.shadowOpacity = 0.22
        toastWrap.layer.shadowRadius = 12
        toastWrap.layer.shadowOffset = CGSize(width: 0, height: 6)
        toastWrap.alpha = 0
        toastWrap.transform = CGAffineTransform(translationX: 0, y: 14)
        toastWrap.isUserInteractionEnabled = false
        toastWrap.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(toastWrap)

        toastIcon.image = UIImage(systemName: "checkmark.circle.fill")
        toastIcon.contentMode = .scaleAspectFit
        toastIcon.translatesAutoresizingMaskIntoConstraints = false

        toastLabel.font = .systemFont(ofSize: 13, weight: .semibold)
        toastLabel.numberOfLines = 2
        toastLabel.translatesAutoresizingMaskIntoConstraints = false

        let nganToast = UIStackView(arrangedSubviews: [toastIcon, toastLabel])
        nganToast.axis = .horizontal
        nganToast.spacing = 8
        nganToast.alignment = .center
        nganToast.translatesAutoresizingMaskIntoConstraints = false
        toastWrap.addSubview(nganToast)

        let caoChip = cuonChipLoc.heightAnchor.constraint(equalToConstant: 32)
        rangBuocCaoChip = caoChip

        NSLayoutConstraint.activate([
            thanhBangWrap.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            thanhBangWrap.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            thanhBangWrap.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            thanhBangWrap.heightAnchor.constraint(equalToConstant: 48),

            thanhChonBangCuon.topAnchor.constraint(equalTo: thanhBangWrap.topAnchor),
            thanhChonBangCuon.bottomAnchor.constraint(equalTo: thanhBangWrap.bottomAnchor, constant: -1),
            thanhChonBangCuon.leadingAnchor.constraint(equalTo: thanhBangWrap.leadingAnchor),
            thanhChonBangCuon.trailingAnchor.constraint(equalTo: thanhBangWrap.trailingAnchor),

            nganChonBang.topAnchor.constraint(equalTo: thanhChonBangCuon.contentLayoutGuide.topAnchor),
            nganChonBang.bottomAnchor.constraint(equalTo: thanhChonBangCuon.contentLayoutGuide.bottomAnchor),
            nganChonBang.leadingAnchor.constraint(equalTo: thanhChonBangCuon.contentLayoutGuide.leadingAnchor, constant: 14),
            nganChonBang.trailingAnchor.constraint(equalTo: thanhChonBangCuon.contentLayoutGuide.trailingAnchor, constant: -14),
            nganChonBang.heightAnchor.constraint(equalTo: thanhChonBangCuon.frameLayoutGuide.heightAnchor),

            vachThanhBang.leadingAnchor.constraint(equalTo: thanhBangWrap.leadingAnchor),
            vachThanhBang.trailingAnchor.constraint(equalTo: thanhBangWrap.trailingAnchor),
            vachThanhBang.bottomAnchor.constraint(equalTo: thanhBangWrap.bottomAnchor),
            vachThanhBang.heightAnchor.constraint(equalToConstant: 0.7),

            thanhLocWrap.topAnchor.constraint(equalTo: thanhBangWrap.bottomAnchor),
            thanhLocWrap.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            thanhLocWrap.trailingAnchor.constraint(equalTo: view.trailingAnchor),

            hangTim.topAnchor.constraint(equalTo: thanhLocWrap.topAnchor, constant: 10),
            hangTim.leadingAnchor.constraint(equalTo: thanhLocWrap.leadingAnchor, constant: 14),
            hangTim.trailingAnchor.constraint(equalTo: thanhLocWrap.trailingAnchor, constant: -14),
            hangTim.heightAnchor.constraint(equalToConstant: 40),

            khungChuyenCheDo.widthAnchor.constraint(equalToConstant: 82),
            nganCheDo.topAnchor.constraint(equalTo: khungChuyenCheDo.topAnchor, constant: 3),
            nganCheDo.bottomAnchor.constraint(equalTo: khungChuyenCheDo.bottomAnchor, constant: -3),
            nganCheDo.leadingAnchor.constraint(equalTo: khungChuyenCheDo.leadingAnchor, constant: 3),
            nganCheDo.trailingAnchor.constraint(equalTo: khungChuyenCheDo.trailingAnchor, constant: -3),

            cuonChipLoc.topAnchor.constraint(equalTo: hangTim.bottomAnchor, constant: 8),
            cuonChipLoc.leadingAnchor.constraint(equalTo: thanhLocWrap.leadingAnchor),
            cuonChipLoc.trailingAnchor.constraint(equalTo: thanhLocWrap.trailingAnchor),
            cuonChipLoc.bottomAnchor.constraint(equalTo: thanhLocWrap.bottomAnchor, constant: -8),
            caoChip,

            nganChipLoc.topAnchor.constraint(equalTo: cuonChipLoc.contentLayoutGuide.topAnchor),
            nganChipLoc.bottomAnchor.constraint(equalTo: cuonChipLoc.contentLayoutGuide.bottomAnchor),
            nganChipLoc.leadingAnchor.constraint(equalTo: cuonChipLoc.contentLayoutGuide.leadingAnchor, constant: 14),
            nganChipLoc.trailingAnchor.constraint(equalTo: cuonChipLoc.contentLayoutGuide.trailingAnchor, constant: -14),
            nganChipLoc.heightAnchor.constraint(equalTo: cuonChipLoc.frameLayoutGuide.heightAnchor),

            vachThanhLoc.leadingAnchor.constraint(equalTo: thanhLocWrap.leadingAnchor),
            vachThanhLoc.trailingAnchor.constraint(equalTo: thanhLocWrap.trailingAnchor),
            vachThanhLoc.bottomAnchor.constraint(equalTo: thanhLocWrap.bottomAnchor),
            vachThanhLoc.heightAnchor.constraint(equalToConstant: 0.7),

            cuonThe.topAnchor.constraint(equalTo: thanhLocWrap.bottomAnchor),
            cuonThe.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            cuonThe.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            cuonThe.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),

            nganThe.topAnchor.constraint(equalTo: cuonThe.contentLayoutGuide.topAnchor, constant: 12),
            nganThe.bottomAnchor.constraint(equalTo: cuonThe.contentLayoutGuide.bottomAnchor, constant: -32),
            nganThe.leadingAnchor.constraint(equalTo: cuonThe.frameLayoutGuide.leadingAnchor, constant: 14),
            nganThe.trailingAnchor.constraint(equalTo: cuonThe.frameLayoutGuide.trailingAnchor, constant: -14),

            cuonDocBang.topAnchor.constraint(equalTo: thanhLocWrap.bottomAnchor),
            cuonDocBang.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            cuonDocBang.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            cuonDocBang.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),

            cuonNgangBang.topAnchor.constraint(equalTo: cuonDocBang.contentLayoutGuide.topAnchor),
            cuonNgangBang.bottomAnchor.constraint(equalTo: cuonDocBang.contentLayoutGuide.bottomAnchor),
            cuonNgangBang.leadingAnchor.constraint(equalTo: cuonDocBang.frameLayoutGuide.leadingAnchor),
            cuonNgangBang.trailingAnchor.constraint(equalTo: cuonDocBang.frameLayoutGuide.trailingAnchor),
            cuonNgangBang.heightAnchor.constraint(equalTo: nganBangDuLieu.heightAnchor),

            nganBangDuLieu.topAnchor.constraint(equalTo: cuonNgangBang.contentLayoutGuide.topAnchor),
            nganBangDuLieu.bottomAnchor.constraint(equalTo: cuonNgangBang.contentLayoutGuide.bottomAnchor),
            nganBangDuLieu.leadingAnchor.constraint(equalTo: cuonNgangBang.contentLayoutGuide.leadingAnchor),
            nganBangDuLieu.trailingAnchor.constraint(equalTo: cuonNgangBang.contentLayoutGuide.trailingAnchor),

            toastWrap.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -14),
            toastWrap.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            toastWrap.widthAnchor.constraint(lessThanOrEqualTo: view.widthAnchor, constant: -32),
            toastIcon.widthAnchor.constraint(equalToConstant: 18),
            toastIcon.heightAnchor.constraint(equalToConstant: 18),
            nganToast.topAnchor.constraint(equalTo: toastWrap.topAnchor, constant: 10),
            nganToast.bottomAnchor.constraint(equalTo: toastWrap.bottomAnchor, constant: -10),
            nganToast.leadingAnchor.constraint(equalTo: toastWrap.leadingAnchor, constant: 14),
            nganToast.trailingAnchor.constraint(equalTo: toastWrap.trailingAnchor, constant: -14)
        ])
    }

    // MARK: - Nạp giao diện & Cập nhật trạng thái

    @objc private func napGiaoDien() {
        let mau = mauHienTai
        view.backgroundColor = mau.nen
        thanhBangWrap.backgroundColor = mau.the
        vachThanhBang.backgroundColor = mau.vien
        thanhLocWrap.backgroundColor = mau.nen
        vachThanhLoc.backgroundColor = mau.vien.withAlphaComponent(0.7)

        capNhatMauThanhDieuHuong(mau: mau)
        veThanhChonBang(mau: mau)

        oTimKiemCotDau.backgroundColor = mau.the
        oTimKiemCotDau.textColor = mau.chuChinh
        oTimKiemCotDau.layer.borderColor = mau.vien.cgColor
        let tenCotDau = bangHienTai?.cot.sorted(by: { $0.thuTu < $1.thuTu }).first?.tenCot ?? "Sản phẩm"
        oTimKiemCotDau.attributedPlaceholder = NSAttributedString(
            string: "Lọc theo \(tenCotDau)...",
            attributes: [.foregroundColor: mau.chuPhu.withAlphaComponent(0.75)]
        )

        khungChuyenCheDo.backgroundColor = mau.the
        khungChuyenCheDo.layer.borderColor = mau.vien.cgColor
        capNhatNutCheDoXem(mau: mau)

        veChipLocNhanh(mau: mau)
        veNoiDungChinh()
    }

    private func veThanhChonBang(mau: MauXuongCan) {
        nganChonBang.arrangedSubviews.forEach {
            nganChonBang.removeArrangedSubview($0)
            $0.removeFromSuperview()
        }

        let dsBang = KhoDuLieu.dungChung.danhSachBangXuongCan
        for (idx, bang) in dsBang.enumerated() {
            let active = (idx == chiSoBang)
            let pill = UIButton(type: .custom)
            pill.backgroundColor = active ? mau.forge : mau.oPhu
            pill.layer.cornerRadius = 16
            pill.layer.borderWidth = active ? 0 : 1
            pill.layer.borderColor = mau.vien.cgColor
            pill.translatesAutoresizingMaskIntoConstraints = false
            pill.heightAnchor.constraint(equalToConstant: 32).isActive = true

            let lbTen = UILabel()
            lbTen.text = bang.tenBang
            lbTen.font = .systemFont(ofSize: 13, weight: .semibold)
            lbTen.textColor = active ? .white : mau.chuPhu
            lbTen.isUserInteractionEnabled = false

            let lbSo = UILabel()
            lbSo.text = "\(bang.dong.count)"
            lbSo.font = .monospacedDigitSystemFont(ofSize: 11, weight: .bold)
            lbSo.textColor = active ? .white : mau.chuPhu
            lbSo.backgroundColor = active ? UIColor.white.withAlphaComponent(0.22) : mau.the
            lbSo.textAlignment = .center
            lbSo.layer.cornerRadius = 9
            lbSo.clipsToBounds = true
            lbSo.isUserInteractionEnabled = false
            lbSo.translatesAutoresizingMaskIntoConstraints = false
            NSLayoutConstraint.activate([
                lbSo.widthAnchor.constraint(greaterThanOrEqualToConstant: 20),
                lbSo.heightAnchor.constraint(equalToConstant: 18)
            ])

            let st = UIStackView(arrangedSubviews: [lbTen, lbSo])
            st.axis = .horizontal
            st.spacing = 6
            st.alignment = .center
            st.isUserInteractionEnabled = false
            st.translatesAutoresizingMaskIntoConstraints = false
            pill.addSubview(st)
            NSLayoutConstraint.activate([
                st.topAnchor.constraint(equalTo: pill.topAnchor),
                st.bottomAnchor.constraint(equalTo: pill.bottomAnchor),
                st.leadingAnchor.constraint(equalTo: pill.leadingAnchor, constant: 12),
                st.trailingAnchor.constraint(equalTo: pill.trailingAnchor, constant: -10)
            ])

            pill.addAction(UIAction { [weak self] _ in
                self?.chiSoBang = idx
                self?.chipLocDangChon = "Tất cả"
                self?.napGiaoDien()
            }, for: .touchUpInside)
            nganChonBang.addArrangedSubview(pill)
        }

        let nutThemBang = UIButton(type: .system)
        var cfg = UIButton.Configuration.plain()
        cfg.title = "Bảng"
        cfg.image = UIImage(systemName: "plus", withConfiguration: UIImage.SymbolConfiguration(pointSize: 11, weight: .bold))
        cfg.imagePadding = 4
        cfg.baseForegroundColor = mau.sky
        cfg.contentInsets = NSDirectionalEdgeInsets(top: 0, leading: 11, bottom: 0, trailing: 11)
        cfg.titleTextAttributesTransformer = UIConfigurationTextAttributesTransformer { inc in
            var out = inc
            out.font = UIFont.systemFont(ofSize: 12, weight: .semibold)
            return out
        }
        nutThemBang.configuration = cfg
        nutThemBang.backgroundColor = mau.sky.withAlphaComponent(mau.toi ? 0.16 : 0.10)
        nutThemBang.layer.cornerRadius = 16
        nutThemBang.layer.borderWidth = 1
        nutThemBang.layer.borderColor = mau.sky.withAlphaComponent(0.30).cgColor
        nutThemBang.heightAnchor.constraint(equalToConstant: 32).isActive = true
        nutThemBang.addTarget(self, action: #selector(hienHopThoaiThemBang), for: .touchUpInside)
        nganChonBang.addArrangedSubview(nutThemBang)
    }

    private func capNhatNutCheDoXem(mau: MauXuongCan) {
        let laThe = (cheDoXem == .the)
        nutCheDoThe.backgroundColor = laThe ? mau.chipActiveBg : .clear
        nutCheDoThe.tintColor = laThe ? mau.chipActiveText : mau.chuPhu
        nutCheDoBang.backgroundColor = !laThe ? mau.chipActiveBg : .clear
        nutCheDoBang.tintColor = !laThe ? mau.chipActiveText : mau.chuPhu
    }

    @objc private func chonCheDoThe() {
        cheDoXem = .the
        UserDefaults.standard.set(cheDoXem.rawValue, forKey: "xuongcan_che_do_xem")
        capNhatNutCheDoXem(mau: mauHienTai)
        veNoiDungChinh()
    }

    @objc private func chonCheDoBang() {
        cheDoXem = .bang
        UserDefaults.standard.set(cheDoXem.rawValue, forKey: "xuongcan_che_do_xem")
        capNhatNutCheDoXem(mau: mauHienTai)
        veNoiDungChinh()
    }

    private func taoDanhSachChipLoc(bang: BangXuongCan) -> [String] {
        guard let cotDau = bang.cot.sorted(by: { $0.thuTu < $1.thuTu }).first else { return [] }
        var dem: [String: Int] = [:]
        var thuTuXuatHien: [String] = []

        for dong in bang.dong {
            let text = (dong.giaTri[cotDau.id]?.vanBan ?? "").trimmingCharacters(in: .whitespacesAndNewlines)
            guard !text.isEmpty else { continue }
            let tach = text.replacingOccurrences(of: "(", with: " ")
                .replacingOccurrences(of: ")", with: " ")
                .split(separator: " ")
                .map { String($0).trimmingCharacters(in: .punctuationCharacters) }
                .filter { $0.count >= 2 && $0.count <= 10 }
            for token in tach.prefix(2) {
                let key = token.uppercased()
                if dem[key] == nil { thuTuXuatHien.append(token) }
                dem[key, default: 0] += 1
            }
        }
        guard !thuTuXuatHien.isEmpty else { return [] }
        let chon = Array(thuTuXuatHien.prefix(8))
        return ["Tất cả"] + chon
    }

    private func veChipLocNhanh(mau: MauXuongCan) {
        nganChipLoc.arrangedSubviews.forEach {
            nganChipLoc.removeArrangedSubview($0)
            $0.removeFromSuperview()
        }

        guard let bang = bangHienTai else {
            rangBuocCaoChip?.constant = 0
            cuonChipLoc.isHidden = true
            return
        }
        let chips = taoDanhSachChipLoc(bang: bang)
        if chips.count <= 1 {
            rangBuocCaoChip?.constant = 0
            cuonChipLoc.isHidden = true
            return
        }
        if !chips.contains(chipLocDangChon) {
            chipLocDangChon = "Tất cả"
        }

        cuonChipLoc.isHidden = false
        rangBuocCaoChip?.constant = 30
        for chip in chips {
            let active = (chip == chipLocDangChon)
            let b = UIButton(type: .system)
            b.setTitle(chip, for: .normal)
            b.titleLabel?.font = .systemFont(ofSize: 12, weight: .semibold)
            b.setTitleColor(active ? mau.chipActiveText : mau.chuPhu, for: .normal)
            b.backgroundColor = active ? mau.chipActiveBg : mau.the
            b.layer.cornerRadius = 9
            b.layer.borderWidth = active ? 0 : 1
            b.layer.borderColor = mau.vien.cgColor
            b.contentEdgeInsets = UIEdgeInsets(top: 5, left: 11, bottom: 5, right: 11)
            b.addAction(UIAction { [weak self] _ in
                self?.chipLocDangChon = chip
                self?.veChipLocNhanh(mau: self?.mauHienTai ?? mau)
                self?.veNoiDungChinh()
            }, for: .touchUpInside)
            nganChipLoc.addArrangedSubview(b)
        }
    }

    @objc private func khiThayDoiTimKiemCotDau() {
        tuKhoaCotDau = oTimKiemCotDau.text ?? ""
        veNoiDungChinh()
    }

    @objc private func anBanPhimTimKiem() {
        oTimKiemCotDau.resignFirstResponder()
    }

    // MARK: - Lọc dòng & Điều phối Chế độ Thẻ / Chế độ Bảng

    private func layCacDongDaLoc(bang: BangXuongCan) -> [(chiSoGoc: Int, dong: DongXuongCan)] {
        let cacCot = bang.cot.sorted { $0.thuTu < $1.thuTu }
        let cotDau = cacCot.first
        let tk = tuKhoaCotDau.trimmingCharacters(in: .whitespacesAndNewlines)
        let tkKhongDau = BoDocTapTinThucDon.boDau(tk).lowercased()

        var ketQua: [(chiSoGoc: Int, dong: DongXuongCan)] = []
        for (idx, dong) in bang.dong.enumerated() {
            let chuCotDau = (cotDau.flatMap { dong.giaTri[$0.id]?.vanBan } ?? "").trimmingCharacters(in: .whitespacesAndNewlines)

            if chipLocDangChon != "Tất cả" {
                let khopChip = chuCotDau.localizedCaseInsensitiveContains(chipLocDangChon)
                if !khopChip { continue }
            }

            if !tk.isEmpty {
                let tatCaChu = cacCot.filter { $0.loai == .chu }
                    .compactMap { dong.giaTri[$0.id]?.vanBan }
                    .joined(separator: " ")
                let khop = tatCaChu.localizedCaseInsensitiveContains(tk) ||
                    BoDocTapTinThucDon.boDau(tatCaChu).lowercased().contains(tkKhongDau)
                if !khop { continue }
            }

            ketQua.append((idx, dong))
        }
        return ketQua
    }

    private func veNoiDungChinh() {
        cuonThe.isHidden = (cheDoXem != .the)
        cuonDocBang.isHidden = (cheDoXem != .bang)

        if cheDoXem == .the {
            veDanhSachThe()
        } else {
            veLuoiBang()
        }
    }

    // MARK: - CHẾ ĐỘ THẺ (Card View Công Nghiệp — Hiển thị đầy đủ tất cả ảnh)

    private func veDanhSachThe() {
        let mau = mauHienTai
        nganThe.arrangedSubviews.forEach {
            nganThe.removeArrangedSubview($0)
            $0.removeFromSuperview()
        }

        guard let bang = bangHienTai else { return }
        let dsDong = layCacDongDaLoc(bang: bang)

        if dsDong.isEmpty {
            nganThe.addArrangedSubview(taoTrangThaiTrong(
                tieuDe: bang.dong.isEmpty ? "Chưa có dòng nào" : "Không tìm thấy dòng nào",
                moTa: bang.dong.isEmpty
                    ? "Bấm nút + Dòng màu cam ở góc trên phải để thêm thông số mới."
                    : "Thử thay đổi từ khóa tìm kiếm hoặc chọn chip Tất cả.",
                mau: mau
            ))
            return
        }

        let cacCot = bang.cot.sorted { $0.thuTu < $1.thuTu }
        for muc in dsDong {
            let the = taoTheDong(bang: bang, cacCot: cacCot, dong: muc.dong, soThuTu: muc.chiSoGoc + 1, mau: mau)
            nganThe.addArrangedSubview(the)
        }
    }

    private func tachTenVaGhiChuNgoac(_ chuoi: String) -> (chinh: String, ngoac: String?) {
        let s = chuoi.trimmingCharacters(in: .whitespacesAndNewlines)
        guard let mo = s.lastIndex(of: "("),
              let dong = s.lastIndex(of: ")"),
              mo < dong,
              dong == s.index(before: s.endIndex) else {
            return (s, nil)
        }
        let chinh = String(s[..<mo]).trimmingCharacters(in: .whitespaces)
        let trong = String(s[s.index(after: mo)..<dong]).trimmingCharacters(in: .whitespaces)
        return (chinh.isEmpty ? s : chinh, trong.isEmpty ? nil : trong)
    }

    private func phanTichThongSo3O(cacCotChuPhu: [CotXuongCan], dong: DongXuongCan) -> [(tieuDe: String, giaTri: String, icon: String, mauLoai: Int)] {
        if cacCotChuPhu.count == 1, let cot = cacCotChuPhu.first {
            let raw = (dong.giaTri[cot.id]?.vanBan ?? "").trimmingCharacters(in: .whitespacesAndNewlines)
            let tenLow = BoDocTapTinThucDon.boDau(cot.tenCot).lowercased()
            let laCotThongSo = tenLow.contains("master") || tenLow.contains("nuoc") || tenLow.contains("nhiet")
            if laCotThongSo {
                var phan = raw.components(separatedBy: CharacterSet.newlines)
                    .map { $0.trimmingCharacters(in: .whitespaces) }
                    .filter { !$0.isEmpty }
                if phan.count == 1 && raw.contains("/") {
                    phan = raw.split(separator: "/").map { String($0).trimmingCharacters(in: .whitespaces) }
                } else if phan.count == 1 && raw.contains("|") {
                    phan = raw.split(separator: "|").map { String($0).trimmingCharacters(in: .whitespaces) }
                }
                if phan.count >= 2 {
                    let v1 = phan[0]
                    let v2 = phan.count > 1 ? phan[1] : "—"
                    let v3 = phan.count > 2 ? phan[2] : "—"
                    return [
                        ("Master", v1, "gauge.with.dots.needle.67percent", 0),
                        ("Nước", v2, "drop.fill", 1),
                        ("Nhiệt", v3, "flame.fill", 2)
                    ]
                }
            }
            return [(cot.tenCot, raw.isEmpty ? "Nhập..." : raw, "slider.horizontal.3", 0)]
        }

        var ketQua: [(String, String, String, Int)] = []
        for (i, cot) in cacCotChuPhu.prefix(3).enumerated() {
            let raw = (dong.giaTri[cot.id]?.vanBan ?? "").trimmingCharacters(in: .whitespacesAndNewlines)
            let low = BoDocTapTinThucDon.boDau(cot.tenCot).lowercased()
            let icon: String
            let loai: Int
            if low.contains("nuoc") || low.contains("ap") || low.contains("bar") {
                icon = "drop.fill"; loai = 1
            } else if low.contains("nhiet") || low.contains("lo") || low.contains("temp") {
                icon = "flame.fill"; loai = 2
            } else {
                icon = (i == 0) ? "gauge.with.dots.needle.67percent" : (i == 1 ? "drop.fill" : "flame.fill")
                loai = i % 3
            }
            ketQua.append((cot.tenCot, raw.isEmpty ? "—" : raw, icon, loai))
        }
        return ketQua
    }

    private func taoTheDong(bang: BangXuongCan, cacCot: [CotXuongCan], dong: DongXuongCan, soThuTu: Int, mau: MauXuongCan) -> UIView {
        let the = TheDongXuongCanView()
        the.backgroundColor = mau.the
        the.layer.cornerRadius = 18
        the.layer.borderWidth = 1
        the.layer.borderColor = mau.vien.cgColor
        the.layer.shadowColor = UIColor.black.cgColor
        the.layer.shadowOpacity = mau.toi ? 0.22 : 0.05
        the.layer.shadowRadius = 10
        the.layer.shadowOffset = CGSize(width: 0, height: 3)
        the.khiChamThe = { [weak self] in
            self?.moChiTietDong(bang: bang, dong: dong, soThuTu: soThuTu)
        }

        let nganChinhThe = UIStackView()
        nganChinhThe.axis = .vertical
        nganChinhThe.spacing = 11
        nganChinhThe.translatesAutoresizingMaskIntoConstraints = false
        the.addSubview(nganChinhThe)

        NSLayoutConstraint.activate([
            nganChinhThe.topAnchor.constraint(equalTo: the.topAnchor, constant: 14),
            nganChinhThe.bottomAnchor.constraint(equalTo: the.bottomAnchor, constant: -14),
            nganChinhThe.leadingAnchor.constraint(equalTo: the.leadingAnchor, constant: 14),
            nganChinhThe.trailingAnchor.constraint(equalTo: the.trailingAnchor, constant: -14)
        ])

        let cotDau = cacCot.first
        let cacCotChuPhu = cacCot.dropFirst().filter { $0.loai == .chu }
        let cacCotAnh = cacCot.filter { $0.loai == .anh }

        // --- HÀNG TRÊN: #STT + Sản phẩm + Badge + Thời gian | Ảnh (nếu chỉ có 1 cột ảnh) hoặc Badge số lượng ảnh ---
        let tenRaw = (cotDau.flatMap { dong.giaTri[$0.id]?.vanBan } ?? "").trimmingCharacters(in: .whitespacesAndNewlines)
        let (tenChinh, ghiChuNgoac) = tachTenVaGhiChuNgoac(tenRaw.isEmpty ? "Chưa nhập tên..." : tenRaw)

        let badgeSTT = UILabel()
        badgeSTT.text = "#\(soThuTu)"
        badgeSTT.font = .monospacedDigitSystemFont(ofSize: 11, weight: .bold)
        badgeSTT.textColor = mau.chuPhu
        badgeSTT.backgroundColor = mau.oPhu
        badgeSTT.layer.cornerRadius = 6
        badgeSTT.layer.borderWidth = 1
        badgeSTT.layer.borderColor = mau.vien.cgColor
        badgeSTT.clipsToBounds = true
        badgeSTT.textAlignment = .center
        badgeSTT.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            badgeSTT.widthAnchor.constraint(greaterThanOrEqualToConstant: 26),
            badgeSTT.heightAnchor.constraint(equalToConstant: 20)
        ])

        let lbTen = UILabel()
        lbTen.text = tenChinh
        lbTen.font = .systemFont(ofSize: 15.5, weight: .bold)
        lbTen.textColor = tenRaw.isEmpty ? mau.chuPhu.withAlphaComponent(0.6) : mau.chuChinh
        lbTen.numberOfLines = 2

        let hangTieuDe = UIStackView(arrangedSubviews: [badgeSTT, lbTen])
        hangTieuDe.axis = .horizontal
        hangTieuDe.spacing = 7
        hangTieuDe.alignment = .center

        let cotTrai = UIStackView(arrangedSubviews: [hangTieuDe])
        cotTrai.axis = .vertical
        cotTrai.spacing = 5
        cotTrai.alignment = .leading

        if let ngoac = ghiChuNgoac {
            let lbNgoac = UILabel()
            lbNgoac.text = "  \(ngoac)  "
            lbNgoac.font = .systemFont(ofSize: 11, weight: .semibold)
            lbNgoac.textColor = mau.purple
            lbNgoac.backgroundColor = mau.purple.withAlphaComponent(mau.toi ? 0.18 : 0.10)
            lbNgoac.layer.cornerRadius = 6
            lbNgoac.layer.borderWidth = 1
            lbNgoac.layer.borderColor = mau.purple.withAlphaComponent(0.28).cgColor
            lbNgoac.clipsToBounds = true
            lbNgoac.heightAnchor.constraint(equalToConstant: 20).isActive = true
            cotTrai.addArrangedSubview(lbNgoac)
        }

        let icGio = UIImageView(image: UIImage(systemName: "clock"))
        icGio.tintColor = mau.chuPhu.withAlphaComponent(0.8)
        icGio.contentMode = .scaleAspectFit
        icGio.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            icGio.widthAnchor.constraint(equalToConstant: 12),
            icGio.heightAnchor.constraint(equalToConstant: 12)
        ])

        let lbGio = UILabel()
        lbGio.text = TienIchLich.dinhDangNgayGioXuongCan.string(from: dong.capNhatLuc)
        lbGio.font = .monospacedDigitSystemFont(ofSize: 11.5, weight: .medium)
        lbGio.textColor = mau.chuPhu

        let hangGio = UIStackView(arrangedSubviews: [icGio, lbGio])
        hangGio.axis = .horizontal
        hangGio.spacing = 5
        hangGio.alignment = .center
        cotTrai.addArrangedSubview(hangGio)

        let hangTren = UIStackView(arrangedSubviews: [cotTrai])
        hangTren.axis = .horizontal
        hangTren.spacing = 10
        hangTren.alignment = .top

        if cacCotAnh.count == 1, let cotAnhDau = cacCotAnh.first {
            hangTren.addArrangedSubview(taoThumbAnhThe(bang: bang, dong: dong, cot: cotAnhDau, rong: 86, cao: 60, hienTenCot: false, mau: mau))
        } else if cacCotAnh.count > 1 {
            let soAnhDaCo = cacCotAnh.filter { dong.giaTri[$0.id]?.anh != nil }.count
            let badgeAnh = UIView()
            badgeAnh.backgroundColor = mau.sky.withAlphaComponent(mau.toi ? 0.16 : 0.10)
            badgeAnh.layer.cornerRadius = 10
            badgeAnh.layer.borderWidth = 1
            badgeAnh.layer.borderColor = mau.sky.withAlphaComponent(0.28).cgColor

            let icCam = UIImageView(image: UIImage(systemName: "photo.on.rectangle.angled"))
            icCam.tintColor = mau.sky
            icCam.contentMode = .scaleAspectFit
            icCam.translatesAutoresizingMaskIntoConstraints = false
            NSLayoutConstraint.activate([
                icCam.widthAnchor.constraint(equalToConstant: 13),
                icCam.heightAnchor.constraint(equalToConstant: 13)
            ])

            let lbDem = UILabel()
            lbDem.text = "\(soAnhDaCo)/\(cacCotAnh.count)"
            lbDem.font = .monospacedDigitSystemFont(ofSize: 11.5, weight: .bold)
            lbDem.textColor = mau.sky

            let stB = UIStackView(arrangedSubviews: [icCam, lbDem])
            stB.axis = .horizontal
            stB.spacing = 4
            stB.alignment = .center
            stB.translatesAutoresizingMaskIntoConstraints = false
            badgeAnh.addSubview(stB)
            NSLayoutConstraint.activate([
                stB.topAnchor.constraint(equalTo: badgeAnh.topAnchor, constant: 4),
                stB.bottomAnchor.constraint(equalTo: badgeAnh.bottomAnchor, constant: -4),
                stB.leadingAnchor.constraint(equalTo: badgeAnh.leadingAnchor, constant: 8),
                stB.trailingAnchor.constraint(equalTo: badgeAnh.trailingAnchor, constant: -8)
            ])
            badgeAnh.setContentHuggingPriority(.required, for: .horizontal)
            hangTren.addArrangedSubview(badgeAnh)
        }
        nganChinhThe.addArrangedSubview(hangTren)

        // --- LƯỚI THÔNG SỐ KỸ THUẬT (Master / Nước / Nhiệt) ---
        if !cacCotChuPhu.isEmpty {
            let cacMuc = phanTichThongSo3O(cacCotChuPhu: Array(cacCotChuPhu), dong: dong)
            let hangThongSo = UIStackView()
            hangThongSo.axis = .horizontal
            hangThongSo.distribution = .fillEqually
            hangThongSo.spacing = 8

            for muc in cacMuc {
                let mauNhan: UIColor = (muc.mauLoai == 0) ? mau.blue : (muc.mauLoai == 1 ? mau.cyan : mau.forge)
                let o = taoOThongSo(tieuDe: muc.tieuDe, giaTri: muc.giaTri, icon: muc.icon, mauNhan: mauNhan, mau: mau)
                hangThongSo.addArrangedSubview(o)
            }
            nganChinhThe.addArrangedSubview(hangThongSo)
        }

        // Các cột chữ mở rộng thêm
        if cacCotChuPhu.count > 3 {
            let hangThem = UIStackView()
            hangThem.axis = .vertical
            hangThem.spacing = 4
            for cot in cacCotChuPhu.dropFirst(3) {
                let val = (dong.giaTri[cot.id]?.vanBan ?? "").trimmingCharacters(in: .whitespacesAndNewlines)
                let lb = UILabel()
                let attr = NSMutableAttributedString(
                    string: "\(cot.tenCot): ",
                    attributes: [.font: UIFont.systemFont(ofSize: 11.5, weight: .semibold), .foregroundColor: mau.chuPhu]
                )
                attr.append(NSAttributedString(
                    string: val.isEmpty ? "—" : val,
                    attributes: [.font: UIFont.systemFont(ofSize: 12, weight: .semibold), .foregroundColor: mau.chuChinh]
                ))
                lb.attributedText = attr
                lb.numberOfLines = 2
                hangThem.addArrangedSubview(lb)
            }
            nganChinhThe.addArrangedSubview(hangThem)
        }

        // --- DẢI ẢNH NGANG ĐẦY ĐỦ KHI CÓ TỪ 2 CỘT ẢNH TRỞ LÊN ---
        if cacCotAnh.count > 1 {
            let cuonAnh = UIScrollView()
            cuonAnh.showsHorizontalScrollIndicator = false
            cuonAnh.translatesAutoresizingMaskIntoConstraints = false

            let nganAnh = UIStackView()
            nganAnh.axis = .horizontal
            nganAnh.spacing = 8
            nganAnh.alignment = .center
            nganAnh.translatesAutoresizingMaskIntoConstraints = false
            cuonAnh.addSubview(nganAnh)

            for cotAnh in cacCotAnh {
                let thumb = taoThumbAnhThe(bang: bang, dong: dong, cot: cotAnh, rong: 92, cao: 66, hienTenCot: true, mau: mau)
                nganAnh.addArrangedSubview(thumb)
            }

            NSLayoutConstraint.activate([
                cuonAnh.heightAnchor.constraint(equalToConstant: 84),
                nganAnh.topAnchor.constraint(equalTo: cuonAnh.contentLayoutGuide.topAnchor),
                nganAnh.bottomAnchor.constraint(equalTo: cuonAnh.contentLayoutGuide.bottomAnchor),
                nganAnh.leadingAnchor.constraint(equalTo: cuonAnh.contentLayoutGuide.leadingAnchor),
                nganAnh.trailingAnchor.constraint(equalTo: cuonAnh.contentLayoutGuide.trailingAnchor),
                nganAnh.heightAnchor.constraint(equalTo: cuonAnh.frameLayoutGuide.heightAnchor)
            ])
            nganChinhThe.addArrangedSubview(cuonAnh)
        }

        return the
    }

    private func taoThumbAnhThe(
        bang: BangXuongCan,
        dong: DongXuongCan,
        cot: CotXuongCan,
        rong: CGFloat,
        cao: CGFloat,
        hienTenCot: Bool,
        mau: MauXuongCan
    ) -> UIView {
        let khung = UIView()
        khung.layer.cornerRadius = 11
        khung.clipsToBounds = true
        khung.layer.borderWidth = 1
        khung.layer.borderColor = mau.vien.cgColor
        khung.backgroundColor = mau.oPhu
        khung.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            khung.widthAnchor.constraint(equalToConstant: rong),
            khung.heightAnchor.constraint(equalToConstant: cao)
        ])

        if let thongTinAnh = dong.giaTri[cot.id]?.anh {
            let iv = UIImageView()
            iv.contentMode = .scaleAspectFill
            iv.clipsToBounds = true
            iv.translatesAutoresizingMaskIntoConstraints = false
            khung.addSubview(iv)

            let badgeZoom = UIImageView(image: UIImage(systemName: "plus.magnifyingglass", withConfiguration: UIImage.SymbolConfiguration(pointSize: 9.5, weight: .bold)))
            badgeZoom.tintColor = .white
            badgeZoom.backgroundColor = UIColor.black.withAlphaComponent(0.68)
            badgeZoom.contentMode = .center
            badgeZoom.layer.cornerRadius = 6
            badgeZoom.clipsToBounds = true
            badgeZoom.translatesAutoresizingMaskIntoConstraints = false
            khung.addSubview(badgeZoom)

            let dangTai = cacMaAnhDangTaiLenDrive.contains(thongTinAnh.maAnh)
            let cham = UIView()
            cham.layer.cornerRadius = 4
            cham.backgroundColor = dangTai ? .systemCyan : (thongTinAnh.daTaiLenDrive ? mau.emerald : mau.forge)
            cham.layer.borderWidth = 1.2
            cham.layer.borderColor = UIColor.white.cgColor
            cham.translatesAutoresizingMaskIntoConstraints = false
            khung.addSubview(cham)

            let nut = UIButton(type: .custom)
            nut.translatesAutoresizingMaskIntoConstraints = false
            khung.addSubview(nut)

            NSLayoutConstraint.activate([
                iv.topAnchor.constraint(equalTo: khung.topAnchor),
                iv.bottomAnchor.constraint(equalTo: khung.bottomAnchor),
                iv.leadingAnchor.constraint(equalTo: khung.leadingAnchor),
                iv.trailingAnchor.constraint(equalTo: khung.trailingAnchor),

                badgeZoom.trailingAnchor.constraint(equalTo: khung.trailingAnchor, constant: -4),
                badgeZoom.bottomAnchor.constraint(equalTo: khung.bottomAnchor, constant: -4),
                badgeZoom.widthAnchor.constraint(equalToConstant: 19),
                badgeZoom.heightAnchor.constraint(equalToConstant: 19),

                cham.leadingAnchor.constraint(equalTo: khung.leadingAnchor, constant: 5),
                cham.topAnchor.constraint(equalTo: khung.topAnchor, constant: 5),
                cham.widthAnchor.constraint(equalToConstant: 8),
                cham.heightAnchor.constraint(equalToConstant: 8),

                nut.topAnchor.constraint(equalTo: khung.topAnchor),
                nut.bottomAnchor.constraint(equalTo: khung.bottomAnchor),
                nut.leadingAnchor.constraint(equalTo: khung.leadingAnchor),
                nut.trailingAnchor.constraint(equalTo: khung.trailingAnchor)
            ])

            BoNhoDemAnh.dungChung.taiAnh(thongTin: thongTinAnh) { [weak iv] anh in
                iv?.image = anh ?? UIImage(systemName: "photo")
            }

            nut.addAction(UIAction { [weak self] _ in
                let xemVC = ManHinhXemAnhToanManHinh(thongTinAnh: thongTinAnh, tieuDe: cot.tenCot)
                let nav = UINavigationController(rootViewController: xemVC)
                nav.modalPresentationStyle = .fullScreen
                self?.present(nav, animated: true)
            }, for: .touchUpInside)
        } else {
            let nutChup = UIButton(type: .system)
            var cfg = UIButton.Configuration.plain()
            cfg.image = UIImage(systemName: "camera.fill", withConfiguration: UIImage.SymbolConfiguration(pointSize: 15, weight: .semibold))
            cfg.baseForegroundColor = mau.chuPhu.withAlphaComponent(0.75)
            nutChup.configuration = cfg
            nutChup.translatesAutoresizingMaskIntoConstraints = false
            khung.addSubview(nutChup)
            NSLayoutConstraint.activate([
                nutChup.topAnchor.constraint(equalTo: khung.topAnchor),
                nutChup.bottomAnchor.constraint(equalTo: khung.bottomAnchor),
                nutChup.leadingAnchor.constraint(equalTo: khung.leadingAnchor),
                nutChup.trailingAnchor.constraint(equalTo: khung.trailingAnchor)
            ])
            nutChup.addAction(UIAction { [weak self] _ in
                self?.chonNguonAnh(idBang: bang.id, idDong: dong.id, idCot: cot.id)
            }, for: .touchUpInside)
        }

        if !hienTenCot {
            return khung
        }

        let lbTen = UILabel()
        lbTen.text = cot.tenCot
        lbTen.font = .systemFont(ofSize: 10.5, weight: .semibold)
        lbTen.textColor = mau.chuPhu
        lbTen.textAlignment = .center
        lbTen.lineBreakMode = .byTruncatingTail

        let st = UIStackView(arrangedSubviews: [khung, lbTen])
        st.axis = .vertical
        st.spacing = 3
        st.alignment = .fill
        st.translatesAutoresizingMaskIntoConstraints = false
        st.widthAnchor.constraint(equalToConstant: rong).isActive = true
        return st
    }

    private func taoOThongSo(tieuDe: String, giaTri: String, icon: String, mauNhan: UIColor, mau: MauXuongCan) -> UIView {
        let hop = UIView()
        hop.backgroundColor = mauNhan.withAlphaComponent(mau.toi ? 0.14 : 0.08)
        hop.layer.cornerRadius = 12
        hop.layer.borderWidth = 1
        hop.layer.borderColor = mauNhan.withAlphaComponent(mau.toi ? 0.28 : 0.18).cgColor

        let ic = UIImageView(image: UIImage(systemName: icon))
        ic.tintColor = mauNhan
        ic.contentMode = .scaleAspectFit
        ic.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            ic.widthAnchor.constraint(equalToConstant: 11),
            ic.heightAnchor.constraint(equalToConstant: 11)
        ])

        let lbTD = UILabel()
        lbTD.text = tieuDe.uppercased()
        lbTD.font = .systemFont(ofSize: 9.5, weight: .bold)
        lbTD.textColor = mauNhan
        lbTD.lineBreakMode = .byTruncatingTail

        let hangTD = UIStackView(arrangedSubviews: [ic, lbTD])
        hangTD.axis = .horizontal
        hangTD.spacing = 4
        hangTD.alignment = .center

        let lbVal = UILabel()
        lbVal.text = giaTri
        lbVal.font = .monospacedDigitSystemFont(ofSize: 13.5, weight: .bold)
        lbVal.textColor = mau.chuChinh
        lbVal.numberOfLines = 2
        lbVal.adjustsFontSizeToFitWidth = true
        lbVal.minimumScaleFactor = 0.8

        let st = UIStackView(arrangedSubviews: [hangTD, lbVal])
        st.axis = .vertical
        st.spacing = 3
        st.alignment = .leading
        st.translatesAutoresizingMaskIntoConstraints = false
        hop.addSubview(st)
        NSLayoutConstraint.activate([
            st.topAnchor.constraint(equalTo: hop.topAnchor, constant: 8),
            st.bottomAnchor.constraint(equalTo: hop.bottomAnchor, constant: -8),
            st.leadingAnchor.constraint(equalTo: hop.leadingAnchor, constant: 9),
            st.trailingAnchor.constraint(equalTo: hop.trailingAnchor, constant: -8)
        ])
        return hop
    }

    private func taoTrangThaiTrong(tieuDe: String, moTa: String, mau: MauXuongCan) -> UIView {
        let wrap = UIView()
        let khungIc = UIView()
        khungIc.backgroundColor = mau.the
        khungIc.layer.cornerRadius = 16
        khungIc.layer.borderWidth = 1
        khungIc.layer.borderColor = mau.vien.cgColor
        khungIc.translatesAutoresizingMaskIntoConstraints = false

        let ic = UIImageView(image: UIImage(systemName: "magnifyingglass"))
        ic.tintColor = mau.chuPhu
        ic.contentMode = .scaleAspectFit
        ic.translatesAutoresizingMaskIntoConstraints = false
        khungIc.addSubview(ic)

        let lb1 = UILabel()
        lb1.text = tieuDe
        lb1.font = .systemFont(ofSize: 15, weight: .bold)
        lb1.textColor = mau.chuChinh
        lb1.textAlignment = .center

        let lb2 = UILabel()
        lb2.text = moTa
        lb2.font = .systemFont(ofSize: 12.5)
        lb2.textColor = mau.chuPhu
        lb2.textAlignment = .center
        lb2.numberOfLines = 0

        let st = UIStackView(arrangedSubviews: [khungIc, lb1, lb2])
        st.axis = .vertical
        st.spacing = 8
        st.alignment = .center
        st.translatesAutoresizingMaskIntoConstraints = false
        wrap.addSubview(st)

        NSLayoutConstraint.activate([
            khungIc.widthAnchor.constraint(equalToConstant: 48),
            khungIc.heightAnchor.constraint(equalToConstant: 48),
            ic.centerXAnchor.constraint(equalTo: khungIc.centerXAnchor),
            ic.centerYAnchor.constraint(equalTo: khungIc.centerYAnchor),
            ic.widthAnchor.constraint(equalToConstant: 22),
            ic.heightAnchor.constraint(equalToConstant: 22),

            st.topAnchor.constraint(equalTo: wrap.topAnchor, constant: 44),
            st.bottomAnchor.constraint(equalTo: wrap.bottomAnchor, constant: -32),
            st.leadingAnchor.constraint(equalTo: wrap.leadingAnchor, constant: 24),
            st.trailingAnchor.constraint(equalTo: wrap.trailingAnchor, constant: -24)
        ])
        return wrap
    }

    // MARK: - CHẾ ĐỘ BẢNG (Table View Công Nghiệp 2D)

    private func veLuoiBang() {
        let mau = mauHienTai
        cuonDocBang.backgroundColor = mau.the
        nganBangDuLieu.arrangedSubviews.forEach {
            nganBangDuLieu.removeArrangedSubview($0)
            $0.removeFromSuperview()
        }

        guard let bang = bangHienTai else { return }
        nganBangDuLieu.addArrangedSubview(taoHangTieuDeCot(bang: bang, mau: mau))

        let dsDong = layCacDongDaLoc(bang: bang)
        if dsDong.isEmpty {
            let lb = UILabel()
            lb.text = bang.dong.isEmpty
                ? "Chưa có dòng nào. Bấm '+ Dòng' ở góc trên phải để thêm."
                : "Không tìm thấy dòng phù hợp."
            lb.font = .italicSystemFont(ofSize: 13)
            lb.textColor = mau.chuPhu
            lb.textAlignment = .center
            lb.heightAnchor.constraint(equalToConstant: 70).isActive = true
            nganBangDuLieu.addArrangedSubview(lb)
            return
        }

        for muc in dsDong {
            nganBangDuLieu.addArrangedSubview(taoHangDuLieuBang(bang: bang, dong: muc.dong, soThuTu: muc.chiSoGoc + 1, mau: mau))
        }
    }

    private func chieuRongCot(_ cot: CotXuongCan) -> CGFloat {
        cot.loai == .anh ? 98 : 134
    }

    private func taoHangTieuDeCot(bang: BangXuongCan, mau: MauXuongCan) -> UIView {
        let hang = UIStackView()
        hang.axis = .horizontal
        hang.spacing = 1
        hang.backgroundColor = mau.vien

        let oSTT = taoKhungO(rong: 34, cao: 38, mauNen: mau.oPhu)
        let lbSTT = UILabel()
        lbSTT.text = "#"
        lbSTT.font = .monospacedDigitSystemFont(ofSize: 11, weight: .bold)
        lbSTT.textColor = mau.chuPhu
        ganGiua(lbSTT, vao: oSTT)
        hang.addArrangedSubview(oSTT)

        let cacCot = bang.cot.sorted { $0.thuTu < $1.thuTu }
        for cot in cacCot {
            let khung = taoKhungO(rong: chieuRongCot(cot), cao: 38, mauNen: mau.oPhu)
            let nut = UIButton(type: .system)
            let prefix = cot.loai == .anh ? "📷 " : ""
            nut.setTitle((prefix + cot.tenCot).uppercased(), for: .normal)
            nut.setTitleColor(mau.chuPhu, for: .normal)
            nut.titleLabel?.font = .systemFont(ofSize: 10.5, weight: .bold)
            nut.titleLabel?.numberOfLines = 2
            nut.titleLabel?.textAlignment = .center
            nut.translatesAutoresizingMaskIntoConstraints = false
            khung.addSubview(nut)
            NSLayoutConstraint.activate([
                nut.topAnchor.constraint(equalTo: khung.topAnchor, constant: 2),
                nut.bottomAnchor.constraint(equalTo: khung.bottomAnchor, constant: -2),
                nut.leadingAnchor.constraint(equalTo: khung.leadingAnchor, constant: 4),
                nut.trailingAnchor.constraint(equalTo: khung.trailingAnchor, constant: -4)
            ])
            nut.addAction(UIAction { [weak self] _ in
                self?.hienMenuChinhSuaCot(bang: bang, cot: cot)
            }, for: .touchUpInside)
            hang.addArrangedSubview(khung)
        }

        let oXoa = taoKhungO(rong: 38, cao: 38, mauNen: mau.oPhu)
        let ic = UIImageView(image: UIImage(systemName: "trash"))
        ic.tintColor = mau.chuPhu
        ic.contentMode = .scaleAspectFit
        ic.translatesAutoresizingMaskIntoConstraints = false
        oXoa.addSubview(ic)
        NSLayoutConstraint.activate([
            ic.centerXAnchor.constraint(equalTo: oXoa.centerXAnchor),
            ic.centerYAnchor.constraint(equalTo: oXoa.centerYAnchor),
            ic.widthAnchor.constraint(equalToConstant: 13),
            ic.heightAnchor.constraint(equalToConstant: 13)
        ])
        hang.addArrangedSubview(oXoa)

        let bao = UIView()
        bao.backgroundColor = mau.vien
        hang.translatesAutoresizingMaskIntoConstraints = false
        bao.addSubview(hang)
        NSLayoutConstraint.activate([
            hang.topAnchor.constraint(equalTo: bao.topAnchor),
            hang.bottomAnchor.constraint(equalTo: bao.bottomAnchor, constant: -1),
            hang.leadingAnchor.constraint(equalTo: bao.leadingAnchor),
            hang.trailingAnchor.constraint(equalTo: bao.trailingAnchor)
        ])
        return bao
    }

    private func taoHangDuLieuBang(bang: BangXuongCan, dong: DongXuongCan, soThuTu: Int, mau: MauXuongCan) -> UIView {
        let cao: CGFloat = bang.cot.contains(where: { $0.loai == .anh }) ? 82 : 58
        let hang = UIStackView()
        hang.axis = .horizontal
        hang.spacing = 1
        hang.backgroundColor = mau.vien

        let oSTT = taoKhungO(rong: 34, cao: cao, mauNen: mau.the)
        let lbSTT = UILabel()
        lbSTT.text = "\(soThuTu)"
        lbSTT.font = .monospacedDigitSystemFont(ofSize: 12, weight: .semibold)
        lbSTT.textColor = mau.chuPhu
        ganGiua(lbSTT, vao: oSTT)
        hang.addArrangedSubview(oSTT)

        let cacCot = bang.cot.sorted { $0.thuTu < $1.thuTu }
        for (idxCot, cot) in cacCot.enumerated() {
            let giaTriO = dong.giaTri[cot.id]
            let khungO = taoKhungO(rong: chieuRongCot(cot), cao: cao, mauNen: mau.the)

            if cot.loai == .chu {
                let chu = giaTriO?.vanBan ?? ""
                let lb = UILabel()
                lb.text = chu.isEmpty ? "Nhập..." : chu
                lb.textColor = chu.isEmpty ? mau.chuPhu.withAlphaComponent(0.5) : mau.chuChinh
                lb.font = idxCot == 0
                    ? .systemFont(ofSize: 13, weight: .bold)
                    : .monospacedDigitSystemFont(ofSize: 12, weight: .medium)
                lb.numberOfLines = idxCot == 0 ? 2 : 3

                if idxCot == 0 {
                    let lbGio = UILabel()
                    lbGio.text = TienIchLich.dinhDangNgayGioXuongCan.string(from: dong.capNhatLuc)
                    lbGio.font = .monospacedDigitSystemFont(ofSize: 10, weight: .regular)
                    lbGio.textColor = mau.chuPhu
                    let st = UIStackView(arrangedSubviews: [lb, lbGio])
                    st.axis = .vertical
                    st.spacing = 3
                    st.translatesAutoresizingMaskIntoConstraints = false
                    khungO.addSubview(st)
                    NSLayoutConstraint.activate([
                        st.centerYAnchor.constraint(equalTo: khungO.centerYAnchor),
                        st.leadingAnchor.constraint(equalTo: khungO.leadingAnchor, constant: 7),
                        st.trailingAnchor.constraint(equalTo: khungO.trailingAnchor, constant: -7)
                    ])
                } else {
                    lb.translatesAutoresizingMaskIntoConstraints = false
                    khungO.addSubview(lb)
                    NSLayoutConstraint.activate([
                        lb.topAnchor.constraint(equalTo: khungO.topAnchor, constant: 5),
                        lb.bottomAnchor.constraint(equalTo: khungO.bottomAnchor, constant: -5),
                        lb.leadingAnchor.constraint(equalTo: khungO.leadingAnchor, constant: 7),
                        lb.trailingAnchor.constraint(equalTo: khungO.trailingAnchor, constant: -7)
                    ])
                }

                let nut = UIButton(type: .custom)
                nut.translatesAutoresizingMaskIntoConstraints = false
                khungO.addSubview(nut)
                NSLayoutConstraint.activate([
                    nut.topAnchor.constraint(equalTo: khungO.topAnchor),
                    nut.bottomAnchor.constraint(equalTo: khungO.bottomAnchor),
                    nut.leadingAnchor.constraint(equalTo: khungO.leadingAnchor),
                    nut.trailingAnchor.constraint(equalTo: khungO.trailingAnchor)
                ])
                nut.addAction(UIAction { [weak self] _ in
                    self?.moHopThoaiNhapChu(bang: bang, dong: dong, cot: cot, giaTriCu: chu)
                }, for: .touchUpInside)
            } else {
                if let thongTinAnh = giaTriO?.anh {
                    let iv = UIImageView()
                    iv.contentMode = .scaleAspectFill
                    iv.clipsToBounds = true
                    iv.layer.cornerRadius = 8
                    iv.backgroundColor = mau.oPhu
                    iv.translatesAutoresizingMaskIntoConstraints = false
                    khungO.addSubview(iv)

                    let dangTai = cacMaAnhDangTaiLenDrive.contains(thongTinAnh.maAnh)
                    let cham = UIImageView()
                    cham.backgroundColor = UIColor.black.withAlphaComponent(0.6)
                    cham.layer.cornerRadius = 8
                    cham.clipsToBounds = true
                    cham.contentMode = .center
                    let cfg = UIImage.SymbolConfiguration(pointSize: 9.5, weight: .bold)
                    if dangTai {
                        cham.image = UIImage(systemName: "arrow.triangle.2.circlepath", withConfiguration: cfg)
                        cham.tintColor = .systemCyan
                    } else if thongTinAnh.daTaiLenDrive {
                        cham.image = UIImage(systemName: "checkmark.icloud.fill", withConfiguration: cfg)
                        cham.tintColor = mau.emerald
                    } else {
                        cham.image = UIImage(systemName: "icloud.slash.fill", withConfiguration: cfg)
                        cham.tintColor = mau.forge
                    }
                    cham.translatesAutoresizingMaskIntoConstraints = false
                    khungO.addSubview(cham)

                    let nut = UIButton(type: .custom)
                    nut.translatesAutoresizingMaskIntoConstraints = false
                    khungO.addSubview(nut)

                    NSLayoutConstraint.activate([
                        iv.topAnchor.constraint(equalTo: khungO.topAnchor, constant: 6),
                        iv.bottomAnchor.constraint(equalTo: khungO.bottomAnchor, constant: -6),
                        iv.leadingAnchor.constraint(equalTo: khungO.leadingAnchor, constant: 6),
                        iv.trailingAnchor.constraint(equalTo: khungO.trailingAnchor, constant: -6),

                        cham.bottomAnchor.constraint(equalTo: iv.bottomAnchor, constant: -3),
                        cham.trailingAnchor.constraint(equalTo: iv.trailingAnchor, constant: -3),
                        cham.widthAnchor.constraint(equalToConstant: 16),
                        cham.heightAnchor.constraint(equalToConstant: 16),

                        nut.topAnchor.constraint(equalTo: khungO.topAnchor),
                        nut.bottomAnchor.constraint(equalTo: khungO.bottomAnchor),
                        nut.leadingAnchor.constraint(equalTo: khungO.leadingAnchor),
                        nut.trailingAnchor.constraint(equalTo: khungO.trailingAnchor)
                    ])

                    BoNhoDemAnh.dungChung.taiAnh(thongTin: thongTinAnh) { [weak iv] anh in
                        iv?.image = anh ?? UIImage(systemName: "photo")
                    }
                    nut.addAction(UIAction { [weak self] _ in
                        self?.moMenuThaoTacOAnh(bang: bang, dong: dong, cot: cot, thongTinAnh: thongTinAnh)
                    }, for: .touchUpInside)
                } else {
                    let nutChon = UIButton(type: .system)
                    nutChon.setImage(UIImage(systemName: "camera.fill", withConfiguration: UIImage.SymbolConfiguration(pointSize: 13, weight: .semibold)), for: .normal)
                    nutChon.tintColor = mau.sky
                    nutChon.backgroundColor = mau.sky.withAlphaComponent(0.10)
                    nutChon.layer.cornerRadius = 8
                    nutChon.translatesAutoresizingMaskIntoConstraints = false
                    khungO.addSubview(nutChon)
                    NSLayoutConstraint.activate([
                        nutChon.topAnchor.constraint(equalTo: khungO.topAnchor, constant: 8),
                        nutChon.bottomAnchor.constraint(equalTo: khungO.bottomAnchor, constant: -8),
                        nutChon.leadingAnchor.constraint(equalTo: khungO.leadingAnchor, constant: 8),
                        nutChon.trailingAnchor.constraint(equalTo: khungO.trailingAnchor, constant: -8)
                    ])
                    nutChon.addAction(UIAction { [weak self] _ in
                        self?.chonNguonAnh(idBang: bang.id, idDong: dong.id, idCot: cot.id)
                    }, for: .touchUpInside)
                }
            }
            hang.addArrangedSubview(khungO)
        }

        let oXoa = taoKhungO(rong: 38, cao: cao, mauNen: mau.the)
        let nutXoa = UIButton(type: .system)
        nutXoa.setImage(UIImage(systemName: "trash", withConfiguration: UIImage.SymbolConfiguration(pointSize: 12.5, weight: .regular)), for: .normal)
        nutXoa.tintColor = mau.rose.withAlphaComponent(0.85)
        ganGiua(nutXoa, vao: oXoa)
        nutXoa.addAction(UIAction { [weak self] _ in
            self?.xacNhanXoaDong(bang: bang, idDong: dong.id, soThuTu: soThuTu)
        }, for: .touchUpInside)
        hang.addArrangedSubview(oXoa)

        let bao = UIView()
        bao.backgroundColor = mau.vien
        hang.translatesAutoresizingMaskIntoConstraints = false
        bao.addSubview(hang)
        NSLayoutConstraint.activate([
            hang.topAnchor.constraint(equalTo: bao.topAnchor),
            hang.bottomAnchor.constraint(equalTo: bao.bottomAnchor, constant: -1),
            hang.leadingAnchor.constraint(equalTo: bao.leadingAnchor),
            hang.trailingAnchor.constraint(equalTo: bao.trailingAnchor)
        ])
        return bao
    }

    private func taoKhungO(rong: CGFloat, cao: CGFloat, mauNen: UIColor) -> UIView {
        let v = UIView()
        v.backgroundColor = mauNen
        v.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            v.widthAnchor.constraint(equalToConstant: rong),
            v.heightAnchor.constraint(equalToConstant: cao)
        ])
        return v
    }

    private func ganGiua(_ con: UIView, vao cha: UIView) {
        con.translatesAutoresizingMaskIntoConstraints = false
        cha.addSubview(con)
        NSLayoutConstraint.activate([
            con.centerXAnchor.constraint(equalTo: cha.centerXAnchor),
            con.centerYAnchor.constraint(equalTo: cha.centerYAnchor)
        ])
    }

    // MARK: - Chi tiết & Chỉnh sửa trực tiếp theo hàng dọc

    private func moChiTietDong(bang: BangXuongCan, dong: DongXuongCan, soThuTu: Int) {
        let vc = ManHinhChiTietDongXuongCan(
            idBang: bang.id,
            idDong: dong.id,
            soThuTu: soThuTu,
            khiLuuThanhCong: { [weak self] in
                self?.hienToast("Đã lưu thay đổi thông số!")
            },
            khiXoaDong: { [weak self] in
                self?.hienToast("Đã xóa dòng #\(soThuTu)")
            }
        )
        let nav = UINavigationController(rootViewController: vc)
        if let sheet = nav.sheetPresentationController {
            sheet.detents = [.large()]
            sheet.prefersGrabberVisible = true
        }
        present(nav, animated: true)
    }

    @objc private func moHopThoaiThemDongMoi() {
        guard let bang = bangHienTai else { return }
        let vc = ManHinhThemDongXuongCan(bang: bang) { [weak self] dongMoi in
            var bangMoi = bang
            bangMoi.dong.insert(dongMoi, at: 0)
            bangMoi.capNhatLuc = Date()
            KhoDuLieu.dungChung.capNhatMotBangXuongCan(bangMoi)
            self?.cuonThe.setContentOffset(.zero, animated: true)
            self?.cuonDocBang.setContentOffset(.zero, animated: true)
            self?.hienToast("Đã thêm dòng mới vào \(bang.tenBang)")
        }
        let nav = UINavigationController(rootViewController: vc)
        if let sheet = nav.sheetPresentationController {
            sheet.detents = [.medium(), .large()]
            sheet.prefersGrabberVisible = true
        }
        present(nav, animated: true)
    }

    // MARK: - Thao tác Bảng, Cột, Hàng

    @objc private func hienHopThoaiThemBang() {
        let alert = UIAlertController(
            title: "Tạo bảng mới",
            message: "Bảng mới sẽ tự động đồng bộ lên Supabase.",
            preferredStyle: .alert
        )
        alert.addTextField { tf in
            tf.placeholder = "Tên bảng (VD: Bảo trì, Lò nung, Phôi thép...)"
        }
        alert.addAction(UIAlertAction(title: "Hủy", style: .cancel))
        alert.addAction(UIAlertAction(title: "Tạo", style: .default) { [weak self] _ in
            guard let self else { return }
            let ten = alert.textFields?.first?.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
            let tenChuan = ten.isEmpty ? "Bảng \(KhoDuLieu.dungChung.danhSachBangXuongCan.count + 1)" : ten

            let c1 = CotXuongCan(tenCot: "Sản phẩm", loai: .chu, thuTu: 0)
            let c2 = CotXuongCan(tenCot: "Master-Nước-Nhiệt", loai: .chu, thuTu: 1)
            let c3 = CotXuongCan(tenCot: "Hộp 1", loai: .anh, thuTu: 2)
            let bangMoi = BangXuongCan(tenBang: tenChuan, moTa: "", cot: [c1, c2, c3], dong: [])

            var ds = KhoDuLieu.dungChung.danhSachBangXuongCan
            ds.append(bangMoi)
            self.chiSoBang = ds.count - 1
            self.chipLocDangChon = "Tất cả"
            KhoDuLieu.dungChung.luuBangXuongCan(ds)
            self.hienToast("Đã tạo bảng \"\(tenChuan)\"")
        })
        present(alert, animated: true)
    }

    @objc private func hienHopThoaiThemCot() {
        guard var bang = bangHienTai else { return }
        let alert = UIAlertController(
            title: "Thêm cột tùy chỉnh",
            message: nil,
            preferredStyle: .alert
        )
        alert.addTextField { tf in
            tf.placeholder = "VD: Ca trực, Ghi chú, Hộp 2..."
        }
        alert.addAction(UIAlertAction(title: "📝 Cột Chữ", style: .default) { [weak self] _ in
            let ten = alert.textFields?.first?.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
            let tenChuan = ten.isEmpty ? "Cột \(bang.cot.count + 1)" : ten
            let cotMoi = CotXuongCan(tenCot: tenChuan, loai: .chu, thuTu: bang.cot.count)
            bang.cot.append(cotMoi)
            bang.capNhatLuc = Date()
            KhoDuLieu.dungChung.capNhatMotBangXuongCan(bang)
            self?.hienToast("Đã thêm cột \"\(tenChuan)\"")
        })
        alert.addAction(UIAlertAction(title: "📷 Cột Ảnh", style: .default) { [weak self] _ in
            let ten = alert.textFields?.first?.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
            let tenChuan = ten.isEmpty ? "Ảnh \(bang.cot.count + 1)" : ten
            let cotMoi = CotXuongCan(tenCot: tenChuan, loai: .anh, thuTu: bang.cot.count)
            bang.cot.append(cotMoi)
            bang.capNhatLuc = Date()
            KhoDuLieu.dungChung.capNhatMotBangXuongCan(bang)
            self?.hienToast("Đã thêm cột ảnh \"\(tenChuan)\"")
        })
        alert.addAction(UIAlertAction(title: "Hủy", style: .cancel))
        present(alert, animated: true)
    }

    private func hienMenuChinhSuaCot(bang: BangXuongCan, cot: CotXuongCan) {
        let sheet = UIAlertController(title: cot.tenCot, message: nil, preferredStyle: .actionSheet)
        sheet.addAction(UIAlertAction(title: "Đổi tên cột", style: .default) { [weak self] _ in
            self?.doiTenCot(bang: bang, cot: cot)
        })
        let cacCot = bang.cot.sorted { $0.thuTu < $1.thuTu }
        if let viTri = cacCot.firstIndex(where: { $0.id == cot.id }) {
            if viTri > 0 {
                sheet.addAction(UIAlertAction(title: "⬅️ Đưa cột lên trước", style: .default) { _ in
                    self.diChuyenCot(bang: bang, idCot: cot.id, buoc: -1)
                })
            }
            if viTri < cacCot.count - 1 {
                sheet.addAction(UIAlertAction(title: "➡️ Đưa cột về sau", style: .default) { _ in
                    self.diChuyenCot(bang: bang, idCot: cot.id, buoc: 1)
                })
            }
        }
        let loaiKhac: LoaiCotXuongCan = (cot.loai == .chu) ? .anh : .chu
        sheet.addAction(UIAlertAction(title: "Đổi sang \(loaiKhac.tenHienThi)", style: .default) { _ in
            var bangMoi = bang
            if let idx = bangMoi.cot.firstIndex(where: { $0.id == cot.id }) {
                bangMoi.cot[idx].loai = loaiKhac
                bangMoi.capNhatLuc = Date()
                KhoDuLieu.dungChung.capNhatMotBangXuongCan(bangMoi)
            }
        })
        if bang.cot.count > 1 {
            sheet.addAction(UIAlertAction(title: "Xóa cột", style: .destructive) { _ in
                var bangMoi = bang
                bangMoi.cot.removeAll { $0.id == cot.id }
                bangMoi.capNhatLuc = Date()
                KhoDuLieu.dungChung.capNhatMotBangXuongCan(bangMoi)
            })
        }
        sheet.addAction(UIAlertAction(title: "Đóng", style: .cancel))
        if let pop = sheet.popoverPresentationController {
            pop.sourceView = view
            pop.sourceRect = CGRect(x: view.bounds.midX, y: view.bounds.midY, width: 1, height: 1)
        }
        present(sheet, animated: true)
    }

    private func diChuyenCot(bang: BangXuongCan, idCot: String, buoc: Int) {
        var bangMoi = bang
        var cacCot = bangMoi.cot.sorted { $0.thuTu < $1.thuTu }
        guard let viTriCu = cacCot.firstIndex(where: { $0.id == idCot }) else { return }
        let viTriMoi = viTriCu + buoc
        guard cacCot.indices.contains(viTriMoi) else { return }
        cacCot.swapAt(viTriCu, viTriMoi)
        for index in cacCot.indices { cacCot[index].thuTu = index }
        bangMoi.cot = cacCot
        bangMoi.capNhatLuc = Date()
        KhoDuLieu.dungChung.capNhatMotBangXuongCan(bangMoi)
    }

    private func doiTenCot(bang: BangXuongCan, cot: CotXuongCan) {
        let alert = UIAlertController(title: "Đổi tên cột", message: nil, preferredStyle: .alert)
        alert.addTextField { tf in tf.text = cot.tenCot }
        alert.addAction(UIAlertAction(title: "Hủy", style: .cancel))
        alert.addAction(UIAlertAction(title: "Lưu", style: .default) { _ in
            let tenMoi = alert.textFields?.first?.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
            guard !tenMoi.isEmpty else { return }
            var bangMoi = bang
            if let idx = bangMoi.cot.firstIndex(where: { $0.id == cot.id }) {
                bangMoi.cot[idx].tenCot = tenMoi
                bangMoi.capNhatLuc = Date()
                KhoDuLieu.dungChung.capNhatMotBangXuongCan(bangMoi)
            }
        })
        present(alert, animated: true)
    }

    private func xacNhanXoaDong(bang: BangXuongCan, idDong: String, soThuTu: Int) {
        let alert = UIAlertController(title: "Xóa dòng #\(soThuTu)?", message: nil, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Hủy", style: .cancel))
        alert.addAction(UIAlertAction(title: "Xóa", style: .destructive) { [weak self] _ in
            var bangMoi = bang
            bangMoi.dong.removeAll { $0.id == idDong }
            bangMoi.capNhatLuc = Date()
            KhoDuLieu.dungChung.capNhatMotBangXuongCan(bangMoi)
            self?.hienToast("Đã xóa dòng #\(soThuTu)")
        })
        present(alert, animated: true)
    }

    @objc private func moMenuTuyChonBang() {
        guard let bang = bangHienTai else { return }
        let sheet = UIAlertController(title: bang.tenBang, message: nil, preferredStyle: .actionSheet)
        sheet.addAction(UIAlertAction(title: "Xuất dữ liệu (CSV)", style: .default) { [weak self] _ in
            self?.xuatCSV(bang: bang)
        })
        sheet.addAction(UIAlertAction(title: "Sắp xếp mới nhất", style: .default) { [weak self] _ in
            var bangMoi = bang
            bangMoi.dong.sort { $0.capNhatLuc > $1.capNhatLuc }
            KhoDuLieu.dungChung.capNhatMotBangXuongCan(bangMoi)
            self?.hienToast("Đã sắp xếp theo mới nhất")
        })
        sheet.addAction(UIAlertAction(title: "Tạo bảng mới", style: .default) { [weak self] _ in
            self?.hienHopThoaiThemBang()
        })
        sheet.addAction(UIAlertAction(title: "Đổi tên bảng", style: .default) { [weak self] _ in
            self?.doiTenBang(bang)
        })
        sheet.addAction(UIAlertAction(title: "Đồng bộ lên Supabase", style: .default) { [weak self] _ in
            self?.dongBoThuCong()
        })
        sheet.addAction(UIAlertAction(title: "Tải bảng từ Supabase về", style: .default) { [weak self] _ in
            DichVuSupabase.dungChung.taiXuongCanTuSupabase { ok, msg in
                if ok {
                    self?.hienToast("Đã tải dữ liệu từ Supabase!")
                } else {
                    self?.hienThongBao(tieuDe: "Thông báo", noiDung: msg)
                }
            }
        })
        sheet.addAction(UIAlertAction(title: "Cấu hình Google Drive", style: .default) { [weak self] _ in
            self?.moCauHinhDrive()
        })
        if KhoDuLieu.dungChung.danhSachBangXuongCan.count > 1 {
            sheet.addAction(UIAlertAction(title: "Xóa bảng '\(bang.tenBang)'", style: .destructive) { [weak self] _ in
                guard let self else { return }
                var ds = KhoDuLieu.dungChung.danhSachBangXuongCan
                ds.removeAll { $0.id == bang.id }
                self.chiSoBang = max(0, self.chiSoBang - 1)
                KhoDuLieu.dungChung.luuBangXuongCan(ds)
                self.hienToast("Đã xóa bảng \"\(bang.tenBang)\"")
            })
        }
        sheet.addAction(UIAlertAction(title: "Đóng", style: .cancel))
        if let pop = sheet.popoverPresentationController {
            pop.sourceView = view
            pop.sourceRect = CGRect(x: view.bounds.midX, y: view.bounds.midY, width: 1, height: 1)
        }
        present(sheet, animated: true)
    }

    private func xuatCSV(bang: BangXuongCan) {
        let cacCot = bang.cot.sorted { $0.thuTu < $1.thuTu }
        var dongCSV: [String] = []
        let tieuDe = (["#", "Thời gian"] + cacCot.map { $0.tenCot }).map { "\"\($0.replacingOccurrences(of: "\"", with: "\"\""))\"" }.joined(separator: ",")
        dongCSV.append(tieuDe)

        for (idx, d) in bang.dong.enumerated() {
            var mang = ["\(idx + 1)", TienIchLich.dinhDangNgayGioXuongCan.string(from: d.capNhatLuc)]
            for cot in cacCot {
                if cot.loai == .chu {
                    mang.append(d.giaTri[cot.id]?.vanBan ?? "")
                } else {
                    mang.append(d.giaTri[cot.id]?.anh?.driveUrl ?? (d.giaTri[cot.id]?.anh != nil ? "Có ảnh" : ""))
                }
            }
            dongCSV.append(mang.map { "\"\($0.replacingOccurrences(of: "\"", with: "\"\""))\"" }.joined(separator: ","))
        }

        let noiDung = "\u{FEFF}" + dongCSV.joined(separator: "\n")
        let tenTep = "\(BoDocTapTinThucDon.boDau(bang.tenBang).replacingOccurrences(of: " ", with: "_")).csv"
        let url = FileManager.default.temporaryDirectory.appendingPathComponent(tenTep)
        try? noiDung.write(to: url, atomically: true, encoding: .utf8)
        let ac = UIActivityViewController(activityItems: [url], applicationActivities: nil)
        present(ac, animated: true)
    }

    private func doiTenBang(_ bang: BangXuongCan) {
        let alert = UIAlertController(title: "Đổi tên bảng", message: nil, preferredStyle: .alert)
        alert.addTextField { tf in tf.text = bang.tenBang }
        alert.addAction(UIAlertAction(title: "Hủy", style: .cancel))
        alert.addAction(UIAlertAction(title: "Lưu", style: .default) { _ in
            let tenMoi = alert.textFields?.first?.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
            guard !tenMoi.isEmpty else { return }
            var bangMoi = bang
            bangMoi.tenBang = tenMoi
            bangMoi.capNhatLuc = Date()
            KhoDuLieu.dungChung.capNhatMotBangXuongCan(bangMoi)
        })
        present(alert, animated: true)
    }

    // MARK: - Nhập dữ liệu Ô Chữ & Thao tác Ảnh

    private func moHopThoaiNhapChu(bang: BangXuongCan, dong: DongXuongCan, cot: CotXuongCan, giaTriCu: String) {
        let vc = ManHinhNhapVanBanO(tenCot: cot.tenCot, giaTriBanDau: giaTriCu) { vanBanMoi in
            var bangMoi = bang
            guard let iDong = bangMoi.dong.firstIndex(where: { $0.id == dong.id }) else { return }
            var oHienTai = bangMoi.dong[iDong].giaTri[cot.id] ?? GiaTriOXuongCan()
            oHienTai.vanBan = vanBanMoi
            bangMoi.dong[iDong].giaTri[cot.id] = oHienTai
            bangMoi.dong[iDong].capNhatLuc = Date()
            bangMoi.capNhatLuc = Date()
            KhoDuLieu.dungChung.capNhatMotBangXuongCan(bangMoi)
        }
        let nav = UINavigationController(rootViewController: vc)
        if let sheet = nav.sheetPresentationController {
            sheet.detents = [.medium()]
            sheet.prefersGrabberVisible = true
        }
        present(nav, animated: true)
    }

    private func moMenuThaoTacOAnh(bang: BangXuongCan, dong: DongXuongCan, cot: CotXuongCan, thongTinAnh: ThongTinAnhXuongCan) {
        let trangThai = thongTinAnh.daTaiLenDrive ? "Đã lưu Drive" : "Lưu tại bộ nhớ đệm"
        let sheet = UIAlertController(title: "\(cot.tenCot) (\(trangThai))", message: nil, preferredStyle: .actionSheet)

        sheet.addAction(UIAlertAction(title: "Xem ảnh toàn màn hình", style: .default) { [weak self] _ in
            let xemVC = ManHinhXemAnhToanManHinh(thongTinAnh: thongTinAnh, tieuDe: cot.tenCot)
            let nav = UINavigationController(rootViewController: xemVC)
            nav.modalPresentationStyle = .fullScreen
            self?.present(nav, animated: true)
        })
        if !thongTinAnh.daTaiLenDrive {
            sheet.addAction(UIAlertAction(title: "Tải lên Google Drive", style: .default) { [weak self] _ in
                guard let self,
                      let anhTrongCache = BoNhoDemAnh.dungChung.layAnhTucThi(maAnh: thongTinAnh.maAnh) else { return }
                self.thucHienTaiAnhLenDrive(anh: anhTrongCache, maAnh: thongTinAnh.maAnh, viTri: (bang.id, dong.id, cot.id))
            })
        }
        sheet.addAction(UIAlertAction(title: "Đổi ảnh khác", style: .default) { [weak self] _ in
            self?.chonNguonAnh(idBang: bang.id, idDong: dong.id, idCot: cot.id)
        })
        if let link = thongTinAnh.driveUrl, !link.isEmpty {
            sheet.addAction(UIAlertAction(title: "Copy Link Drive", style: .default) { [weak self] _ in
                UIPasteboard.general.string = link
                self?.hienToast("Đã sao chép link Google Drive!")
            })
        }
        sheet.addAction(UIAlertAction(title: "Xóa ảnh", style: .destructive) { _ in
            var bangMoi = bang
            guard let iDong = bangMoi.dong.firstIndex(where: { $0.id == dong.id }) else { return }
            bangMoi.dong[iDong].giaTri.removeValue(forKey: cot.id)
            bangMoi.dong[iDong].capNhatLuc = Date()
            bangMoi.capNhatLuc = Date()
            KhoDuLieu.dungChung.capNhatMotBangXuongCan(bangMoi)
        })
        sheet.addAction(UIAlertAction(title: "Đóng", style: .cancel))
        if let pop = sheet.popoverPresentationController {
            pop.sourceView = view
            pop.sourceRect = CGRect(x: view.bounds.midX, y: view.bounds.midY, width: 1, height: 1)
        }
        present(sheet, animated: true)
    }

    private func chonNguonAnh(idBang: String, idDong: String, idCot: String) {
        oAnhDangChon = (idBang, idDong, idCot)
        let sheet = UIAlertController(title: nil, message: nil, preferredStyle: .actionSheet)
        if UIImagePickerController.isSourceTypeAvailable(.camera) {
            sheet.addAction(UIAlertAction(title: "Chụp ảnh (Camera)", style: .default) { [weak self] _ in
                self?.moTrinhChonAnh(loai: .camera)
            })
        }
        sheet.addAction(UIAlertAction(title: "Chọn từ Thư viện", style: .default) { [weak self] _ in
            self?.moTrinhChonAnh(loai: .photoLibrary)
        })
        sheet.addAction(UIAlertAction(title: "Hủy", style: .cancel))
        if let pop = sheet.popoverPresentationController {
            pop.sourceView = view
            pop.sourceRect = CGRect(x: view.bounds.midX, y: view.bounds.midY, width: 1, height: 1)
        }
        present(sheet, animated: true)
    }

    private func moTrinhChonAnh(loai: UIImagePickerController.SourceType) {
        let picker = UIImagePickerController()
        picker.sourceType = loai
        picker.delegate = self
        picker.allowsEditing = false
        present(picker, animated: true)
    }

    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey: Any]) {
        picker.dismiss(animated: true)
        guard let anhGoc = info[.originalImage] as? UIImage,
              let viTri = oAnhDangChon else { return }

        let maAnh = "XC_\(UUID().uuidString)"
        BoNhoDemAnh.dungChung.luuAnh(anhGoc, maAnh: maAnh)

        let thongTinTam = ThongTinAnhXuongCan(
            maAnh: maAnh,
            driveFileId: nil,
            driveUrl: nil,
            capNhatLuc: Date(),
            daTaiLenDrive: false
        )
        capNhatThongTinAnhVaoBang(viTri: viTri, thongTin: thongTinTam)
        thucHienTaiAnhLenDrive(anh: anhGoc, maAnh: maAnh, viTri: viTri)
    }

    private func thucHienTaiAnhLenDrive(anh: UIImage, maAnh: String, viTri: (idBang: String, idDong: String, idCot: String)) {
        let tenTep = "XuongCan_\(Int(Date().timeIntervalSince1970)).jpg"
        cacMaAnhDangTaiLenDrive.insert(maAnh)
        napGiaoDien()

        DichVuGoogleDrive.dungChung.taiAnhLenDrive(anh: anh, tenTep: tenTep) { [weak self] fileId, driveUrl, thongBaoLoi in
            guard let self else { return }
            self.cacMaAnhDangTaiLenDrive.remove(maAnh)

            if let fileId, !fileId.isEmpty {
                BoNhoDemAnh.dungChung.luuAnh(anh, maAnh: fileId)
                let thongTinDaLuuDrive = ThongTinAnhXuongCan(
                    maAnh: maAnh,
                    driveFileId: fileId,
                    driveUrl: driveUrl,
                    capNhatLuc: Date(),
                    daTaiLenDrive: true
                )
                self.capNhatThongTinAnhVaoBang(viTri: viTri, thongTin: thongTinDaLuuDrive)
                self.hienToast("Đã tải ảnh lên Google Drive!")
            } else {
                self.napGiaoDien()
                if let thongBaoLoi {
                    self.hienThongBao(tieuDe: "Chưa tải lên Google Drive", noiDung: thongBaoLoi)
                }
            }
        }
    }

    private func capNhatThongTinAnhVaoBang(viTri: (idBang: String, idDong: String, idCot: String), thongTin: ThongTinAnhXuongCan) {
        var dsBang = KhoDuLieu.dungChung.danhSachBangXuongCan
        guard let iBang = dsBang.firstIndex(where: { $0.id == viTri.idBang }),
              let iDong = dsBang[iBang].dong.firstIndex(where: { $0.id == viTri.idDong }) else { return }
        var o = dsBang[iBang].dong[iDong].giaTri[viTri.idCot] ?? GiaTriOXuongCan()
        o.anh = thongTin
        dsBang[iBang].dong[iDong].giaTri[viTri.idCot] = o
        dsBang[iBang].dong[iDong].capNhatLuc = Date()
        dsBang[iBang].capNhatLuc = Date()
        KhoDuLieu.dungChung.luuBangXuongCan(dsBang, dongBoSupabase: true)
    }

    @objc private func dongBoThuCong() {
        if let btn = nutDongBoCustom {
            let xoay = CABasicAnimation(keyPath: "transform.rotation.z")
            xoay.fromValue = 0
            xoay.toValue = CGFloat.pi * 2
            xoay.duration = 0.65
            btn.imageView?.layer.add(xoay, forKey: "spinSync")
        }
        DichVuSupabase.dungChung.dongBoXuongCanTuDong { [weak self] ok, msg in
            if ok {
                self?.hienToast("Đã đồng bộ dữ liệu")
            } else {
                self?.hienThongBao(tieuDe: "Thông báo", noiDung: msg)
            }
        }
    }

    @objc private func moCauHinhDrive() {
        let vc = ManHinhCauHinhDriveXuongCan()
        present(UINavigationController(rootViewController: vc), animated: true)
    }

    private func hienToast(_ msg: String) {
        let mau = mauHienTai
        toastWrap.backgroundColor = mau.toi
            ? UIColor.white.withAlphaComponent(0.95)
            : UIColor(red: 0.059, green: 0.090, blue: 0.165, alpha: 0.95)
        toastLabel.textColor = mau.toi ? UIColor(red: 0.059, green: 0.090, blue: 0.165, alpha: 1) : .white
        toastIcon.tintColor = mau.emerald
        toastLabel.text = msg

        toastTimer?.invalidate()
        UIView.animate(withDuration: 0.25) {
            self.toastWrap.alpha = 1
            self.toastWrap.transform = .identity
        }
        toastTimer = Timer.scheduledTimer(withTimeInterval: 2.3, repeats: false) { [weak self] _ in
            UIView.animate(withDuration: 0.25) {
                self?.toastWrap.alpha = 0
                self?.toastWrap.transform = CGAffineTransform(translationX: 0, y: 14)
            }
        }
    }

    private func hienThongBao(tieuDe: String, noiDung: String) {
        let alert = UIAlertController(title: tieuDe, message: noiDung, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Đóng", style: .default))
        present(alert, animated: true)
    }
}

// MARK: - Màn hình Chi Tiết & Sửa Trực Tiếp Theo Hàng Dọc (Tất cả thông số & tất cả ảnh)

private final class ManHinhChiTietDongXuongCan: UIViewController, UIImagePickerControllerDelegate, UINavigationControllerDelegate {
    private let idBang: String
    private let idDong: String
    private let soThuTu: Int
    private let khiLuuThanhCong: () -> Void
    private let khiXoaDong: () -> Void

    private let cuon = UIScrollView()
    private let ngan = UIStackView()
    private var banNhapChu: [String: String] = [:]
    private var cacOChu: [String: UITextView] = [:]
    private var idCotAnhDangChon: String?
    private var cacMaAnhDangTai: Set<String> = []

    init(
        idBang: String,
        idDong: String,
        soThuTu: Int,
        khiLuuThanhCong: @escaping () -> Void,
        khiXoaDong: @escaping () -> Void
    ) {
        self.idBang = idBang
        self.idDong = idDong
        self.soThuTu = soThuTu
        self.khiLuuThanhCong = khiLuuThanhCong
        self.khiXoaDong = khiXoaDong
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) { fatalError("Khong ho tro coder") }

    private var bangVaDong: (bang: BangXuongCan, dong: DongXuongCan)? {
        guard let b = KhoDuLieu.dungChung.danhSachBangXuongCan.first(where: { $0.id == idBang }),
              let d = b.dong.first(where: { $0.id == idDong }) else { return nil }
        return (b, d)
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        let mau = MauXuongCan(toi: KhoDuLieu.dungChung.caiDat.giaoDienToi)
        view.backgroundColor = mau.nen

        if let info = bangVaDong {
            navigationItem.title = "\(info.bang.tenBang) • #\(soThuTu)"
            for cot in info.bang.cot where cot.loai == .chu {
                banNhapChu[cot.id] = info.dong.giaTri[cot.id]?.vanBan ?? ""
            }
        } else {
            navigationItem.title = "Chi tiết #\(soThuTu)"
        }

        navigationItem.leftBarButtonItem = UIBarButtonItem(title: "Đóng", style: .plain, target: self, action: #selector(dongSheet))

        let bLuu = UIButton(type: .system)
        bLuu.setTitle("Lưu", for: .normal)
        bLuu.titleLabel?.font = .systemFont(ofSize: 13.5, weight: .bold)
        bLuu.setTitleColor(.white, for: .normal)
        bLuu.backgroundColor = mau.forge
        bLuu.layer.cornerRadius = 15
        bLuu.contentEdgeInsets = UIEdgeInsets(top: 6, left: 16, bottom: 6, right: 16)
        bLuu.addTarget(self, action: #selector(luuTatCaThayDoi), for: .touchUpInside)
        navigationItem.rightBarButtonItem = UIBarButtonItem(customView: bLuu)

        cuon.keyboardDismissMode = .interactive
        cuon.alwaysBounceVertical = true
        cuon.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(cuon)

        ngan.axis = .vertical
        ngan.spacing = 12
        ngan.translatesAutoresizingMaskIntoConstraints = false
        cuon.addSubview(ngan)

        NSLayoutConstraint.activate([
            cuon.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            cuon.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            cuon.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            cuon.trailingAnchor.constraint(equalTo: view.trailingAnchor),

            ngan.topAnchor.constraint(equalTo: cuon.contentLayoutGuide.topAnchor, constant: 14),
            ngan.bottomAnchor.constraint(equalTo: cuon.contentLayoutGuide.bottomAnchor, constant: -36),
            ngan.leadingAnchor.constraint(equalTo: cuon.frameLayoutGuide.leadingAnchor, constant: 16),
            ngan.trailingAnchor.constraint(equalTo: cuon.frameLayoutGuide.trailingAnchor, constant: -16)
        ])

        NotificationCenter.default.addObserver(self, selector: #selector(khiBanPhimHien(_:)), name: UIResponder.keyboardWillShowNotification, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(khiBanPhimAn(_:)), name: UIResponder.keyboardWillHideNotification, object: nil)

        let chamAnPhim = UITapGestureRecognizer(target: self, action: #selector(anBanPhim))
        chamAnPhim.cancelsTouchesInView = false
        view.addGestureRecognizer(chamAnPhim)

        veNoiDung()
    }

    deinit {
        NotificationCenter.default.removeObserver(self)
    }

    @objc private func anBanPhim() {
        view.endEditing(true)
    }

    @objc private func khiBanPhimHien(_ notif: Notification) {
        guard let kb = notif.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? CGRect else { return }
        cuon.contentInset.bottom = kb.height + 24
        cuon.verticalScrollIndicatorInsets.bottom = kb.height
    }

    @objc private func khiBanPhimAn(_ notif: Notification) {
        cuon.contentInset.bottom = 0
        cuon.verticalScrollIndicatorInsets.bottom = 0
    }

    private func luuTamChuDangGo() {
        for (idCot, tv) in cacOChu {
            banNhapChu[idCot] = tv.text ?? ""
        }
    }

    private func veNoiDung() {
        luuTamChuDangGo()
        cacOChu.removeAll()
        ngan.arrangedSubviews.forEach {
            ngan.removeArrangedSubview($0)
            $0.removeFromSuperview()
        }

        let mau = MauXuongCan(toi: KhoDuLieu.dungChung.caiDat.giaoDienToi)
        guard let info = bangVaDong else { return }
        let bang = info.bang
        let dong = info.dong

        // Thanh thông tin thời gian cập nhật
        let hopGio = UIView()
        hopGio.backgroundColor = mau.the
        hopGio.layer.cornerRadius = 12
        hopGio.layer.borderWidth = 1
        hopGio.layer.borderColor = mau.vien.cgColor

        let icGio = UIImageView(image: UIImage(systemName: "clock.fill"))
        icGio.tintColor = mau.forge
        icGio.contentMode = .scaleAspectFit
        icGio.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            icGio.widthAnchor.constraint(equalToConstant: 14),
            icGio.heightAnchor.constraint(equalToConstant: 14)
        ])

        let lbGio = UILabel()
        lbGio.text = "Cập nhật: \(TienIchLich.dinhDangNgayGioXuongCan.string(from: dong.capNhatLuc))"
        lbGio.font = .monospacedDigitSystemFont(ofSize: 12.5, weight: .semibold)
        lbGio.textColor = mau.chuPhu

        let hangGio = UIStackView(arrangedSubviews: [icGio, lbGio])
        hangGio.axis = .horizontal
        hangGio.spacing = 7
        hangGio.alignment = .center
        hangGio.translatesAutoresizingMaskIntoConstraints = false
        hopGio.addSubview(hangGio)
        NSLayoutConstraint.activate([
            hangGio.topAnchor.constraint(equalTo: hopGio.topAnchor, constant: 9),
            hangGio.bottomAnchor.constraint(equalTo: hopGio.bottomAnchor, constant: -9),
            hangGio.leadingAnchor.constraint(equalTo: hopGio.leadingAnchor, constant: 12),
            hangGio.trailingAnchor.constraint(equalTo: hopGio.trailingAnchor, constant: -12)
        ])
        ngan.addArrangedSubview(hopGio)

        // Thanh công cụ bàn phím "Xong"
        let thanhPhu = UIToolbar()
        thanhPhu.sizeToFit()
        thanhPhu.items = [
            UIBarButtonItem(barButtonSystemItem: .flexibleSpace, target: nil, action: nil),
            UIBarButtonItem(title: "Xong", style: .done, target: self, action: #selector(anBanPhim))
        ]

        // Vẽ lần lượt TỪNG CỘT theo hàng dọc (Chữ sửa trực tiếp, Ảnh hiển thị đầy đủ + nút thao tác)
        let cacCot = bang.cot.sorted { $0.thuTu < $1.thuTu }
        for (idx, cot) in cacCot.enumerated() {
            let the = UIView()
            the.backgroundColor = mau.the
            the.layer.cornerRadius = 16
            the.layer.borderWidth = 1
            the.layer.borderColor = mau.vien.cgColor

            let st = UIStackView()
            st.axis = .vertical
            st.spacing = 8
            st.translatesAutoresizingMaskIntoConstraints = false
            the.addSubview(st)

            if cot.loai == .chu {
                let ic = UIImageView(image: UIImage(systemName: idx == 0 ? "tag.fill" : "slider.horizontal.3"))
                ic.tintColor = idx == 0 ? mau.forge : mau.blue
                ic.contentMode = .scaleAspectFit
                ic.translatesAutoresizingMaskIntoConstraints = false
                NSLayoutConstraint.activate([
                    ic.widthAnchor.constraint(equalToConstant: 13),
                    ic.heightAnchor.constraint(equalToConstant: 13)
                ])

                let lbTD = UILabel()
                lbTD.text = cot.tenCot.uppercased()
                lbTD.font = .systemFont(ofSize: 11, weight: .bold)
                lbTD.textColor = idx == 0 ? mau.forge : mau.blue

                let hangTD = UIStackView(arrangedSubviews: [ic, lbTD])
                hangTD.axis = .horizontal
                hangTD.spacing = 6
                hangTD.alignment = .center
                st.addArrangedSubview(hangTD)

                let tv = UITextView()
                let giaTri = banNhapChu[cot.id] ?? (dong.giaTri[cot.id]?.vanBan ?? "")
                tv.text = giaTri
                tv.font = idx == 0
                    ? .systemFont(ofSize: 15.5, weight: .bold)
                    : .monospacedDigitSystemFont(ofSize: 14, weight: .semibold)
                tv.textColor = mau.chuChinh
                tv.backgroundColor = mau.oPhu
                tv.layer.cornerRadius = 11
                tv.layer.borderWidth = 1
                tv.layer.borderColor = mau.vien.cgColor
                tv.textContainerInset = UIEdgeInsets(top: 10, left: 10, bottom: 10, right: 10)
                tv.inputAccessoryView = thanhPhu
                let soDong = max(1, giaTri.components(separatedBy: CharacterSet.newlines).count)
                let cao = idx == 0 ? 46 : CGFloat(max(78, min(160, soDong * 26 + 24)))
                tv.heightAnchor.constraint(equalToConstant: cao).isActive = true

                cacOChu[cot.id] = tv
                st.addArrangedSubview(tv)
            } else {
                // Cột Ảnh
                let thongTinAnh = dong.giaTri[cot.id]?.anh
                let dangTai = thongTinAnh.map { cacMaAnhDangTai.contains($0.maAnh) } ?? false

                let ic = UIImageView(image: UIImage(systemName: "photo.fill"))
                ic.tintColor = mau.sky
                ic.contentMode = .scaleAspectFit
                ic.translatesAutoresizingMaskIntoConstraints = false
                NSLayoutConstraint.activate([
                    ic.widthAnchor.constraint(equalToConstant: 13),
                    ic.heightAnchor.constraint(equalToConstant: 13)
                ])

                let lbTD = UILabel()
                lbTD.text = cot.tenCot.uppercased()
                lbTD.font = .systemFont(ofSize: 11, weight: .bold)
                lbTD.textColor = mau.sky

                let traiTD = UIStackView(arrangedSubviews: [ic, lbTD])
                traiTD.axis = .horizontal
                traiTD.spacing = 6
                traiTD.alignment = .center

                let lbTT = UILabel()
                if dangTai {
                    lbTT.text = "  Đang tải Drive...  "
                    lbTT.textColor = mau.sky
                    lbTT.backgroundColor = mau.sky.withAlphaComponent(0.14)
                } else if let tt = thongTinAnh {
                    lbTT.text = tt.daTaiLenDrive ? "  Đã lưu Drive  " : "  Bộ nhớ đệm  "
                    lbTT.textColor = tt.daTaiLenDrive ? mau.emerald : mau.forge
                    lbTT.backgroundColor = (tt.daTaiLenDrive ? mau.emerald : mau.forge).withAlphaComponent(0.14)
                } else {
                    lbTT.text = "  Chưa có ảnh  "
                    lbTT.textColor = mau.chuPhu
                    lbTT.backgroundColor = mau.oPhu
                }
                lbTT.font = .systemFont(ofSize: 10.5, weight: .semibold)
                lbTT.layer.cornerRadius = 8
                lbTT.clipsToBounds = true
                lbTT.heightAnchor.constraint(equalToConstant: 20).isActive = true

                let hangTD = UIStackView(arrangedSubviews: [traiTD, lbTT])
                hangTD.distribution = .equalSpacing
                hangTD.alignment = .center
                st.addArrangedSubview(hangTD)

                if let tt = thongTinAnh {
                    let khungAnh = UIView()
                    khungAnh.layer.cornerRadius = 12
                    khungAnh.clipsToBounds = true
                    khungAnh.backgroundColor = mau.oPhu
                    khungAnh.heightAnchor.constraint(equalToConstant: 185).isActive = true

                    let iv = UIImageView()
                    iv.contentMode = .scaleAspectFill
                    iv.clipsToBounds = true
                    iv.translatesAutoresizingMaskIntoConstraints = false
                    khungAnh.addSubview(iv)

                    let nutZoom = UIButton(type: .custom)
                    nutZoom.translatesAutoresizingMaskIntoConstraints = false
                    khungAnh.addSubview(nutZoom)
                    NSLayoutConstraint.activate([
                        iv.topAnchor.constraint(equalTo: khungAnh.topAnchor),
                        iv.bottomAnchor.constraint(equalTo: khungAnh.bottomAnchor),
                        iv.leadingAnchor.constraint(equalTo: khungAnh.leadingAnchor),
                        iv.trailingAnchor.constraint(equalTo: khungAnh.trailingAnchor),
                        nutZoom.topAnchor.constraint(equalTo: khungAnh.topAnchor),
                        nutZoom.bottomAnchor.constraint(equalTo: khungAnh.bottomAnchor),
                        nutZoom.leadingAnchor.constraint(equalTo: khungAnh.leadingAnchor),
                        nutZoom.trailingAnchor.constraint(equalTo: khungAnh.trailingAnchor)
                    ])
                    BoNhoDemAnh.dungChung.taiAnh(thongTin: tt) { [weak iv] img in
                        iv?.image = img ?? UIImage(systemName: "photo")
                    }
                    nutZoom.addAction(UIAction { [weak self] _ in
                        let xemVC = ManHinhXemAnhToanManHinh(thongTinAnh: tt, tieuDe: cot.tenCot)
                        let nav = UINavigationController(rootViewController: xemVC)
                        nav.modalPresentationStyle = .fullScreen
                        self?.present(nav, animated: true)
                    }, for: .touchUpInside)
                    st.addArrangedSubview(khungAnh)

                    // Hàng nút thao tác ảnh ngay bên dưới
                    var cacNutAnh: [UIButton] = []
                    cacNutAnh.append(taoNutNho(tieuDe: "Xem lớn", icon: "plus.magnifyingglass", mauChu: mau.sky, mau: mau) { [weak self] in
                        let xemVC = ManHinhXemAnhToanManHinh(thongTinAnh: tt, tieuDe: cot.tenCot)
                        let nav = UINavigationController(rootViewController: xemVC)
                        nav.modalPresentationStyle = .fullScreen
                        self?.present(nav, animated: true)
                    })
                    cacNutAnh.append(taoNutNho(tieuDe: "Đổi ảnh", icon: "camera", mauChu: mau.blue, mau: mau) { [weak self] in
                        self?.chonNguonAnh(idCot: cot.id)
                    })
                    if !tt.daTaiLenDrive {
                        cacNutAnh.append(taoNutNho(tieuDe: "Lên Drive", icon: "icloud.and.arrow.up", mauChu: mau.emerald, mau: mau) { [weak self] in
                            guard let self,
                                  let anhCache = BoNhoDemAnh.dungChung.layAnhTucThi(maAnh: tt.maAnh) else { return }
                            self.taiAnhLenDrive(anh: anhCache, maAnh: tt.maAnh, idCot: cot.id)
                        })
                    }
                    cacNutAnh.append(taoNutNho(tieuDe: "Xóa", icon: "trash", mauChu: mau.rose, mau: mau) { [weak self] in
                        self?.xoaAnh(idCot: cot.id)
                    })

                    let hangNutAnh = UIStackView(arrangedSubviews: cacNutAnh)
                    hangNutAnh.distribution = .fillEqually
                    hangNutAnh.spacing = 6
                    st.addArrangedSubview(hangNutAnh)
                } else {
                    let nutThemAnh = taoNutNho(tieuDe: "Chụp ảnh hoặc Chọn từ Thư viện", icon: "camera.fill", mauChu: mau.sky, mau: mau, cao: 44) { [weak self] in
                        self?.chonNguonAnh(idCot: cot.id)
                    }
                    st.addArrangedSubview(nutThemAnh)
                }
            }

            NSLayoutConstraint.activate([
                st.topAnchor.constraint(equalTo: the.topAnchor, constant: 13),
                st.bottomAnchor.constraint(equalTo: the.bottomAnchor, constant: -13),
                st.leadingAnchor.constraint(equalTo: the.leadingAnchor, constant: 14),
                st.trailingAnchor.constraint(equalTo: the.trailingAnchor, constant: -14)
            ])
            ngan.addArrangedSubview(the)
        }

        // Nút xóa dòng ở cuối
        let nutXoa = taoNutNho(tieuDe: "Xóa dòng này", icon: "trash", mauChu: mau.rose, mau: mau, cao: 46) { [weak self] in
            self?.xacNhanXoa()
        }
        ngan.addArrangedSubview(nutXoa)
    }

    private func taoNutNho(tieuDe: String, icon: String, mauChu: UIColor, mau: MauXuongCan, cao: CGFloat = 34, hanhDong: @escaping () -> Void) -> UIButton {
        let b = UIButton(type: .system)
        var cfg = UIButton.Configuration.plain()
        cfg.title = tieuDe
        cfg.image = UIImage(systemName: icon, withConfiguration: UIImage.SymbolConfiguration(pointSize: 11.5, weight: .semibold))
        cfg.imagePadding = 5
        cfg.baseForegroundColor = mauChu
        cfg.contentInsets = NSDirectionalEdgeInsets(top: 0, leading: 6, bottom: 0, trailing: 6)
        cfg.titleTextAttributesTransformer = UIConfigurationTextAttributesTransformer { inc in
            var out = inc
            out.font = UIFont.systemFont(ofSize: 12, weight: .semibold)
            return out
        }
        b.configuration = cfg
        b.backgroundColor = mauChu.withAlphaComponent(mau.toi ? 0.16 : 0.10)
        b.layer.cornerRadius = 11
        b.layer.borderWidth = 1
        b.layer.borderColor = mauChu.withAlphaComponent(0.26).cgColor
        b.heightAnchor.constraint(equalToConstant: cao).isActive = true
        b.addAction(UIAction { _ in hanhDong() }, for: .touchUpInside)
        return b
    }

    @objc private func luuTatCaThayDoi() {
        view.endEditing(true)
        luuTamChuDangGo()

        var dsBang = KhoDuLieu.dungChung.danhSachBangXuongCan
        guard let iBang = dsBang.firstIndex(where: { $0.id == idBang }),
              let iDong = dsBang[iBang].dong.firstIndex(where: { $0.id == idDong }) else {
            dismiss(animated: true)
            return
        }

        for cot in dsBang[iBang].cot where cot.loai == .chu {
            let txt = (banNhapChu[cot.id] ?? "").trimmingCharacters(in: .whitespacesAndNewlines)
            var o = dsBang[iBang].dong[iDong].giaTri[cot.id] ?? GiaTriOXuongCan()
            o.vanBan = txt
            dsBang[iBang].dong[iDong].giaTri[cot.id] = o
        }
        dsBang[iBang].dong[iDong].capNhatLuc = Date()
        dsBang[iBang].capNhatLuc = Date()
        KhoDuLieu.dungChung.luuBangXuongCan(dsBang, dongBoSupabase: true)

        dismiss(animated: true) { [weak self] in
            self?.khiLuuThanhCong()
        }
    }

    private func xacNhanXoa() {
        let alert = UIAlertController(title: "Xóa dòng #\(soThuTu)?", message: "Hành động này sẽ xóa toàn bộ thông số và ảnh của dòng này.", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Hủy", style: .cancel))
        alert.addAction(UIAlertAction(title: "Xóa", style: .destructive) { [weak self] _ in
            guard let self else { return }
            var dsBang = KhoDuLieu.dungChung.danhSachBangXuongCan
            if let iBang = dsBang.firstIndex(where: { $0.id == self.idBang }) {
                dsBang[iBang].dong.removeAll { $0.id == self.idDong }
                dsBang[iBang].capNhatLuc = Date()
                KhoDuLieu.dungChung.luuBangXuongCan(dsBang, dongBoSupabase: true)
            }
            self.dismiss(animated: true) {
                self.khiXoaDong()
            }
        })
        present(alert, animated: true)
    }

    private func xoaAnh(idCot: String) {
        var dsBang = KhoDuLieu.dungChung.danhSachBangXuongCan
        guard let iBang = dsBang.firstIndex(where: { $0.id == idBang }),
              let iDong = dsBang[iBang].dong.firstIndex(where: { $0.id == idDong }) else { return }
        dsBang[iBang].dong[iDong].giaTri.removeValue(forKey: idCot)
        dsBang[iBang].dong[iDong].capNhatLuc = Date()
        dsBang[iBang].capNhatLuc = Date()
        KhoDuLieu.dungChung.luuBangXuongCan(dsBang, dongBoSupabase: true)
        veNoiDung()
    }

    private func chonNguonAnh(idCot: String) {
        idCotAnhDangChon = idCot
        let sheet = UIAlertController(title: nil, message: nil, preferredStyle: .actionSheet)
        if UIImagePickerController.isSourceTypeAvailable(.camera) {
            sheet.addAction(UIAlertAction(title: "Chụp ảnh (Camera)", style: .default) { [weak self] _ in
                self?.moPicker(loai: .camera)
            })
        }
        sheet.addAction(UIAlertAction(title: "Chọn từ Thư viện", style: .default) { [weak self] _ in
            self?.moPicker(loai: .photoLibrary)
        })
        sheet.addAction(UIAlertAction(title: "Hủy", style: .cancel))
        if let pop = sheet.popoverPresentationController {
            pop.sourceView = view
            pop.sourceRect = CGRect(x: view.bounds.midX, y: view.bounds.midY, width: 1, height: 1)
        }
        present(sheet, animated: true)
    }

    private func moPicker(loai: UIImagePickerController.SourceType) {
        let picker = UIImagePickerController()
        picker.sourceType = loai
        picker.delegate = self
        picker.allowsEditing = false
        present(picker, animated: true)
    }

    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey: Any]) {
        picker.dismiss(animated: true)
        guard let anhGoc = info[.originalImage] as? UIImage,
              let idCot = idCotAnhDangChon else { return }

        let maAnh = "XC_\(UUID().uuidString)"
        BoNhoDemAnh.dungChung.luuAnh(anhGoc, maAnh: maAnh)
        let ttTam = ThongTinAnhXuongCan(maAnh: maAnh, driveFileId: nil, driveUrl: nil, capNhatLuc: Date(), daTaiLenDrive: false)
        capNhatAnhTrongKho(idCot: idCot, thongTin: ttTam)
        veNoiDung()
        taiAnhLenDrive(anh: anhGoc, maAnh: maAnh, idCot: idCot)
    }

    private func taiAnhLenDrive(anh: UIImage, maAnh: String, idCot: String) {
        let tenTep = "XuongCan_\(Int(Date().timeIntervalSince1970)).jpg"
        cacMaAnhDangTai.insert(maAnh)
        veNoiDung()

        DichVuGoogleDrive.dungChung.taiAnhLenDrive(anh: anh, tenTep: tenTep) { [weak self] fileId, driveUrl, _ in
            guard let self else { return }
            self.cacMaAnhDangTai.remove(maAnh)
            if let fileId, !fileId.isEmpty {
                BoNhoDemAnh.dungChung.luuAnh(anh, maAnh: fileId)
                let tt = ThongTinAnhXuongCan(maAnh: maAnh, driveFileId: fileId, driveUrl: driveUrl, capNhatLuc: Date(), daTaiLenDrive: true)
                self.capNhatAnhTrongKho(idCot: idCot, thongTin: tt)
            }
            self.veNoiDung()
        }
    }

    private func capNhatAnhTrongKho(idCot: String, thongTin: ThongTinAnhXuongCan) {
        var dsBang = KhoDuLieu.dungChung.danhSachBangXuongCan
        guard let iBang = dsBang.firstIndex(where: { $0.id == idBang }),
              let iDong = dsBang[iBang].dong.firstIndex(where: { $0.id == idDong }) else { return }
        var o = dsBang[iBang].dong[iDong].giaTri[idCot] ?? GiaTriOXuongCan()
        o.anh = thongTin
        dsBang[iBang].dong[iDong].giaTri[idCot] = o
        dsBang[iBang].dong[iDong].capNhatLuc = Date()
        dsBang[iBang].capNhatLuc = Date()
        KhoDuLieu.dungChung.luuBangXuongCan(dsBang, dongBoSupabase: true)
    }

    @objc private func dongSheet() {
        dismiss(animated: true)
    }
}

// MARK: - Bottom Sheet Thêm Dòng Mới (+ Dòng)

private final class ManHinhThemDongXuongCan: UIViewController {
    private let bang: BangXuongCan
    private let khiLuu: (DongXuongCan) -> Void
    private var cacONhap: [(idCot: String, o: UITextView)] = []

    init(bang: BangXuongCan, khiLuu: @escaping (DongXuongCan) -> Void) {
        self.bang = bang
        self.khiLuu = khiLuu
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) { fatalError("Khong ho tro coder") }

    override func viewDidLoad() {
        super.viewDidLoad()
        let mau = MauXuongCan(toi: KhoDuLieu.dungChung.caiDat.giaoDienToi)
        view.backgroundColor = mau.nen
        navigationItem.title = "Thêm Dòng Mới"
        navigationItem.leftBarButtonItem = UIBarButtonItem(title: "Hủy", style: .plain, target: self, action: #selector(huy))

        let bLuu = UIButton(type: .system)
        bLuu.setTitle("Lưu", for: .normal)
        bLuu.titleLabel?.font = .systemFont(ofSize: 13.5, weight: .bold)
        bLuu.setTitleColor(.white, for: .normal)
        bLuu.backgroundColor = mau.forge
        bLuu.layer.cornerRadius = 14
        bLuu.contentEdgeInsets = UIEdgeInsets(top: 6, left: 16, bottom: 6, right: 16)
        bLuu.addTarget(self, action: #selector(luu), for: .touchUpInside)
        navigationItem.rightBarButtonItem = UIBarButtonItem(customView: bLuu)

        let cuon = UIScrollView()
        cuon.keyboardDismissMode = .interactive
        cuon.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(cuon)

        let ngan = UIStackView()
        ngan.axis = .vertical
        ngan.spacing = 14
        ngan.translatesAutoresizingMaskIntoConstraints = false
        cuon.addSubview(ngan)

        let cacCotChu = bang.cot.sorted { $0.thuTu < $1.thuTu }.filter { $0.loai == .chu }
        for (idx, cot) in cacCotChu.enumerated() {
            let lb = UILabel()
            lb.text = cot.tenCot.uppercased()
            lb.font = .systemFont(ofSize: 11, weight: .bold)
            lb.textColor = idx == 0 ? mau.forge : mau.chuPhu

            let tv = UITextView()
            tv.font = idx == 0 ? .systemFont(ofSize: 15, weight: .semibold) : .monospacedDigitSystemFont(ofSize: 14, weight: .medium)
            tv.textColor = mau.chuChinh
            tv.backgroundColor = mau.the
            tv.layer.cornerRadius = 12
            tv.layer.borderWidth = 1
            tv.layer.borderColor = mau.vien.cgColor
            tv.textContainerInset = UIEdgeInsets(top: 10, left: 10, bottom: 10, right: 10)
            tv.heightAnchor.constraint(equalToConstant: idx == 0 ? 44 : 76).isActive = true

            cacONhap.append((cot.id, tv))
            let nhom = UIStackView(arrangedSubviews: [lb, tv])
            nhom.axis = .vertical
            nhom.spacing = 5
            ngan.addArrangedSubview(nhom)
        }

        let lbGhiChuAnh = UILabel()
        lbGhiChuAnh.text = "Mẹo: Sau khi lưu dòng, anh có thể chạm trực tiếp vào ô camera trên thẻ hoặc mở chi tiết để thêm nhiều ảnh."
        lbGhiChuAnh.font = .systemFont(ofSize: 12)
        lbGhiChuAnh.textColor = mau.chuPhu
        lbGhiChuAnh.numberOfLines = 0
        ngan.addArrangedSubview(lbGhiChuAnh)

        NSLayoutConstraint.activate([
            cuon.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            cuon.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            cuon.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            cuon.trailingAnchor.constraint(equalTo: view.trailingAnchor),

            ngan.topAnchor.constraint(equalTo: cuon.contentLayoutGuide.topAnchor, constant: 16),
            ngan.bottomAnchor.constraint(equalTo: cuon.contentLayoutGuide.bottomAnchor, constant: -40),
            ngan.leadingAnchor.constraint(equalTo: cuon.frameLayoutGuide.leadingAnchor, constant: 16),
            ngan.trailingAnchor.constraint(equalTo: cuon.frameLayoutGuide.trailingAnchor, constant: -16)
        ])
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        cacONhap.first?.o.becomeFirstResponder()
    }

    @objc private func huy() {
        dismiss(animated: true)
    }

    @objc private func luu() {
        var dongMoi = DongXuongCan(capNhatLuc: Date())
        for muc in cacONhap {
            let txt = muc.o.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
            if !txt.isEmpty {
                dongMoi.giaTri[muc.idCot] = GiaTriOXuongCan(vanBan: txt, anh: nil)
            }
        }
        khiLuu(dongMoi)
        dismiss(animated: true)
    }
}

// MARK: - Màn hình Nhập Văn Bản Cho Ô

final class ManHinhNhapVanBanO: UIViewController {
    private let tenCot: String
    private let giaTriBanDau: String
    private let khiLuu: (String) -> Void
    private let oVanBan = UITextView()

    init(tenCot: String, giaTriBanDau: String, khiLuu: @escaping (String) -> Void) {
        self.tenCot = tenCot
        self.giaTriBanDau = giaTriBanDau
        self.khiLuu = khiLuu
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("Khong ho tro coder")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        let mau = MauXuongCan(toi: KhoDuLieu.dungChung.caiDat.giaoDienToi)
        view.backgroundColor = mau.nen
        navigationItem.title = tenCot

        navigationItem.leftBarButtonItem = UIBarButtonItem(title: "Hủy", style: .plain, target: self, action: #selector(huy))
        navigationItem.rightBarButtonItem = UIBarButtonItem(title: "Lưu", style: .done, target: self, action: #selector(luu))

        oVanBan.text = giaTriBanDau
        oVanBan.font = .systemFont(ofSize: 16)
        oVanBan.textColor = mau.chuChinh
        oVanBan.backgroundColor = mau.the
        oVanBan.layer.cornerRadius = 14
        oVanBan.layer.borderWidth = 1
        oVanBan.layer.borderColor = mau.vien.cgColor
        oVanBan.textContainerInset = UIEdgeInsets(top: 12, left: 10, bottom: 12, right: 10)
        oVanBan.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(oVanBan)

        NSLayoutConstraint.activate([
            oVanBan.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 14),
            oVanBan.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            oVanBan.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            oVanBan.heightAnchor.constraint(equalToConstant: 190)
        ])
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        oVanBan.becomeFirstResponder()
    }

    @objc private func huy() {
        dismiss(animated: true)
    }

    @objc private func luu() {
        let chu = oVanBan.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        khiLuu(chu)
        dismiss(animated: true)
    }
}

// MARK: - Màn hình Xem Ảnh Phóng To Toàn Màn Hình

final class ManHinhXemAnhToanManHinh: UIViewController, UIScrollViewDelegate {
    private let thongTinAnh: ThongTinAnhXuongCan
    private let tieuDeAnh: String
    private let cuonZoom = UIScrollView()
    private let khungAnh = UIImageView()

    init(thongTinAnh: ThongTinAnhXuongCan, tieuDe: String) {
        self.thongTinAnh = thongTinAnh
        self.tieuDeAnh = tieuDe
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("Khong ho tro coder")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .black
        navigationItem.title = tieuDeAnh
        navigationItem.leftBarButtonItem = UIBarButtonItem(title: "Đóng", style: .done, target: self, action: #selector(dong))
        navigationItem.rightBarButtonItem = UIBarButtonItem(
            image: UIImage(systemName: "square.and.arrow.up"),
            style: .plain,
            target: self,
            action: #selector(chiaSeAnh)
        )

        cuonZoom.delegate = self
        cuonZoom.minimumZoomScale = 1.0
        cuonZoom.maximumZoomScale = 5.0
        cuonZoom.bouncesZoom = true
        cuonZoom.alwaysBounceHorizontal = false
        cuonZoom.alwaysBounceVertical = false
        cuonZoom.backgroundColor = .black
        cuonZoom.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(cuonZoom)

        khungAnh.contentMode = .scaleAspectFit
        khungAnh.translatesAutoresizingMaskIntoConstraints = false
        cuonZoom.addSubview(khungAnh)

        NSLayoutConstraint.activate([
            cuonZoom.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            cuonZoom.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            cuonZoom.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            cuonZoom.trailingAnchor.constraint(equalTo: view.trailingAnchor),

            khungAnh.leadingAnchor.constraint(equalTo: cuonZoom.contentLayoutGuide.leadingAnchor),
            khungAnh.trailingAnchor.constraint(equalTo: cuonZoom.contentLayoutGuide.trailingAnchor),
            khungAnh.topAnchor.constraint(equalTo: cuonZoom.contentLayoutGuide.topAnchor),
            khungAnh.bottomAnchor.constraint(equalTo: cuonZoom.contentLayoutGuide.bottomAnchor),
            khungAnh.widthAnchor.constraint(equalTo: cuonZoom.frameLayoutGuide.widthAnchor),
            khungAnh.heightAnchor.constraint(equalTo: cuonZoom.frameLayoutGuide.heightAnchor)
        ])

        BoNhoDemAnh.dungChung.taiAnh(thongTin: thongTinAnh) { [weak self] img in
            self?.khungAnh.image = img
        }
    }

    func viewForZooming(in scrollView: UIScrollView) -> UIView? {
        khungAnh
    }

    @objc private func dong() {
        dismiss(animated: true)
    }

    @objc private func chiaSeAnh() {
        guard let img = khungAnh.image else { return }
        let ac = UIActivityViewController(activityItems: [img], applicationActivities: nil)
        present(ac, animated: true)
    }
}

// MARK: - Màn hình Kết Nối Google Drive Trực Tiếp Qua OAuth 2.0

final class ManHinhCauHinhDriveXuongCan: UIViewController {
    private let oClientId = UITextField()
    private let oClientSecret = UITextField()
    private let oRefreshToken = UITextField()
    private let oFolderId = UITextField()
    private let nutTestDrive = UIButton(type: .system)

    override func viewDidLoad() {
        super.viewDidLoad()
        let mau = MauXuongCan(toi: KhoDuLieu.dungChung.caiDat.giaoDienToi)
        view.backgroundColor = mau.nen
        navigationItem.title = "Kết nối Google Drive (OAuth 2.0)"

        navigationItem.leftBarButtonItem = UIBarButtonItem(title: "Đóng", style: .plain, target: self, action: #selector(dong))
        navigationItem.rightBarButtonItem = UIBarButtonItem(title: "Lưu", style: .done, target: self, action: #selector(luu))

        var cd = KhoDuLieu.dungChung.caiDat
        cd.chuanHoaKeyDrive()
        oClientId.text = cd.driveClientId
        oClientSecret.text = cd.driveClientSecret
        oRefreshToken.text = cd.driveRefreshToken
        oFolderId.text = cd.driveFolderId

        let cuon = UIScrollView()
        cuon.keyboardDismissMode = .interactive
        cuon.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(cuon)

        let ngan = UIStackView()
        ngan.axis = .vertical
        ngan.spacing = 12
        ngan.translatesAutoresizingMaskIntoConstraints = false
        cuon.addSubview(ngan)

        var chTest = UIButton.Configuration.filled()
        chTest.title = "🧪 Test thử tải 1 ảnh lên Google Drive"
        chTest.baseBackgroundColor = mau.emerald
        chTest.cornerStyle = .medium
        nutTestDrive.configuration = chTest
        nutTestDrive.heightAnchor.constraint(equalToConstant: 44).isActive = true
        nutTestDrive.addTarget(self, action: #selector(testTaiAnhLenDrive), for: .touchUpInside)

        let hopHuongDan = UILabel()
        hopHuongDan.numberOfLines = 0
        hopHuongDan.font = .systemFont(ofSize: 12.5)
        hopHuongDan.textColor = mau.chuPhu
        hopHuongDan.text = """
        📌 CÁCH LẤY THÔNG TIN OAUTH 2.0 GOOGLE DRIVE (KHÔNG DÙNG SCRIPT):
        1. Vào console.cloud.google.com -> APIs & Services -> Library -> bật "Google Drive API".
        2. Vào Credentials -> Create Credentials -> OAuth client ID (loại Web application), mục Authorized redirect URIs thêm:
           https://developers.google.com/oauthplayground
           Copy Client ID và Client Secret dán vào 2 ô trên.
        3. Mở developers.google.com/oauthplayground -> bấm bánh răng góc phải trên -> tích "Use your own OAuth credentials" và nhập Client ID, Secret.
        4. Cột trái chọn Drive API v3 -> https://www.googleapis.com/auth/drive.file -> bấm Authorize APIs -> bấm Exchange authorization code for tokens -> copy Refresh token (1//04...) dán vào ô thứ 3.
        """

        [
            taoNhomONhap("1. OAuth Client ID:", oClientId, goiY: "...apps.googleusercontent.com", mau: mau),
            taoNhomONhap("2. OAuth Client Secret:", oClientSecret, goiY: "GOCSPX-...", mau: mau),
            taoNhomONhap("3. OAuth Refresh Token (hoặc Access Token ya29...):", oRefreshToken, goiY: "1//04...", mau: mau),
            taoNhomONhap("4. Link hoặc ID Thư mục Google Drive (Tùy chọn):", oFolderId, goiY: "Để trống sẽ lưu vào thư mục gốc Drive", mau: mau),
            nutTestDrive,
            hopHuongDan
        ].forEach { ngan.addArrangedSubview($0) }

        NSLayoutConstraint.activate([
            cuon.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            cuon.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            cuon.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            cuon.trailingAnchor.constraint(equalTo: view.trailingAnchor),

            ngan.topAnchor.constraint(equalTo: cuon.contentLayoutGuide.topAnchor, constant: 16),
            ngan.bottomAnchor.constraint(equalTo: cuon.contentLayoutGuide.bottomAnchor, constant: -28),
            ngan.leadingAnchor.constraint(equalTo: cuon.frameLayoutGuide.leadingAnchor, constant: 16),
            ngan.trailingAnchor.constraint(equalTo: cuon.frameLayoutGuide.trailingAnchor, constant: -16)
        ])
    }

    private func taoNhomONhap(_ tieuDe: String, _ tf: UITextField, goiY: String, mau: MauXuongCan) -> UIStackView {
        let lb = UILabel()
        lb.text = tieuDe
        lb.font = .systemFont(ofSize: 12.5, weight: .semibold)
        lb.textColor = mau.chuChinh

        tf.borderStyle = .none
        tf.backgroundColor = mau.the
        tf.textColor = mau.chuChinh
        tf.layer.cornerRadius = 11
        tf.layer.borderWidth = 1
        tf.layer.borderColor = mau.vien.cgColor
        tf.font = .monospacedSystemFont(ofSize: 13, weight: .regular)
        tf.placeholder = goiY
        tf.autocapitalizationType = .none
        tf.autocorrectionType = .no
        tf.clearButtonMode = .whileEditing
        tf.leftView = UIView(frame: CGRect(x: 0, y: 0, width: 10, height: 40))
        tf.leftViewMode = .always
        tf.heightAnchor.constraint(equalToConstant: 42).isActive = true

        let st = UIStackView(arrangedSubviews: [lb, tf])
        st.axis = .vertical
        st.spacing = 5
        return st
    }

    private func luuTamVaoKho() {
        var cd = KhoDuLieu.dungChung.caiDat
        let cid = oClientId.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        let csec = oClientSecret.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        let rtok = oRefreshToken.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        cd.driveClientId = cid.isEmpty ? HangSoDriveMacDinh.clientId : cid
        cd.driveClientSecret = csec.isEmpty ? HangSoDriveMacDinh.clientSecret : csec
        cd.driveRefreshToken = rtok.isEmpty ? HangSoDriveMacDinh.refreshToken : rtok
        cd.driveFolderId = DichVuGoogleDrive.chuanHoaFolderId(oFolderId.text ?? "")
        oClientId.text = cd.driveClientId
        oClientSecret.text = cd.driveClientSecret
        oRefreshToken.text = cd.driveRefreshToken
        oFolderId.text = cd.driveFolderId
        KhoDuLieu.dungChung.luuCaiDat(cd, thongBao: false)
    }

    @objc private func testTaiAnhLenDrive() {
        view.endEditing(true)
        luuTamVaoKho()

        let boVe = UIGraphicsImageRenderer(size: CGSize(width: 400, height: 260))
        let anhTest = boVe.image { ctx in
            UIColor.systemBlue.setFill()
            ctx.fill(CGRect(x: 0, y: 0, width: 400, height: 260))
            let chu = "TEST GOOGLE DRIVE API V3\n\(TienIchLich.dinhDangNgayViet.string(from: Date()))" as NSString
            let attrs: [NSAttributedString.Key: Any] = [
                .font: UIFont.boldSystemFont(ofSize: 22),
                .foregroundColor: UIColor.white
            ]
            chu.draw(in: CGRect(x: 30, y: 90, width: 340, height: 100), withAttributes: attrs)
        }

        nutTestDrive.isEnabled = false
        DichVuGoogleDrive.dungChung.taiAnhLenDrive(anh: anhTest, tenTep: "Test_XuongCan_Drive.jpg") { [weak self] fileId, driveUrl, loi in
            guard let self else { return }
            self.nutTestDrive.isEnabled = true
            if let fileId, !fileId.isEmpty {
                self.hienThongBao(
                    tieuDe: "✅ Tải lên Google Drive Thành Công!",
                    noiDung: "Ảnh đã lưu vào Google Drive!\n• File ID: \(fileId)\n• Link: \(driveUrl ?? "")"
                )
            } else {
                self.hienThongBao(
                    tieuDe: "❌ Chưa tải lên được Google Drive",
                    noiDung: loi ?? "Lỗi không xác định."
                )
            }
        }
    }

    private func hienThongBao(tieuDe: String, noiDung: String) {
        let alert = UIAlertController(title: tieuDe, message: noiDung, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Đóng", style: .default))
        present(alert, animated: true)
    }

    @objc private func dong() {
        dismiss(animated: true)
    }

    @objc private func luu() {
        view.endEditing(true)
        luuTamVaoKho()
        dismiss(animated: true)
    }
}
