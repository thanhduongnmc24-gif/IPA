import UIKit
import PhotosUI
import UniformTypeIdentifiers

// MARK: - Bảng màu hiện đại cho Cài Đặt (Hỗ trợ Light & Dark Mode trực tiếp)

private struct MauCaiDat {
    let toi: Bool

    var nen: UIColor {
        toi ? UIColor(red: 0.059, green: 0.090, blue: 0.165, alpha: 1) // #0F172A
            : UIColor(red: 0.953, green: 0.961, blue: 0.973, alpha: 1) // #F3F5F8
    }
    var the: UIColor {
        toi ? UIColor(red: 0.118, green: 0.161, blue: 0.231, alpha: 1) // #1E293B
            : .white
    }
    var oPhu: UIColor {
        toi ? UIColor(red: 0.090, green: 0.125, blue: 0.196, alpha: 1) // #172032
            : UIColor(red: 0.973, green: 0.980, blue: 0.988, alpha: 1) // #F8FAFC
    }
    var oSegment: UIColor {
        toi ? UIColor(red: 0.075, green: 0.110, blue: 0.180, alpha: 1)
            : UIColor(red: 0.945, green: 0.961, blue: 0.976, alpha: 1) // #F1F5F9
    }
    var vien: UIColor {
        toi ? UIColor(red: 0.200, green: 0.255, blue: 0.333, alpha: 0.9) // #334155
            : UIColor(red: 0.886, green: 0.910, blue: 0.941, alpha: 1)   // #E2E8F0
    }
    var vachNgan: UIColor {
        toi ? UIColor(red: 0.200, green: 0.255, blue: 0.333, alpha: 0.65)
            : UIColor(red: 0.945, green: 0.961, blue: 0.976, alpha: 1)
    }
    var chuChinh: UIColor {
        toi ? UIColor(red: 0.973, green: 0.980, blue: 0.988, alpha: 1) // #F8FAFC
            : UIColor(red: 0.059, green: 0.090, blue: 0.165, alpha: 1) // #0F172A
    }
    var chuPhu: UIColor {
        toi ? UIColor(red: 0.580, green: 0.639, blue: 0.722, alpha: 1) // #94A3B8
            : UIColor(red: 0.392, green: 0.455, blue: 0.545, alpha: 1) // #64748B
    }
    var brand: UIColor {
        toi ? UIColor(red: 0.220, green: 0.741, blue: 0.973, alpha: 1) // #38BDF8
            : UIColor(red: 0.008, green: 0.518, blue: 0.780, alpha: 1) // #0284C7
    }
    var chuTrenBrand: UIColor {
        toi ? UIColor(red: 0.031, green: 0.071, blue: 0.145, alpha: 1) // #081225
            : .white
    }
    var emerald: UIColor {
        toi ? UIColor(red: 0.204, green: 0.827, blue: 0.600, alpha: 1) // #34D399
            : UIColor(red: 0.020, green: 0.588, blue: 0.412, alpha: 1) // #059669
    }
    var rose: UIColor {
        toi ? UIColor(red: 0.984, green: 0.443, blue: 0.522, alpha: 1) // #FB7185
            : UIColor(red: 0.882, green: 0.114, blue: 0.282, alpha: 1) // #E11D48
    }
    var amber: UIColor {
        toi ? UIColor(red: 0.984, green: 0.749, blue: 0.141, alpha: 1) // #FBBF24
            : UIColor(red: 0.851, green: 0.467, blue: 0.024, alpha: 1) // #D97706
    }
    var indigo: UIColor {
        toi ? UIColor(red: 0.506, green: 0.549, blue: 0.973, alpha: 1) // #818CF8
            : UIColor(red: 0.310, green: 0.275, blue: 0.898, alpha: 1) // #4F46E5
    }
    var violet: UIColor {
        toi ? UIColor(red: 0.655, green: 0.545, blue: 0.980, alpha: 1) // #A78BFA
            : UIColor(red: 0.486, green: 0.227, blue: 0.929, alpha: 1) // #7C3AED
    }
    var orange: UIColor {
        toi ? UIColor(red: 0.984, green: 0.573, blue: 0.235, alpha: 1) // #FB923C
            : UIColor(red: 0.918, green: 0.345, blue: 0.047, alpha: 1) // #EA580C
    }
    var blue: UIColor {
        toi ? UIColor(red: 0.376, green: 0.647, blue: 0.980, alpha: 1) // #60A5FA
            : UIColor(red: 0.145, green: 0.388, blue: 0.922, alpha: 1) // #2563EB
    }
    var pillActiveBg: UIColor {
        toi ? brand : UIColor(red: 0.059, green: 0.090, blue: 0.165, alpha: 1)
    }
    var pillActiveText: UIColor {
        toi ? chuTrenBrand : .white
    }
}

// MARK: - Gradient Avatar cho Tài khoản Supabase

private final class AvatarGradientView: UIView {
    private let grad = CAGradientLayer()
    private let lbChu = UILabel()
    private let chamOnline = UIView()

    override init(frame: CGRect) {
        super.init(frame: frame)
        grad.colors = [
            UIColor(red: 0.055, green: 0.647, blue: 0.914, alpha: 1).cgColor,
            UIColor(red: 0.310, green: 0.275, blue: 0.898, alpha: 1).cgColor
        ]
        grad.startPoint = CGPoint(x: 0, y: 0)
        grad.endPoint = CGPoint(x: 1, y: 1)
        grad.cornerRadius = 21
        layer.addSublayer(grad)

        lbChu.font = .systemFont(ofSize: 14, weight: .bold)
        lbChu.textColor = .white
        lbChu.textAlignment = .center
        lbChu.translatesAutoresizingMaskIntoConstraints = false
        addSubview(lbChu)

        chamOnline.backgroundColor = UIColor(red: 0.063, green: 0.725, blue: 0.506, alpha: 1)
        chamOnline.layer.cornerRadius = 6
        chamOnline.layer.borderWidth = 2
        chamOnline.translatesAutoresizingMaskIntoConstraints = false
        addSubview(chamOnline)

        NSLayoutConstraint.activate([
            widthAnchor.constraint(equalToConstant: 42),
            heightAnchor.constraint(equalToConstant: 42),
            lbChu.centerXAnchor.constraint(equalTo: centerXAnchor),
            lbChu.centerYAnchor.constraint(equalTo: centerYAnchor),
            chamOnline.widthAnchor.constraint(equalToConstant: 12),
            chamOnline.heightAnchor.constraint(equalToConstant: 12),
            chamOnline.trailingAnchor.constraint(equalTo: trailingAnchor, constant: 1),
            chamOnline.bottomAnchor.constraint(equalTo: bottomAnchor, constant: 1)
        ])
    }

    required init?(coder: NSCoder) { fatalError("Khong ho tro coder") }

    override func layoutSubviews() {
        super.layoutSubviews()
        grad.frame = bounds
    }

    func cauHinh(chuVietTat: String, mauVienThe: UIColor) {
        lbChu.text = chuVietTat
        chamOnline.layer.borderColor = mauVienThe.cgColor
    }
}

// MARK: - Thanh tiến trình dung lượng Cache có Gradient

private final class ThanhTienTrinhCache: UIView {
    private let thanhMau = UIView()
    private let grad = CAGradientLayer()
    private var rangBuocRong: NSLayoutConstraint?

    override init(frame: CGRect) {
        super.init(frame: frame)
        layer.cornerRadius = 3
        clipsToBounds = true

        thanhMau.layer.cornerRadius = 3
        thanhMau.clipsToBounds = true
        thanhMau.translatesAutoresizingMaskIntoConstraints = false
        addSubview(thanhMau)

        grad.colors = [
            UIColor(red: 0.055, green: 0.647, blue: 0.914, alpha: 1).cgColor,
            UIColor(red: 0.961, green: 0.620, blue: 0.043, alpha: 1).cgColor
        ]
        grad.startPoint = CGPoint(x: 0, y: 0.5)
        grad.endPoint = CGPoint(x: 1, y: 0.5)
        thanhMau.layer.addSublayer(grad)

        let w = thanhMau.widthAnchor.constraint(equalTo: widthAnchor, multiplier: 0.05)
        rangBuocRong = w
        NSLayoutConstraint.activate([
            heightAnchor.constraint(equalToConstant: 6),
            thanhMau.topAnchor.constraint(equalTo: topAnchor),
            thanhMau.bottomAnchor.constraint(equalTo: bottomAnchor),
            thanhMau.leadingAnchor.constraint(equalTo: leadingAnchor),
            w
        ])
    }

    required init?(coder: NSCoder) { fatalError("Khong ho tro coder") }

    override func layoutSubviews() {
        super.layoutSubviews()
        grad.frame = thanhMau.bounds
    }

    func datTiLe(_ tiLe: CGFloat, mauNen: UIColor) {
        backgroundColor = mauNen
        let clamped = max(0.0, min(1.0, tiLe))
        rangBuocRong?.isActive = false
        if clamped <= 0.001 {
            rangBuocRong = thanhMau.widthAnchor.constraint(equalToConstant: 0)
        } else {
            rangBuocRong = thanhMau.widthAnchor.constraint(equalTo: widthAnchor, multiplier: clamped)
        }
        rangBuocRong?.isActive = true
        setNeedsLayout()
    }
}

// MARK: - Màn hình Cài Đặt hiện đại

final class ManHinhCaiDat: UIViewController, PHPickerViewControllerDelegate, UIScrollViewDelegate {
    private let thanhNhayNhanhWrap = UIView()
    private let thanhNhayNhanhCuon = UIScrollView()
    private let nganNhayNhanh = UIStackView()
    private let vachThanhNhay = UIView()

    private let cuon = UIScrollView()
    private let nganChinh = UIStackView()

    private let toastWrap = UIView()
    private let toastIcon = UIImageView()
    private let toastLabel = UILabel()
    private var toastTimer: Timer?

    // Bản nháp cài đặt: Mọi thay đổi lưu vào biến tạm, bấm "Lưu" mới áp dụng toàn app
    private var banNhap: CaiDatUngDung = KhoDuLieu.dungChung.caiDat
    private let oGemini = UITextField()
    private var dangHienKey = false

    // Mốc nhảy nhanh cho 4 nhóm chính
    private var mucTaiKhoan: UIView?
    private var mucGiaoDien: UIView?
    private var mucChuKy: UIView?
    private var mucAI: UIView?
    private var chiSoNhayDangChon: Int = 0
    private var cacNutNhay: [UIButton] = []

    // Các cụm thời gian thông báo để làm mờ khi tắt công tắc
    private var cumGioCa: UIView?
    private var cumGioThucDon: UIView?
    private var cumGioLenhSX: UIView?
    private var cumGioSuKienNam: UIView?

    // Cụm hiển thị chu kỳ ca để cập nhật nhanh không cần dựng lại toàn màn hình
    private var nganDongChuKy: UIStackView?
    private var nhanSoBuoc: UILabel?

    private var mauHienTai: MauCaiDat {
        MauCaiDat(toi: banNhap.giaoDienToi)
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        navigationItem.title = "Cài Đặt"
        banNhap = KhoDuLieu.dungChung.caiDat
        capNhatNutLuuNav()
        thietLapBoCuc()

        NotificationCenter.default.addObserver(self, selector: #selector(khiBanPhimHien(_:)), name: UIResponder.keyboardWillShowNotification, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(khiBanPhimAn(_:)), name: UIResponder.keyboardWillHideNotification, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(khiDongBoXong), name: .duLieuDongBoXong, object: nil)

        let cham = UITapGestureRecognizer(target: self, action: #selector(anBanPhim))
        cham.cancelsTouchesInView = false
        view.addGestureRecognizer(cham)

        veGiaoDien()
    }

    deinit {
        NotificationCenter.default.removeObserver(self)
        toastTimer?.invalidate()
    }

    private func capNhatNutLuuNav() {
        let mau = mauHienTai
        let nut = UIButton(type: .system)
        nut.setTitle("Lưu", for: .normal)
        nut.titleLabel?.font = .systemFont(ofSize: 13.5, weight: .bold)
        nut.setTitleColor(mau.chuTrenBrand, for: .normal)
        nut.backgroundColor = mau.brand
        nut.layer.cornerRadius = 15
        nut.contentEdgeInsets = UIEdgeInsets(top: 6, left: 16, bottom: 6, right: 16)
        nut.addTarget(self, action: #selector(bamLuuCaiDat), for: .touchUpInside)
        navigationItem.rightBarButtonItem = UIBarButtonItem(customView: nut)
    }

    private func thietLapBoCuc() {
        // Thanh Quick-Jump Pill ghim ngay dưới thanh điều hướng
        thanhNhayNhanhWrap.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(thanhNhayNhanhWrap)

        thanhNhayNhanhCuon.showsHorizontalScrollIndicator = false
        thanhNhayNhanhCuon.translatesAutoresizingMaskIntoConstraints = false
        thanhNhayNhanhWrap.addSubview(thanhNhayNhanhCuon)

        nganNhayNhanh.axis = .horizontal
        nganNhayNhanh.spacing = 7
        nganNhayNhanh.alignment = .center
        nganNhayNhanh.translatesAutoresizingMaskIntoConstraints = false
        thanhNhayNhanhCuon.addSubview(nganNhayNhanh)

        vachThanhNhay.translatesAutoresizingMaskIntoConstraints = false
        thanhNhayNhanhWrap.addSubview(vachThanhNhay)

        // Vùng cuộn chính
        cuon.keyboardDismissMode = .interactive
        cuon.alwaysBounceVertical = true
        cuon.delegate = self
        cuon.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(cuon)

        nganChinh.axis = .vertical
        nganChinh.spacing = 18
        nganChinh.translatesAutoresizingMaskIntoConstraints = false
        cuon.addSubview(nganChinh)

        // Toast nổi ở đáy màn hình
        toastWrap.layer.cornerRadius = 18
        toastWrap.layer.shadowColor = UIColor.black.cgColor
        toastWrap.layer.shadowOpacity = 0.22
        toastWrap.layer.shadowRadius = 14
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

        NSLayoutConstraint.activate([
            thanhNhayNhanhWrap.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            thanhNhayNhanhWrap.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            thanhNhayNhanhWrap.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            thanhNhayNhanhWrap.heightAnchor.constraint(equalToConstant: 46),

            thanhNhayNhanhCuon.topAnchor.constraint(equalTo: thanhNhayNhanhWrap.topAnchor),
            thanhNhayNhanhCuon.bottomAnchor.constraint(equalTo: thanhNhayNhanhWrap.bottomAnchor, constant: -1),
            thanhNhayNhanhCuon.leadingAnchor.constraint(equalTo: thanhNhayNhanhWrap.leadingAnchor),
            thanhNhayNhanhCuon.trailingAnchor.constraint(equalTo: thanhNhayNhanhWrap.trailingAnchor),

            nganNhayNhanh.topAnchor.constraint(equalTo: thanhNhayNhanhCuon.contentLayoutGuide.topAnchor),
            nganNhayNhanh.bottomAnchor.constraint(equalTo: thanhNhayNhanhCuon.contentLayoutGuide.bottomAnchor),
            nganNhayNhanh.leadingAnchor.constraint(equalTo: thanhNhayNhanhCuon.contentLayoutGuide.leadingAnchor, constant: 14),
            nganNhayNhanh.trailingAnchor.constraint(equalTo: thanhNhayNhanhCuon.contentLayoutGuide.trailingAnchor, constant: -14),
            nganNhayNhanh.heightAnchor.constraint(equalTo: thanhNhayNhanhCuon.frameLayoutGuide.heightAnchor),

            vachThanhNhay.leadingAnchor.constraint(equalTo: thanhNhayNhanhWrap.leadingAnchor),
            vachThanhNhay.trailingAnchor.constraint(equalTo: thanhNhayNhanhWrap.trailingAnchor),
            vachThanhNhay.bottomAnchor.constraint(equalTo: thanhNhayNhanhWrap.bottomAnchor),
            vachThanhNhay.heightAnchor.constraint(equalToConstant: 0.7),

            cuon.topAnchor.constraint(equalTo: thanhNhayNhanhWrap.bottomAnchor),
            cuon.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            cuon.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            cuon.trailingAnchor.constraint(equalTo: view.trailingAnchor),

            nganChinh.topAnchor.constraint(equalTo: cuon.contentLayoutGuide.topAnchor, constant: 14),
            nganChinh.bottomAnchor.constraint(equalTo: cuon.contentLayoutGuide.bottomAnchor, constant: -60),
            nganChinh.leadingAnchor.constraint(equalTo: cuon.frameLayoutGuide.leadingAnchor, constant: 14),
            nganChinh.trailingAnchor.constraint(equalTo: cuon.frameLayoutGuide.trailingAnchor, constant: -14),

            toastWrap.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -14),
            toastWrap.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            toastWrap.widthAnchor.constraint(lessThanOrEqualTo: view.widthAnchor, constant: -32),
            toastIcon.widthAnchor.constraint(equalToConstant: 18),
            toastIcon.heightAnchor.constraint(equalToConstant: 18),
            nganToast.topAnchor.constraint(equalTo: toastWrap.topAnchor, constant: 11),
            nganToast.bottomAnchor.constraint(equalTo: toastWrap.bottomAnchor, constant: -11),
            nganToast.leadingAnchor.constraint(equalTo: toastWrap.leadingAnchor, constant: 15),
            nganToast.trailingAnchor.constraint(equalTo: toastWrap.trailingAnchor, constant: -15)
        ])

        cuon.contentInset = UIEdgeInsets(top: 0, left: 0, bottom: 56, right: 0)
        dungThanhNhayNhanh()
    }

    private func dungThanhNhayNhanh() {
        let danhSach = ["Tài khoản & Lưu trữ", "Giao diện & Tab", "Chu kỳ & Thông báo", "AI Quét Lệnh"]
        cacNutNhay.removeAll()
        nganNhayNhanh.arrangedSubviews.forEach {
            nganNhayNhanh.removeArrangedSubview($0)
            $0.removeFromSuperview()
        }
        for (idx, ten) in danhSach.enumerated() {
            let b = UIButton(type: .system)
            b.setTitle(ten, for: .normal)
            b.titleLabel?.font = .systemFont(ofSize: 12, weight: .semibold)
            b.layer.cornerRadius = 15
            b.contentEdgeInsets = UIEdgeInsets(top: 6, left: 13, bottom: 6, right: 13)
            b.tag = idx
            b.addTarget(self, action: #selector(bamNhayNhanh(_:)), for: .touchUpInside)
            cacNutNhay.append(b)
            nganNhayNhanh.addArrangedSubview(b)
        }
    }

    private func capNhatMauThanhNhay() {
        let mau = mauHienTai
        thanhNhayNhanhWrap.backgroundColor = mau.nen.withAlphaComponent(0.96)
        vachThanhNhay.backgroundColor = mau.vien
        for (idx, b) in cacNutNhay.enumerated() {
            let active = (idx == chiSoNhayDangChon)
            b.backgroundColor = active ? mau.pillActiveBg : mau.the
            b.setTitleColor(active ? mau.pillActiveText : mau.chuPhu, for: .normal)
            b.layer.borderWidth = active ? 0 : 1
            b.layer.borderColor = mau.vien.cgColor
        }
    }

    @objc private func bamNhayNhanh(_ sender: UIButton) {
        chiSoNhayDangChon = sender.tag
        capNhatMauThanhNhay()
        let dich: UIView?
        switch sender.tag {
        case 0: dich = mucTaiKhoan
        case 1: dich = mucGiaoDien
        case 2: dich = mucChuKy
        default: dich = mucAI
        }
        guard let v = dich else { return }
        let khung = v.convert(v.bounds, to: cuon)
        let maxY = max(0, cuon.contentSize.height - cuon.bounds.height + cuon.contentInset.bottom)
        let y = min(max(0, khung.minY - 12), maxY)
        cuon.setContentOffset(CGPoint(x: 0, y: y), animated: true)
    }

    @objc private func anBanPhim() {
        view.endEditing(true)
    }

    @objc private func khiBanPhimHien(_ notif: Notification) {
        guard let userInfo = notif.userInfo,
              let kbFrame = userInfo[UIResponder.keyboardFrameEndUserInfoKey] as? CGRect else { return }
        let kbHeight = kbFrame.height
        cuon.contentInset.bottom = kbHeight + 40
        cuon.verticalScrollIndicatorInsets.bottom = kbHeight
        if oGemini.isFirstResponder {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) { [weak self] in
                guard let self else { return }
                let khung = self.oGemini.convert(self.oGemini.bounds, to: self.cuon)
                self.cuon.scrollRectToVisible(khung.insetBy(dx: 0, dy: -60), animated: true)
            }
        }
    }

    @objc private func khiBanPhimAn(_ notif: Notification) {
        cuon.contentInset.bottom = 56
        cuon.verticalScrollIndicatorInsets.bottom = 0
    }

    @objc private func khiDongBoXong() {
        banNhap = KhoDuLieu.dungChung.caiDat
        veGiaoDien()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        let hienTai = KhoDuLieu.dungChung.caiDat
        banNhap.driveClientId = hienTai.driveClientId
        banNhap.driveClientSecret = hienTai.driveClientSecret
        banNhap.driveRefreshToken = hienTai.driveRefreshToken
        banNhap.driveFolderId = hienTai.driveFolderId
        if banNhap.thuTuTab != hienTai.thuTuTab {
            banNhap.thuTuTab = hienTai.thuTuTab
        }
        veGiaoDien()
    }

    @objc private func bamLuuCaiDat() {
        view.endEditing(true)
        let hienTai = KhoDuLieu.dungChung.caiDat
        banNhap.driveClientId = hienTai.driveClientId
        banNhap.driveClientSecret = hienTai.driveClientSecret
        banNhap.driveRefreshToken = hienTai.driveRefreshToken
        banNhap.driveFolderId = hienTai.driveFolderId
        banNhap.geminiApiKey = oGemini.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        KhoDuLieu.dungChung.luuCaiDat(banNhap, thongBao: true)
        veGiaoDien()
        hienToast("Đã lưu toàn bộ cài đặt thành công!")
    }

    private func diChuyenTab(tai chiSo: Int, lenTren: Bool) {
        var ds = banNhap.danhSachLoaiTabTheoThuTu
        let dich = lenTren ? (chiSo - 1) : (chiSo + 1)
        guard chiSo >= 0, chiSo < ds.count, dich >= 0, dich < ds.count else { return }
        ds.swapAt(chiSo, dich)
        banNhap.thuTuTab = ds.map(\.rawValue)
        veGiaoDien()
    }

    // MARK: - Dựng toàn bộ giao diện Cài Đặt

    private func veGiaoDien() {
        let mau = mauHienTai
        overrideUserInterfaceStyle = banNhap.giaoDienToi ? .dark : .light
        view.backgroundColor = mau.nen
        capNhatNutLuuNav()
        capNhatMauThanhNhay()

        nganChinh.arrangedSubviews.forEach {
            nganChinh.removeArrangedSubview($0)
            $0.removeFromSuperview()
        }

        let sec1 = taoMucSupabase(mau: mau)
        mucTaiKhoan = sec1
        nganChinh.addArrangedSubview(sec1)

        let sec2 = taoMucGoogleDrive(mau: mau)
        nganChinh.addArrangedSubview(sec2)

        let sec3 = taoMucGiaoDienVaTab(mau: mau)
        mucGiaoDien = sec3
        nganChinh.addArrangedSubview(sec3)

        let sec4 = taoMucChuKyVaThongBao(mau: mau)
        mucChuKy = sec4
        nganChinh.addArrangedSubview(sec4)

        let sec5 = taoMucGeminiAI(mau: mau)
        mucAI = sec5
        nganChinh.addArrangedSubview(sec5)
    }

    // MARK: - Mục 1: Đồng bộ Supabase

    private func taoMucSupabase(mau: MauCaiDat) -> UIView {
        let nganMuc = taoNhomMuc(icon: "cloud", mauIcon: mau.brand, tieuDe: "ĐỒNG BỘ SUPABASE", mau: mau)
        let the = taoThe(mau: mau)
        let ngan = taoNganBenTrong(the, spacing: 14)

        if DichVuSupabase.dungChung.daDangNhap {
            let email = DichVuSupabase.dungChung.emailNguoiDung ?? "user@supabase.io"
            let avatar = AvatarGradientView()
            avatar.cauHinh(chuVietTat: layChuVietTat(email), mauVienThe: mau.the)

            let lbEmail = UILabel()
            lbEmail.text = email
            lbEmail.font = .systemFont(ofSize: 13.5, weight: .bold)
            lbEmail.textColor = mau.chuChinh
            lbEmail.lineBreakMode = .byTruncatingTail

            let chamXanh = UIView()
            chamXanh.backgroundColor = mau.emerald
            chamXanh.layer.cornerRadius = 3
            chamXanh.translatesAutoresizingMaskIntoConstraints = false
            NSLayoutConstraint.activate([
                chamXanh.widthAnchor.constraint(equalToConstant: 6),
                chamXanh.heightAnchor.constraint(equalToConstant: 6)
            ])

            let lbTrangThai = UILabel()
            lbTrangThai.text = "Đã đồng bộ đám mây"
            lbTrangThai.font = .systemFont(ofSize: 11.5, weight: .medium)
            lbTrangThai.textColor = mau.emerald

            let hangTT = UIStackView(arrangedSubviews: [chamXanh, lbTrangThai])
            hangTT.axis = .horizontal
            hangTT.spacing = 5
            hangTT.alignment = .center

            let cotInfo = UIStackView(arrangedSubviews: [lbEmail, hangTT])
            cotInfo.axis = .vertical
            cotInfo.spacing = 2
            cotInfo.alignment = .leading

            let nutDangXuat = taoNutMem(tieuDe: "Đăng xuất", icon: nil, mauChu: mau.rose, mau: mau, cao: 32) { [weak self] in
                DichVuSupabase.dungChung.dangXuat()
                self?.veGiaoDien()
                self?.hienToast("Đã đăng xuất tài khoản Supabase")
            }
            nutDangXuat.contentEdgeInsets = UIEdgeInsets(top: 0, left: 12, bottom: 0, right: 12)
            nutDangXuat.setContentHuggingPriority(.required, for: .horizontal)
            nutDangXuat.setContentCompressionResistancePriority(.required, for: .horizontal)

            let hangTaiKhoan = UIStackView(arrangedSubviews: [avatar, cotInfo, nutDangXuat])
            hangTaiKhoan.axis = .horizontal
            hangTaiKhoan.spacing = 10
            hangTaiKhoan.alignment = .center

            let nutSaoLuu = taoNutMem(tieuDe: "Sao lưu lên mây", icon: "icloud.and.arrow.up", mauChu: mau.brand, mau: mau, cao: 40) { [weak self] in
                self?.hienToast("Đang sao lưu dữ liệu lên Supabase...")
                DichVuSupabase.dungChung.saoLuuTatCaLenMay { ok, msg in
                    if ok {
                        self?.hienToast("Đã sao lưu toàn bộ dữ liệu lên mây!")
                    } else {
                        self?.hienThongBao("Lỗi sao lưu", msg)
                    }
                }
            }
            let nutKhoiPhuc = taoNutMem(tieuDe: "Khôi phục về máy", icon: "icloud.and.arrow.down", mauChu: mau.emerald, mau: mau, cao: 40) { [weak self] in
                self?.hienToast("Đang khôi phục dữ liệu từ mây...")
                DichVuSupabase.dungChung.khoiPhucTuMay { ok, msg in
                    if ok {
                        self?.hienToast("Đã khôi phục dữ liệu mới nhất về máy!")
                    } else {
                        self?.hienThongBao("Lỗi khôi phục", msg)
                    }
                }
            }
            let hangNut = UIStackView(arrangedSubviews: [nutSaoLuu, nutKhoiPhuc])
            hangNut.distribution = .fillEqually
            hangNut.spacing = 10

            ngan.addArrangedSubview(hangTaiKhoan)
            ngan.addArrangedSubview(hangNut)
        } else {
            let nutDN = taoNutMem(tieuDe: "Đăng nhập / Đăng ký Supabase", icon: "key.fill", mauChu: mau.brand, mau: mau, cao: 42) { [weak self] in
                self?.hienHopThoaiDangNhap()
            }
            ngan.addArrangedSubview(nutDN)
        }

        nganMuc.addArrangedSubview(the)
        return nganMuc
    }

    // MARK: - Mục 2: Google Drive & Bộ nhớ đệm ảnh

    private func taoMucGoogleDrive(mau: MauCaiDat) -> UIView {
        let nganMuc = taoNhomMuc(icon: "externaldrive", mauIcon: mau.amber, tieuDe: "GOOGLE DRIVE & BỘ NHỚ ĐỆM ẢNH", mau: mau)
        let the = taoThe(mau: mau)
        let ngan = taoNganBenTrong(the, spacing: 12)

        let daKetNoiDrive = !banNhap.driveRefreshToken.isEmpty
        let dungLuongChuoi = BoNhoDemAnh.dungChung.dungLuongBoNhoDemChuoi()

        let lbTieuDeCache = UILabel()
        let attr = NSMutableAttributedString(
            string: "Cache ảnh: ",
            attributes: [.font: UIFont.systemFont(ofSize: 12.5, weight: .semibold), .foregroundColor: mau.chuPhu]
        )
        attr.append(NSAttributedString(
            string: dungLuongChuoi,
            attributes: [.font: UIFont.monospacedDigitSystemFont(ofSize: 13, weight: .bold), .foregroundColor: mau.chuChinh]
        ))
        lbTieuDeCache.attributedText = attr

        let badgeDrive = taoBadgeTrangThai(
            text: daKetNoiDrive ? "Drive OAuth: Đã kết nối" : "Drive OAuth: Chưa kết nối",
            icon: daKetNoiDrive ? "checkmark.circle.fill" : "exclamationmark.circle.fill",
            mauChu: daKetNoiDrive ? mau.emerald : mau.amber,
            mau: mau
        )

        let hangTren = UIStackView(arrangedSubviews: [lbTieuDeCache, badgeDrive])
        hangTren.axis = .horizontal
        hangTren.distribution = .equalSpacing
        hangTren.alignment = .center

        let thanhTienTrinh = ThanhTienTrinhCache()
        let mbUocTinh = phanTichSoMB(dungLuongChuoi)
        let tiLe = mbUocTinh <= 0.1 ? 0.0 : min(1.0, max(0.08, mbUocTinh / 300.0))
        thanhTienTrinh.datTiLe(tiLe, mauNen: mau.oSegment)

        let cumThongSo = UIStackView(arrangedSubviews: [hangTren, thanhTienTrinh])
        cumThongSo.axis = .vertical
        cumThongSo.spacing = 8

        let nutDrive = taoNutMem(tieuDe: "Kết nối Drive", icon: "link", mauChu: mau.brand, mau: mau, cao: 40) { [weak self] in
            let vc = ManHinhCauHinhDriveXuongCan()
            self?.present(UINavigationController(rootViewController: vc), animated: true)
        }
        let nutDonCache = taoNutMem(tieuDe: "Dọn Cache", icon: "sparkles", mauChu: mau.rose, mau: mau, cao: 40) { [weak self] in
            BoNhoDemAnh.dungChung.xoaBoNhoDem()
            self?.veGiaoDien()
            self?.hienToast("Đã dọn sạch bộ nhớ đệm ảnh!")
        }
        let hangNut = UIStackView(arrangedSubviews: [nutDrive, nutDonCache])
        hangNut.distribution = .fillEqually
        hangNut.spacing = 10

        ngan.addArrangedSubview(cumThongSo)
        ngan.addArrangedSubview(hangNut)
        nganMuc.addArrangedSubview(the)
        return nganMuc
    }

    // MARK: - Mục 3: Giao diện & Sắp xếp thứ tự các Tab

    private func taoMucGiaoDienVaTab(mau: MauCaiDat) -> UIView {
        let nganMuc = taoNhomMuc(icon: "paintpalette", mauIcon: mau.violet, tieuDe: "GIAO DIỆN & SẮP XẾP THỨ TỰ CÁC TAB", mau: mau)
        let the = taoThe(mau: mau)
        let ngan = taoNganBenTrong(the, spacing: 14)

        // Hàng 1: Dark Mode Toggle
        let hangToi = taoHangCongTacIcon(
            icon: banNhap.giaoDienToi ? "sun.max.fill" : "moon.fill",
            mauIcon: banNhap.giaoDienToi ? mau.amber : mau.chuPhu,
            mauNenIcon: banNhap.giaoDienToi ? mau.amber.withAlphaComponent(0.16) : mau.oSegment,
            ten: "Chế độ Tối (Dark Mode)",
            dangBat: banNhap.giaoDienToi,
            mau: mau
        ) { [weak self] bat in
            self?.banNhap.giaoDienToi = bat
            self?.veGiaoDien()
            self?.hienToast(bat ? "Xem trước Chế độ Tối — bấm Lưu để áp dụng" : "Xem trước Chế độ Sáng — bấm Lưu để áp dụng")
        }
        ngan.addArrangedSubview(hangToi)
        ngan.addArrangedSubview(taoVachNgan(mau: mau))

        // Hàng 2: Kiểu giao diện Menu chính (Segmented Pill tùy chỉnh)
        let lbKieu = UILabel()
        lbKieu.text = "Kiểu giao diện Menu chính"
        lbKieu.font = .systemFont(ofSize: 13, weight: .semibold)
        lbKieu.textColor = mau.chuPhu

        let segKieu = taoThanhChonHaiMuc(
            trai: ("Menu trượt", "sidebar.left"),
            phai: ("Giao diện Kính", "macwindow"),
            chonPhai: banNhap.giaoDienKinh,
            mau: mau
        ) { [weak self] chonKinh in
            guard let self else { return }
            self.banNhap.giaoDienKinh = chonKinh
            UserDefaults.standard.set(chonKinh, forKey: "SAVED_GLASS_UI_V1")
            KhoDuLieu.dungChung.luuCaiDat(self.banNhap)
            self.veGiaoDien()
        }
        let cumKieu = UIStackView(arrangedSubviews: [lbKieu, segKieu])
        cumKieu.axis = .vertical
        cumKieu.spacing = 8
        ngan.addArrangedSubview(cumKieu)

        // Nút chọn ảnh nền mờ khi bật Giao diện Kính
        if banNhap.giaoDienKinh {
            let coAnhNen = FileManager.default.fileExists(atPath: ThuMucDuLieu.dungChung.tepHinhNenKinh.path)
            let nutChonAnh = taoNutMem(
                tieuDe: coAnhNen ? "Đổi ảnh nền mờ" : "Chọn ảnh nền mờ",
                icon: "photo.on.rectangle.angled",
                mauChu: mau.brand,
                mau: mau,
                cao: 38
            ) { [weak self] in
                self?.moChonAnhNenKinh()
            }
            let nutMacDinh = taoNutMem(
                tieuDe: "Nền kính mặc định",
                icon: "sparkles",
                mauChu: mau.chuPhu,
                mau: mau,
                cao: 38
            ) { [weak self] in
                try? FileManager.default.removeItem(at: ThuMucDuLieu.dungChung.tepHinhNenKinh)
                NotificationCenter.default.post(name: .caiDatThayDoi, object: nil)
                self?.veGiaoDien()
                self?.hienToast("Đã khôi phục nền kính mờ mặc định")
            }
            let hangAnhNen = UIStackView(arrangedSubviews: [nutChonAnh, nutMacDinh])
            hangAnhNen.distribution = .fillEqually
            hangAnhNen.spacing = 10
            ngan.addArrangedSubview(hangAnhNen)
        }

        // Hộp mẹo nhỏ gọn
        let hopMeo = UIView()
        hopMeo.backgroundColor = mau.oPhu
        hopMeo.layer.cornerRadius = 12
        hopMeo.layer.borderWidth = 1
        hopMeo.layer.borderColor = mau.vien.cgColor

        let icInfo = UIImageView(image: UIImage(systemName: "info.circle.fill"))
        icInfo.tintColor = mau.brand
        icInfo.contentMode = .scaleAspectFit
        icInfo.translatesAutoresizingMaskIntoConstraints = false

        let lbMeo = UILabel()
        lbMeo.text = "Bấm ▲ / ▼ để đổi thứ tự hiển thị các Tab, rồi bấm Lưu ở góc phải trên để áp dụng."
        lbMeo.font = .systemFont(ofSize: 11.5)
        lbMeo.textColor = mau.chuPhu
        lbMeo.numberOfLines = 0

        let hangMeo = UIStackView(arrangedSubviews: [icInfo, lbMeo])
        hangMeo.axis = .horizontal
        hangMeo.spacing = 8
        hangMeo.alignment = .top
        hangMeo.translatesAutoresizingMaskIntoConstraints = false
        hopMeo.addSubview(hangMeo)
        NSLayoutConstraint.activate([
            icInfo.widthAnchor.constraint(equalToConstant: 15),
            icInfo.heightAnchor.constraint(equalToConstant: 15),
            hangMeo.topAnchor.constraint(equalTo: hopMeo.topAnchor, constant: 9),
            hangMeo.bottomAnchor.constraint(equalTo: hopMeo.bottomAnchor, constant: -9),
            hangMeo.leadingAnchor.constraint(equalTo: hopMeo.leadingAnchor, constant: 10),
            hangMeo.trailingAnchor.constraint(equalTo: hopMeo.trailingAnchor, constant: -10)
        ])
        ngan.addArrangedSubview(hopMeo)

        // Danh sách sắp xếp Tab
        let nganDS = UIStackView()
        nganDS.axis = .vertical
        nganDS.spacing = 0
        let danhSachTab = banNhap.danhSachLoaiTabTheoThuTu
        for (idx, loai) in danhSachTab.enumerated() {
            let hang = taoHangQuanLyTab(
                loai: loai,
                viTri: idx,
                tongSo: danhSachTab.count,
                dangBat: banNhap.trangThaiTab.dangBat(loai),
                mau: mau
            )
            nganDS.addArrangedSubview(hang)
            if idx < danhSachTab.count - 1 {
                nganDS.addArrangedSubview(taoVachNgan(mau: mau))
            }
        }
        ngan.addArrangedSubview(nganDS)
        nganMuc.addArrangedSubview(the)
        return nganMuc
    }

    // MARK: - Mục 4: Chu kỳ ca & Thông báo (2 Thẻ tách biệt gọn gàng)

    private func taoMucChuKyVaThongBao(mau: MauCaiDat) -> UIView {
        let nganMuc = taoNhomMuc(icon: "clock", mauIcon: mau.indigo, tieuDe: "CHU KỲ CA & THÔNG BÁO", mau: mau)

        // Thẻ 4A: Chu kỳ ca làm việc
        let theChuKy = taoThe(mau: mau)
        let nganCK = taoNganBenTrong(theChuKy, spacing: 12)

        let lbChuKyTD = UILabel()
        lbChuKyTD.text = "Chu kỳ hiện tại"
        lbChuKyTD.font = .systemFont(ofSize: 13.5, weight: .bold)
        lbChuKyTD.textColor = mau.chuChinh

        let lbDem = UILabel()
        lbDem.font = .monospacedDigitSystemFont(ofSize: 11, weight: .semibold)
        lbDem.textColor = mau.chuPhu
        lbDem.backgroundColor = mau.oSegment
        lbDem.layer.cornerRadius = 10
        lbDem.clipsToBounds = true
        lbDem.textAlignment = .center
        lbDem.translatesAutoresizingMaskIntoConstraints = false
        lbDem.widthAnchor.constraint(greaterThanOrEqualToConstant: 56).isActive = true
        lbDem.heightAnchor.constraint(equalToConstant: 22).isActive = true
        nhanSoBuoc = lbDem

        let hangTDCK = UIStackView(arrangedSubviews: [lbChuKyTD, lbDem])
        hangTDCK.distribution = .equalSpacing
        hangTDCK.alignment = .center
        nganCK.addArrangedSubview(hangTDCK)

        // Khung hiển thị chuỗi pill chu kỳ (cuộn ngang nếu dài)
        let khungChuoi = UIView()
        khungChuoi.backgroundColor = mau.oPhu
        khungChuoi.layer.cornerRadius = 12
        khungChuoi.layer.borderWidth = 1
        khungChuoi.layer.borderColor = mau.vien.cgColor

        let cuonChuoi = UIScrollView()
        cuonChuoi.showsHorizontalScrollIndicator = false
        cuonChuoi.translatesAutoresizingMaskIntoConstraints = false
        khungChuoi.addSubview(cuonChuoi)

        let nganPill = UIStackView()
        nganPill.axis = .horizontal
        nganPill.spacing = 6
        nganPill.alignment = .center
        nganPill.translatesAutoresizingMaskIntoConstraints = false
        cuonChuoi.addSubview(nganPill)
        nganDongChuKy = nganPill

        NSLayoutConstraint.activate([
            khungChuoi.heightAnchor.constraint(equalToConstant: 48),
            cuonChuoi.topAnchor.constraint(equalTo: khungChuoi.topAnchor),
            cuonChuoi.bottomAnchor.constraint(equalTo: khungChuoi.bottomAnchor),
            cuonChuoi.leadingAnchor.constraint(equalTo: khungChuoi.leadingAnchor),
            cuonChuoi.trailingAnchor.constraint(equalTo: khungChuoi.trailingAnchor),

            nganPill.topAnchor.constraint(equalTo: cuonChuoi.contentLayoutGuide.topAnchor),
            nganPill.bottomAnchor.constraint(equalTo: cuonChuoi.contentLayoutGuide.bottomAnchor),
            nganPill.leadingAnchor.constraint(equalTo: cuonChuoi.contentLayoutGuide.leadingAnchor, constant: 10),
            nganPill.trailingAnchor.constraint(equalTo: cuonChuoi.contentLayoutGuide.trailingAnchor, constant: -10),
            nganPill.heightAnchor.constraint(equalTo: cuonChuoi.frameLayoutGuide.heightAnchor)
        ])
        capNhatPillChuKy(mau: mau)
        nganCK.addArrangedSubview(khungChuoi)

        // 4 nút thêm / xóa bước chu kỳ
        let hangThemCa = UIStackView(arrangedSubviews: [
            taoNutMem(tieuDe: "+ Ngày", icon: nil, mauChu: mau.amber, mau: mau, cao: 34) { [weak self] in
                guard let self else { return }
                self.banNhap.chuKyLamViec.append("ngay")
                self.capNhatPillChuKy(mau: self.mauHienTai)
            },
            taoNutMem(tieuDe: "+ Đêm", icon: nil, mauChu: mau.indigo, mau: mau, cao: 34) { [weak self] in
                guard let self else { return }
                self.banNhap.chuKyLamViec.append("dem")
                self.capNhatPillChuKy(mau: self.mauHienTai)
            },
            taoNutMem(tieuDe: "+ Nghỉ", icon: nil, mauChu: mau.emerald, mau: mau, cao: 34) { [weak self] in
                guard let self else { return }
                self.banNhap.chuKyLamViec.append("nghi")
                self.capNhatPillChuKy(mau: self.mauHienTai)
            },
            taoNutMem(tieuDe: "Xóa cuối", icon: nil, mauChu: mau.rose, mau: mau, cao: 34) { [weak self] in
                guard let self, self.banNhap.chuKyLamViec.count > 1 else { return }
                self.banNhap.chuKyLamViec.removeLast()
                self.capNhatPillChuKy(mau: self.mauHienTai)
            }
        ])
        hangThemCa.distribution = .fillEqually
        hangThemCa.spacing = 6
        nganCK.addArrangedSubview(hangThemCa)
        nganCK.addArrangedSubview(taoVachNgan(mau: mau))

        // Ngày bắt đầu Bước 1
        let lbBD = UILabel()
        lbBD.text = "Ngày bắt đầu Bước 1"
        lbBD.font = .systemFont(ofSize: 13, weight: .semibold)
        lbBD.textColor = mau.chuChinh

        let chonNgayBD = UIDatePicker()
        chonNgayBD.datePickerMode = .date
        chonNgayBD.preferredDatePickerStyle = .compact
        chonNgayBD.locale = Locale(identifier: "vi_VN")
        chonNgayBD.date = banNhap.ngayBatDauChuKy
        chonNgayBD.addAction(UIAction { [weak self, weak chonNgayBD] _ in
            guard let d = chonNgayBD?.date else { return }
            self?.banNhap.ngayBatDauChuKy = d
            self?.banNhap.daChonNgayBatDau = true
        }, for: .valueChanged)

        let hangBD = UIStackView(arrangedSubviews: [lbBD, chonNgayBD])
        hangBD.distribution = .equalSpacing
        hangBD.alignment = .center
        nganCK.addArrangedSubview(hangBD)

        nganMuc.addArrangedSubview(theChuKy)

        // Thẻ 4B: Cấu hình Thông báo (Smart Compact Grid)
        let theTB = taoThe(mau: mau)
        let nganTB = taoNganBenTrong(theTB, spacing: 14)

        // 4B-1: Nhắc ca làm việc (3 cột)
        let oCaNgay = taoOChonGioDoc(icon: "sun.max.fill", mauNhan: mau.amber, tieuDe: "Ca Ngày", gio: banNhap.gioCaNgay, mau: mau) { [weak self] d in
            self?.banNhap.gioCaNgay = d
        }
        let oCaDem = taoOChonGioDoc(icon: "moon.fill", mauNhan: mau.indigo, tieuDe: "Ca Đêm", gio: banNhap.gioCaDem, mau: mau) { [weak self] d in
            self?.banNhap.gioCaDem = d
        }
        let oNgayNghi = taoOChonGioDoc(icon: "cup.and.saucer.fill", mauNhan: mau.emerald, tieuDe: "Ngày Nghỉ", gio: banNhap.gioNgayNghi, mau: mau) { [weak self] d in
            self?.banNhap.gioNgayNghi = d
        }
        let luoiCa = UIStackView(arrangedSubviews: [oCaNgay, oCaDem, oNgayNghi])
        luoiCa.distribution = .fillEqually
        luoiCa.spacing = 8
        cumGioCa = luoiCa
        datTrangThaiNhomGio(luoiCa, bat: banNhap.batThongBao)

        let nhomCa = UIStackView(arrangedSubviews: [
            taoHangCongTacIcon(
                icon: "alarm.fill",
                mauIcon: mau.brand,
                mauNenIcon: mau.brand.withAlphaComponent(0.14),
                ten: "Nhắc ca làm việc",
                dangBat: banNhap.batThongBao,
                mau: mau
            ) { [weak self] bat in
                self?.banNhap.batThongBao = bat
                if let v = self?.cumGioCa { self?.datTrangThaiNhomGio(v, bat: bat) }
            },
            luoiCa
        ])
        nhomCa.axis = .vertical
        nhomCa.spacing = 10
        nganTB.addArrangedSubview(nhomCa)
        nganTB.addArrangedSubview(taoVachNgan(mau: mau))

        // 4B-2: Thông báo Thực đơn (lưới 2x2)
        let hangTD1 = UIStackView(arrangedSubviews: [
            taoOChonGioNgang(tieuDe: "Sáng", gio: banNhap.gioThongBaoThucDonSang, mau: mau) { [weak self] d in
                self?.banNhap.gioThongBaoThucDonSang = d
            },
            taoOChonGioNgang(tieuDe: "Trưa", gio: banNhap.gioThongBaoThucDonTrua, mau: mau) { [weak self] d in
                self?.banNhap.gioThongBaoThucDonTrua = d
            }
        ])
        hangTD1.distribution = .fillEqually
        hangTD1.spacing = 8

        let hangTD2 = UIStackView(arrangedSubviews: [
            taoOChonGioNgang(tieuDe: "Chiều", gio: banNhap.gioThongBaoThucDonChieu, mau: mau) { [weak self] d in
                self?.banNhap.gioThongBaoThucDonChieu = d
            },
            taoOChonGioNgang(tieuDe: "Đêm", gio: banNhap.gioThongBaoThucDonDem, mau: mau) { [weak self] d in
                self?.banNhap.gioThongBaoThucDonDem = d
            }
        ])
        hangTD2.distribution = .fillEqually
        hangTD2.spacing = 8

        let luoiTD = UIStackView(arrangedSubviews: [hangTD1, hangTD2])
        luoiTD.axis = .vertical
        luoiTD.spacing = 8
        cumGioThucDon = luoiTD
        datTrangThaiNhomGio(luoiTD, bat: banNhap.batThongBaoThucDon)

        let nhomTD = UIStackView(arrangedSubviews: [
            taoHangCongTacIcon(
                icon: "fork.knife",
                mauIcon: mau.orange,
                mauNenIcon: mau.orange.withAlphaComponent(0.14),
                ten: "Thông báo Thực đơn",
                dangBat: banNhap.batThongBaoThucDon,
                mau: mau
            ) { [weak self] bat in
                self?.banNhap.batThongBaoThucDon = bat
                if let v = self?.cumGioThucDon { self?.datTrangThaiNhomGio(v, bat: bat) }
            },
            luoiTD
        ])
        nhomTD.axis = .vertical
        nhomTD.spacing = 10
        nganTB.addArrangedSubview(nhomTD)
        nganTB.addArrangedSubview(taoVachNgan(mau: mau))

        // 4B-3: Lệnh sản xuất (2 cột)
        let luoiLSX = UIStackView(arrangedSubviews: [
            taoOChonGioDoc(icon: "sun.max.fill", mauNhan: mau.amber, tieuDe: "Bắt đầu Ca Ngày", gio: banNhap.gioThongBaoLenhSXCaNgay, mau: mau) { [weak self] d in
                self?.banNhap.gioThongBaoLenhSXCaNgay = d
            },
            taoOChonGioDoc(icon: "moon.fill", mauNhan: mau.indigo, tieuDe: "Bắt đầu Ca Đêm", gio: banNhap.gioThongBaoLenhSXCaDem, mau: mau) { [weak self] d in
                self?.banNhap.gioThongBaoLenhSXCaDem = d
            }
        ])
        luoiLSX.distribution = .fillEqually
        luoiLSX.spacing = 8
        cumGioLenhSX = luoiLSX
        datTrangThaiNhomGio(luoiLSX, bat: banNhap.batThongBaoLenhSX)

        let nhomLSX = UIStackView(arrangedSubviews: [
            taoHangCongTacIcon(
                icon: "building.2.fill",
                mauIcon: mau.blue,
                mauNenIcon: mau.blue.withAlphaComponent(0.14),
                ten: "Lệnh sản xuất",
                dangBat: banNhap.batThongBaoLenhSX,
                mau: mau
            ) { [weak self] bat in
                self?.banNhap.batThongBaoLenhSX = bat
                if let v = self?.cumGioLenhSX { self?.datTrangThaiNhomGio(v, bat: bat) }
            },
            luoiLSX
        ])
        nhomLSX.axis = .vertical
        nhomLSX.spacing = 10
        nganTB.addArrangedSubview(nhomLSX)
        nganTB.addArrangedSubview(taoVachNgan(mau: mau))

        // 4B-4: Ngày giỗ & Sự kiện
        let oSuKien = taoOChonGioNgang(tieuDe: "Đầu tháng & trước 2 ngày", gio: banNhap.gioThongBaoSuKienNam, mau: mau) { [weak self] d in
            self?.banNhap.gioThongBaoSuKienNam = d
        }
        cumGioSuKienNam = oSuKien
        datTrangThaiNhomGio(oSuKien, bat: banNhap.batThongBaoSuKienNam)

        let nhomSK = UIStackView(arrangedSubviews: [
            taoHangCongTacIcon(
                icon: "flame.fill",
                mauIcon: mau.rose,
                mauNenIcon: mau.rose.withAlphaComponent(0.14),
                ten: "Ngày giỗ & Sự kiện",
                dangBat: banNhap.batThongBaoSuKienNam,
                mau: mau
            ) { [weak self] bat in
                self?.banNhap.batThongBaoSuKienNam = bat
                if let v = self?.cumGioSuKienNam { self?.datTrangThaiNhomGio(v, bat: bat) }
            },
            oSuKien
        ])
        nhomSK.axis = .vertical
        nhomSK.spacing = 10
        nganTB.addArrangedSubview(nhomSK)

        nganMuc.addArrangedSubview(theTB)
        return nganMuc
    }

    // MARK: - Mục 5: Gemini API Key & Model AI Quét Lệnh SX

    private func taoMucGeminiAI(mau: MauCaiDat) -> UIView {
        let nganMuc = taoNhomMuc(icon: "sparkles", mauIcon: mau.brand, tieuDe: "GEMINI API KEY & MODEL AI QUÉT LỆNH SX", mau: mau)
        let the = taoThe(mau: mau)
        let ngan = taoNganBenTrong(the, spacing: 12)

        let lbHD = UILabel()
        lbHD.text = "Chọn Model ưu tiên để quét Lệnh Sản Xuất chính xác 100% (tự động dự phòng 3.5 Flash Lite ↔ 3.1 Flash Lite khi hết quota)."
        lbHD.font = .systemFont(ofSize: 12)
        lbHD.textColor = mau.chuPhu
        lbHD.numberOfLines = 0
        ngan.addArrangedSubview(lbHD)

        let segModel = taoThanhChonHaiMuc(
            trai: ("3.5 Flash Lite", "bolt.fill"),
            phai: ("3.1 Flash Lite", "flame.fill"),
            chonPhai: banNhap.geminiModel.contains("3.1"),
            mau: mau
        ) { [weak self] chon31 in
            guard let self else { return }
            let modelMoi = chon31 ? "gemini-3.1-flash-lite" : "gemini-3.5-flash-lite"
            self.banNhap.geminiModel = modelMoi
            var cd = KhoDuLieu.dungChung.caiDat
            cd.geminiModel = modelMoi
            if let txtKey = self.oGemini.text?.trimmingCharacters(in: .whitespacesAndNewlines), !txtKey.isEmpty {
                cd.geminiApiKey = txtKey
                self.banNhap.geminiApiKey = txtKey
            }
            KhoDuLieu.dungChung.luuCaiDat(cd, thongBao: true)
            self.veGiaoDien()
            self.hienToast("Đã chuyển sang \(cd.tenHienThiModelGemini)")
        }
        ngan.addArrangedSubview(segModel)

        // Ô nhập API Key bo tròn hiện đại
        oGemini.borderStyle = .none
        oGemini.backgroundColor = mau.oPhu
        oGemini.layer.cornerRadius = 12
        oGemini.layer.borderWidth = 1
        oGemini.layer.borderColor = mau.vien.cgColor
        oGemini.font = .monospacedSystemFont(ofSize: 13, weight: .medium)
        oGemini.textColor = mau.chuChinh
        oGemini.attributedPlaceholder = NSAttributedString(
            string: "AIzaSy...",
            attributes: [.foregroundColor: mau.chuPhu.withAlphaComponent(0.7)]
        )
        oGemini.text = banNhap.geminiApiKey
        oGemini.isSecureTextEntry = !dangHienKey
        oGemini.autocorrectionType = .no
        oGemini.autocapitalizationType = .none
        oGemini.leftView = UIView(frame: CGRect(x: 0, y: 0, width: 12, height: 44))
        oGemini.leftViewMode = .always
        oGemini.heightAnchor.constraint(equalToConstant: 44).isActive = true

        oGemini.removeTarget(nil, action: nil, for: .editingChanged)
        oGemini.addTarget(self, action: #selector(khiDoiGeminiKey), for: .editingChanged)

        let nutMat = UIButton(type: .system)
        nutMat.setImage(UIImage(systemName: dangHienKey ? "eye.slash" : "eye"), for: .normal)
        nutMat.tintColor = mau.chuPhu
        nutMat.frame = CGRect(x: 0, y: 0, width: 40, height: 44)
        nutMat.addAction(UIAction { [weak self, weak nutMat] _ in
            guard let self else { return }
            self.dangHienKey.toggle()
            self.oGemini.isSecureTextEntry = !self.dangHienKey
            nutMat?.setImage(UIImage(systemName: self.dangHienKey ? "eye.slash" : "eye"), for: .normal)
        }, for: .touchUpInside)
        oGemini.rightView = nutMat
        oGemini.rightViewMode = .always

        let thanhPhu = UIToolbar()
        thanhPhu.sizeToFit()
        thanhPhu.items = [
            UIBarButtonItem(barButtonSystemItem: .flexibleSpace, target: nil, action: nil),
            UIBarButtonItem(title: "Xong", style: .done, target: self, action: #selector(anBanPhim))
        ]
        oGemini.inputAccessoryView = thanhPhu
        ngan.addArrangedSubview(oGemini)

        let nutDan = taoNutMem(
            tieuDe: "Dán Key từ bộ nhớ tạm & Lưu ngay",
            icon: "doc.on.clipboard",
            mauChu: mau.brand,
            mau: mau,
            cao: 42
        ) { [weak self] in
            guard let self else { return }
            if let chuoiDan = UIPasteboard.general.string?.trimmingCharacters(in: .whitespacesAndNewlines), !chuoiDan.isEmpty {
                self.oGemini.text = chuoiDan
                self.banNhap.geminiApiKey = chuoiDan
                var cd = KhoDuLieu.dungChung.caiDat
                cd.geminiApiKey = chuoiDan
                cd.geminiModel = self.banNhap.geminiModel
                KhoDuLieu.dungChung.luuCaiDat(cd, thongBao: true)
                self.hienToast("Đã dán & lưu Gemini API Key thành công!")
            } else {
                self.hienThongBao("Chưa copy Key", "Hãy copy Gemini API Key vào bộ nhớ tạm trước khi bấm dán.")
            }
        }
        ngan.addArrangedSubview(nutDan)

        nganMuc.addArrangedSubview(the)
        return nganMuc
    }

    @objc private func khiDoiGeminiKey() {
        let k = oGemini.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        banNhap.geminiApiKey = k
        var cd = KhoDuLieu.dungChung.caiDat
        cd.geminiApiKey = k
        cd.geminiModel = banNhap.geminiModel
        KhoDuLieu.dungChung.luuCaiDat(cd, thongBao: false)
    }

    // MARK: - Cập nhật chuỗi Pill Chu kỳ ca

    private func capNhatPillChuKy(mau: MauCaiDat) {
        nhanSoBuoc?.text = "\(banNhap.chuKyLamViec.count) bước"
        guard let ngan = nganDongChuKy else { return }
        ngan.arrangedSubviews.forEach {
            ngan.removeArrangedSubview($0)
            $0.removeFromSuperview()
        }

        for (idx, loai) in banNhap.chuKyLamViec.enumerated() {
            let ten: String
            let icon: String
            let mauChu: UIColor
            switch loai {
            case "ngay":
                ten = "Ngày"; icon = "sun.max.fill"; mauChu = mau.amber
            case "dem":
                ten = "Đêm"; icon = "moon.fill"; mauChu = mau.indigo
            default:
                ten = "Nghỉ"; icon = "cup.and.saucer.fill"; mauChu = mau.emerald
            }

            let pill = UIView()
            pill.backgroundColor = mauChu.withAlphaComponent(mau.toi ? 0.18 : 0.10)
            pill.layer.cornerRadius = 9
            pill.layer.borderWidth = 1
            pill.layer.borderColor = mauChu.withAlphaComponent(mau.toi ? 0.35 : 0.28).cgColor

            let ic = UIImageView(image: UIImage(systemName: icon))
            ic.tintColor = mauChu
            ic.contentMode = .scaleAspectFit
            ic.translatesAutoresizingMaskIntoConstraints = false
            NSLayoutConstraint.activate([
                ic.widthAnchor.constraint(equalToConstant: 12),
                ic.heightAnchor.constraint(equalToConstant: 12)
            ])

            let lb = UILabel()
            lb.text = "\(idx + 1). \(ten)"
            lb.font = .monospacedDigitSystemFont(ofSize: 12, weight: .semibold)
            lb.textColor = mauChu

            let st = UIStackView(arrangedSubviews: [ic, lb])
            st.axis = .horizontal
            st.spacing = 4
            st.alignment = .center
            st.translatesAutoresizingMaskIntoConstraints = false
            pill.addSubview(st)
            NSLayoutConstraint.activate([
                st.topAnchor.constraint(equalTo: pill.topAnchor, constant: 6),
                st.bottomAnchor.constraint(equalTo: pill.bottomAnchor, constant: -6),
                st.leadingAnchor.constraint(equalTo: pill.leadingAnchor, constant: 9),
                st.trailingAnchor.constraint(equalTo: pill.trailingAnchor, constant: -9)
            ])
            ngan.addArrangedSubview(pill)

            if idx < banNhap.chuKyLamViec.count - 1 {
                let muiTen = UIImageView(image: UIImage(systemName: "arrow.right"))
                muiTen.tintColor = mau.chuPhu.withAlphaComponent(0.7)
                muiTen.contentMode = .scaleAspectFit
                muiTen.translatesAutoresizingMaskIntoConstraints = false
                NSLayoutConstraint.activate([
                    muiTen.widthAnchor.constraint(equalToConstant: 12),
                    muiTen.heightAnchor.constraint(equalToConstant: 12)
                ])
                ngan.addArrangedSubview(muiTen)
            }
        }
    }

    // MARK: - Thành phần UI tái sử dụng

    private func taoNhomMuc(icon: String, mauIcon: UIColor, tieuDe: String, mau: MauCaiDat) -> UIStackView {
        let ic = UIImageView(image: UIImage(systemName: icon))
        ic.tintColor = mauIcon
        ic.contentMode = .scaleAspectFit
        ic.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            ic.widthAnchor.constraint(equalToConstant: 14),
            ic.heightAnchor.constraint(equalToConstant: 14)
        ])

        let lb = UILabel()
        lb.text = tieuDe
        lb.font = .systemFont(ofSize: 11, weight: .bold)
        lb.textColor = mau.chuPhu

        let hangTD = UIStackView(arrangedSubviews: [ic, lb])
        hangTD.axis = .horizontal
        hangTD.spacing = 6
        hangTD.alignment = .center
        hangTD.isLayoutMarginsRelativeArrangement = true
        hangTD.layoutMargins = UIEdgeInsets(top: 0, left: 4, bottom: 0, right: 4)

        let st = UIStackView(arrangedSubviews: [hangTD])
        st.axis = .vertical
        st.spacing = 9
        return st
    }

    private func taoThe(mau: MauCaiDat) -> UIView {
        let v = UIView()
        v.backgroundColor = mau.the
        v.layer.cornerRadius = 16
        v.layer.borderWidth = 1
        v.layer.borderColor = mau.vien.cgColor
        v.layer.shadowColor = UIColor.black.cgColor
        v.layer.shadowOpacity = mau.toi ? 0.20 : 0.04
        v.layer.shadowRadius = 10
        v.layer.shadowOffset = CGSize(width: 0, height: 3)
        return v
    }

    private func taoNganBenTrong(_ the: UIView, spacing: CGFloat) -> UIStackView {
        let st = UIStackView()
        st.axis = .vertical
        st.spacing = spacing
        st.translatesAutoresizingMaskIntoConstraints = false
        the.addSubview(st)
        NSLayoutConstraint.activate([
            st.topAnchor.constraint(equalTo: the.topAnchor, constant: 14),
            st.bottomAnchor.constraint(equalTo: the.bottomAnchor, constant: -14),
            st.leadingAnchor.constraint(equalTo: the.leadingAnchor, constant: 14),
            st.trailingAnchor.constraint(equalTo: the.trailingAnchor, constant: -14)
        ])
        return st
    }

    private func taoVachNgan(mau: MauCaiDat) -> UIView {
        let v = UIView()
        v.backgroundColor = mau.vachNgan
        v.heightAnchor.constraint(equalToConstant: 0.8).isActive = true
        return v
    }

    private func taoNutMem(tieuDe: String, icon: String?, mauChu: UIColor, mau: MauCaiDat, cao: CGFloat, hanhDong: @escaping () -> Void) -> UIButton {
        let b = UIButton(type: .system)
        var cfg = UIButton.Configuration.plain()
        cfg.title = tieuDe
        cfg.baseForegroundColor = mauChu
        if let icon {
            cfg.image = UIImage(systemName: icon, withConfiguration: UIImage.SymbolConfiguration(pointSize: 13, weight: .semibold))
            cfg.imagePadding = 6
        }
        cfg.titleTextAttributesTransformer = UIConfigurationTextAttributesTransformer { incoming in
            var out = incoming
            out.font = UIFont.systemFont(ofSize: 12.5, weight: .semibold)
            return out
        }
        cfg.contentInsets = NSDirectionalEdgeInsets(top: 0, leading: 8, bottom: 0, trailing: 8)
        b.configuration = cfg
        b.backgroundColor = mauChu.withAlphaComponent(mau.toi ? 0.16 : 0.10)
        b.layer.cornerRadius = 12
        b.layer.borderWidth = 1
        b.layer.borderColor = mauChu.withAlphaComponent(mau.toi ? 0.30 : 0.22).cgColor
        b.heightAnchor.constraint(equalToConstant: cao).isActive = true
        b.addAction(UIAction { _ in hanhDong() }, for: .touchUpInside)
        return b
    }

    private func taoBadgeTrangThai(text: String, icon: String, mauChu: UIColor, mau: MauCaiDat) -> UIView {
        let v = UIView()
        v.backgroundColor = mauChu.withAlphaComponent(mau.toi ? 0.16 : 0.10)
        v.layer.cornerRadius = 11
        v.layer.borderWidth = 1
        v.layer.borderColor = mauChu.withAlphaComponent(mau.toi ? 0.32 : 0.25).cgColor

        let ic = UIImageView(image: UIImage(systemName: icon))
        ic.tintColor = mauChu
        ic.contentMode = .scaleAspectFit
        ic.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            ic.widthAnchor.constraint(equalToConstant: 12),
            ic.heightAnchor.constraint(equalToConstant: 12)
        ])

        let lb = UILabel()
        lb.text = text
        lb.font = .systemFont(ofSize: 11, weight: .semibold)
        lb.textColor = mauChu

        let st = UIStackView(arrangedSubviews: [ic, lb])
        st.axis = .horizontal
        st.spacing = 4
        st.alignment = .center
        st.translatesAutoresizingMaskIntoConstraints = false
        v.addSubview(st)
        NSLayoutConstraint.activate([
            st.topAnchor.constraint(equalTo: v.topAnchor, constant: 4),
            st.bottomAnchor.constraint(equalTo: v.bottomAnchor, constant: -4),
            st.leadingAnchor.constraint(equalTo: v.leadingAnchor, constant: 8),
            st.trailingAnchor.constraint(equalTo: v.trailingAnchor, constant: -8)
        ])
        return v
    }

    private func taoThanhChonHaiMuc(
        trai: (String, String),
        phai: (String, String),
        chonPhai: Bool,
        mau: MauCaiDat,
        khiChon: @escaping (Bool) -> Void
    ) -> UIView {
        let hop = UIView()
        hop.backgroundColor = mau.oSegment
        hop.layer.cornerRadius = 12

        func lamNut(ten: String, icon: String, active: Bool, laPhai: Bool) -> UIButton {
            let b = UIButton(type: .system)
            var cfg = UIButton.Configuration.plain()
            cfg.title = ten
            cfg.image = UIImage(systemName: icon, withConfiguration: UIImage.SymbolConfiguration(pointSize: 12, weight: .semibold))
            cfg.imagePadding = 6
            cfg.baseForegroundColor = active ? mau.chuTrenBrand : mau.chuPhu
            cfg.titleTextAttributesTransformer = UIConfigurationTextAttributesTransformer { incoming in
                var out = incoming
                out.font = UIFont.systemFont(ofSize: 12.5, weight: .semibold)
                return out
            }
            b.configuration = cfg
            b.backgroundColor = active ? mau.brand : .clear
            b.layer.cornerRadius = 9
            b.addAction(UIAction { _ in khiChon(laPhai) }, for: .touchUpInside)
            return b
        }

        let b1 = lamNut(ten: trai.0, icon: trai.1, active: !chonPhai, laPhai: false)
        let b2 = lamNut(ten: phai.0, icon: phai.1, active: chonPhai, laPhai: true)

        let st = UIStackView(arrangedSubviews: [b1, b2])
        st.distribution = .fillEqually
        st.spacing = 4
        st.translatesAutoresizingMaskIntoConstraints = false
        hop.addSubview(st)
        NSLayoutConstraint.activate([
            hop.heightAnchor.constraint(equalToConstant: 42),
            st.topAnchor.constraint(equalTo: hop.topAnchor, constant: 4),
            st.bottomAnchor.constraint(equalTo: hop.bottomAnchor, constant: -4),
            st.leadingAnchor.constraint(equalTo: hop.leadingAnchor, constant: 4),
            st.trailingAnchor.constraint(equalTo: hop.trailingAnchor, constant: -4)
        ])
        return hop
    }

    private func taoHangCongTacIcon(
        icon: String,
        mauIcon: UIColor,
        mauNenIcon: UIColor,
        ten: String,
        dangBat: Bool,
        mau: MauCaiDat,
        khiDoi: @escaping (Bool) -> Void
    ) -> UIStackView {
        let khungIc = UIView()
        khungIc.backgroundColor = mauNenIcon
        khungIc.layer.cornerRadius = 9
        khungIc.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            khungIc.widthAnchor.constraint(equalToConstant: 30),
            khungIc.heightAnchor.constraint(equalToConstant: 30)
        ])

        let ic = UIImageView(image: UIImage(systemName: icon))
        ic.tintColor = mauIcon
        ic.contentMode = .scaleAspectFit
        ic.translatesAutoresizingMaskIntoConstraints = false
        khungIc.addSubview(ic)
        NSLayoutConstraint.activate([
            ic.centerXAnchor.constraint(equalTo: khungIc.centerXAnchor),
            ic.centerYAnchor.constraint(equalTo: khungIc.centerYAnchor),
            ic.widthAnchor.constraint(equalToConstant: 15),
            ic.heightAnchor.constraint(equalToConstant: 15)
        ])

        let lb = UILabel()
        lb.text = ten
        lb.font = .systemFont(ofSize: 13.5, weight: .bold)
        lb.textColor = mau.chuChinh

        let trai = UIStackView(arrangedSubviews: [khungIc, lb])
        trai.axis = .horizontal
        trai.spacing = 10
        trai.alignment = .center

        let sw = UISwitch()
        sw.isOn = dangBat
        sw.onTintColor = mau.brand
        sw.transform = CGAffineTransform(scaleX: 0.85, y: 0.85)
        sw.addAction(UIAction { [weak sw] _ in
            khiDoi(sw?.isOn ?? false)
        }, for: .valueChanged)

        let h = UIStackView(arrangedSubviews: [trai, sw])
        h.distribution = .equalSpacing
        h.alignment = .center
        return h
    }

    private func taoHangQuanLyTab(loai: LoaiTabUngDung, viTri: Int, tongSo: Int, dangBat: Bool, mau: MauCaiDat) -> UIView {
        let wrap = UIView()

        let badgeSo = UILabel()
        badgeSo.text = "\(viTri + 1)"
        badgeSo.font = .monospacedDigitSystemFont(ofSize: 11, weight: .bold)
        badgeSo.textColor = mau.chuPhu
        badgeSo.backgroundColor = mau.oSegment
        badgeSo.textAlignment = .center
        badgeSo.layer.cornerRadius = 6
        badgeSo.clipsToBounds = true
        badgeSo.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            badgeSo.widthAnchor.constraint(equalToConstant: 22),
            badgeSo.heightAnchor.constraint(equalToConstant: 22)
        ])

        let ic = UIImageView(image: UIImage(systemName: loai.bieuTuong))
        ic.tintColor = mau.brand
        ic.contentMode = .scaleAspectFit
        ic.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            ic.widthAnchor.constraint(equalToConstant: 16),
            ic.heightAnchor.constraint(equalToConstant: 16)
        ])

        let lb = UILabel()
        lb.text = loai.tenCaiDat
        lb.font = .systemFont(ofSize: 13, weight: .semibold)
        lb.textColor = mau.chuChinh
        lb.lineBreakMode = .byTruncatingTail

        let trai = UIStackView(arrangedSubviews: [badgeSo, ic, lb])
        trai.axis = .horizontal
        trai.spacing = 8
        trai.alignment = .center

        let nutLen = UIButton(type: .system)
        nutLen.setImage(UIImage(systemName: "chevron.up", withConfiguration: UIImage.SymbolConfiguration(pointSize: 11, weight: .bold)), for: .normal)
        nutLen.tintColor = mau.chuPhu
        nutLen.backgroundColor = mau.oPhu
        nutLen.layer.cornerRadius = 8
        nutLen.layer.borderWidth = 1
        nutLen.layer.borderColor = mau.vien.cgColor
        nutLen.isEnabled = (viTri > 0)
        nutLen.alpha = (viTri > 0) ? 1.0 : 0.30
        nutLen.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            nutLen.widthAnchor.constraint(equalToConstant: 28),
            nutLen.heightAnchor.constraint(equalToConstant: 28)
        ])
        nutLen.addAction(UIAction { [weak self] _ in
            self?.diChuyenTab(tai: viTri, lenTren: true)
        }, for: .touchUpInside)

        let nutXuong = UIButton(type: .system)
        nutXuong.setImage(UIImage(systemName: "chevron.down", withConfiguration: UIImage.SymbolConfiguration(pointSize: 11, weight: .bold)), for: .normal)
        nutXuong.tintColor = mau.chuPhu
        nutXuong.backgroundColor = mau.oPhu
        nutXuong.layer.cornerRadius = 8
        nutXuong.layer.borderWidth = 1
        nutXuong.layer.borderColor = mau.vien.cgColor
        nutXuong.isEnabled = (viTri < tongSo - 1)
        nutXuong.alpha = (viTri < tongSo - 1) ? 1.0 : 0.30
        nutXuong.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            nutXuong.widthAnchor.constraint(equalToConstant: 28),
            nutXuong.heightAnchor.constraint(equalToConstant: 28)
        ])
        nutXuong.addAction(UIAction { [weak self] _ in
            self?.diChuyenTab(tai: viTri, lenTren: false)
        }, for: .touchUpInside)

        let sw = UISwitch()
        sw.isOn = dangBat
        sw.onTintColor = mau.brand
        sw.transform = CGAffineTransform(scaleX: 0.78, y: 0.78)
        sw.isEnabled = (loai != .caiDat)
        sw.addAction(UIAction { [weak self, weak sw, weak wrap] _ in
            let bat = sw?.isOn ?? true
            self?.banNhap.trangThaiTab.datTrangThai(loai, bat: bat)
            wrap?.alpha = bat ? 1.0 : 0.55
        }, for: .valueChanged)

        let phai = UIStackView(arrangedSubviews: [nutLen, nutXuong, sw])
        phai.axis = .horizontal
        phai.spacing = 6
        phai.alignment = .center
        phai.setContentCompressionResistancePriority(.required, for: .horizontal)

        let hang = UIStackView(arrangedSubviews: [trai, phai])
        hang.axis = .horizontal
        hang.spacing = 8
        hang.alignment = .center
        hang.translatesAutoresizingMaskIntoConstraints = false
        wrap.addSubview(hang)
        wrap.alpha = dangBat ? 1.0 : 0.55
        NSLayoutConstraint.activate([
            hang.topAnchor.constraint(equalTo: wrap.topAnchor, constant: 9),
            hang.bottomAnchor.constraint(equalTo: wrap.bottomAnchor, constant: -9),
            hang.leadingAnchor.constraint(equalTo: wrap.leadingAnchor),
            hang.trailingAnchor.constraint(equalTo: wrap.trailingAnchor)
        ])
        return wrap
    }

    private func taoOChonGioDoc(icon: String, mauNhan: UIColor, tieuDe: String, gio: Date, mau: MauCaiDat, khiDoi: @escaping (Date) -> Void) -> UIView {
        let hop = UIView()
        hop.backgroundColor = mau.oPhu
        hop.layer.cornerRadius = 12
        hop.layer.borderWidth = 1
        hop.layer.borderColor = mau.vien.cgColor

        let ic = UIImageView(image: UIImage(systemName: icon))
        ic.tintColor = mauNhan
        ic.contentMode = .scaleAspectFit
        ic.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            ic.widthAnchor.constraint(equalToConstant: 12),
            ic.heightAnchor.constraint(equalToConstant: 12)
        ])

        let lb = UILabel()
        lb.text = tieuDe
        lb.font = .systemFont(ofSize: 11, weight: .semibold)
        lb.textColor = mauNhan
        lb.adjustsFontSizeToFitWidth = true
        lb.minimumScaleFactor = 0.8

        let hangTD = UIStackView(arrangedSubviews: [ic, lb])
        hangTD.axis = .horizontal
        hangTD.spacing = 4
        hangTD.alignment = .center

        let dp = UIDatePicker()
        dp.datePickerMode = .time
        dp.preferredDatePickerStyle = .compact
        dp.date = gio
        dp.transform = CGAffineTransform(scaleX: 0.90, y: 0.90)
        dp.addAction(UIAction { [weak dp] _ in
            if let d = dp?.date { khiDoi(d) }
        }, for: .valueChanged)

        let st = UIStackView(arrangedSubviews: [hangTD, dp])
        st.axis = .vertical
        st.spacing = 4
        st.alignment = .center
        st.translatesAutoresizingMaskIntoConstraints = false
        hop.addSubview(st)
        NSLayoutConstraint.activate([
            st.topAnchor.constraint(equalTo: hop.topAnchor, constant: 8),
            st.bottomAnchor.constraint(equalTo: hop.bottomAnchor, constant: -6),
            st.leadingAnchor.constraint(equalTo: hop.leadingAnchor, constant: 4),
            st.trailingAnchor.constraint(equalTo: hop.trailingAnchor, constant: -4)
        ])
        return hop
    }

    private func taoOChonGioNgang(tieuDe: String, gio: Date, mau: MauCaiDat, khiDoi: @escaping (Date) -> Void) -> UIView {
        let hop = UIView()
        hop.backgroundColor = mau.oPhu
        hop.layer.cornerRadius = 12
        hop.layer.borderWidth = 1
        hop.layer.borderColor = mau.vien.cgColor

        let lb = UILabel()
        lb.text = tieuDe
        lb.font = .systemFont(ofSize: 12, weight: .semibold)
        lb.textColor = mau.chuPhu

        let dp = UIDatePicker()
        dp.datePickerMode = .time
        dp.preferredDatePickerStyle = .compact
        dp.date = gio
        dp.transform = CGAffineTransform(scaleX: 0.90, y: 0.90)
        dp.addAction(UIAction { [weak dp] _ in
            if let d = dp?.date { khiDoi(d) }
        }, for: .valueChanged)

        let st = UIStackView(arrangedSubviews: [lb, dp])
        st.axis = .horizontal
        st.distribution = .equalSpacing
        st.alignment = .center
        st.translatesAutoresizingMaskIntoConstraints = false
        hop.addSubview(st)
        NSLayoutConstraint.activate([
            st.topAnchor.constraint(equalTo: hop.topAnchor, constant: 6),
            st.bottomAnchor.constraint(equalTo: hop.bottomAnchor, constant: -6),
            st.leadingAnchor.constraint(equalTo: hop.leadingAnchor, constant: 10),
            st.trailingAnchor.constraint(equalTo: hop.trailingAnchor, constant: -6)
        ])
        return hop
    }

    private func datTrangThaiNhomGio(_ v: UIView, bat: Bool) {
        UIView.animate(withDuration: 0.2) {
            v.alpha = bat ? 1.0 : 0.38
        }
        v.isUserInteractionEnabled = bat
    }

    // MARK: - Tiện ích phụ & Hộp thoại

    private func layChuVietTat(_ email: String) -> String {
        let ten = email.split(separator: "@").first.map(String.init) ?? "TD"
        let chu = ten.filter { $0.isLetter }.uppercased()
        if chu.count >= 2 {
            return String(chu.prefix(2))
        }
        return chu.isEmpty ? "SB" : chu
    }

    private func phanTichSoMB(_ chuoi: String) -> CGFloat {
        let loc = chuoi.replacingOccurrences(of: ",", with: ".")
        let so = loc.components(separatedBy: CharacterSet(charactersIn: "0123456789.").inverted).joined()
        guard let val = Double(so) else { return 0 }
        if chuoi.uppercased().contains("GB") { return CGFloat(val * 1024) }
        if chuoi.uppercased().contains("KB") { return CGFloat(val / 1024) }
        return CGFloat(val)
    }

    private func hienToast(_ thongDiep: String) {
        let mau = mauHienTai
        toastWrap.backgroundColor = mau.toi
            ? UIColor.white.withAlphaComponent(0.95)
            : UIColor(red: 0.059, green: 0.090, blue: 0.165, alpha: 0.95)
        toastLabel.textColor = mau.toi ? UIColor(red: 0.059, green: 0.090, blue: 0.165, alpha: 1) : .white
        toastIcon.tintColor = mau.emerald
        toastLabel.text = thongDiep

        toastTimer?.invalidate()
        UIView.animate(withDuration: 0.26, delay: 0, options: [.curveEaseOut]) {
            self.toastWrap.alpha = 1
            self.toastWrap.transform = .identity
        }
        toastTimer = Timer.scheduledTimer(withTimeInterval: 2.5, repeats: false) { [weak self] _ in
            UIView.animate(withDuration: 0.25) {
                self?.toastWrap.alpha = 0
                self?.toastWrap.transform = CGAffineTransform(translationX: 0, y: 14)
            }
        }
    }

    private func hienHopThoaiDangNhap() {
        let alert = UIAlertController(title: "Tài khoản Supabase", message: "Nhập Email và Mật khẩu", preferredStyle: .alert)
        alert.addTextField { tf in
            tf.placeholder = "email@example.com"
            tf.keyboardType = .emailAddress
            tf.autocapitalizationType = .none
        }
        alert.addTextField { tf in
            tf.placeholder = "Mật khẩu"
            tf.isSecureTextEntry = true
        }
        alert.addAction(UIAlertAction(title: "Hủy", style: .cancel))
        alert.addAction(UIAlertAction(title: "Đăng nhập", style: .default) { [weak self] _ in
            let email = alert.textFields?.first?.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
            let pass = alert.textFields?.last?.text ?? ""
            guard !email.isEmpty, !pass.isEmpty else { return }
            DichVuSupabase.dungChung.dangNhap(email: email, matKhau: pass) { kq in
                switch kq {
                case .success:
                    self?.banNhap = KhoDuLieu.dungChung.caiDat
                    self?.veGiaoDien()
                    self?.hienToast("Đã đăng nhập và khôi phục dữ liệu!")
                case .failure(let err):
                    self?.hienThongBao("Lỗi đăng nhập", err.localizedDescription)
                }
            }
        })
        alert.addAction(UIAlertAction(title: "Đăng ký mới", style: .default) { [weak self] _ in
            let email = alert.textFields?.first?.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
            let pass = alert.textFields?.last?.text ?? ""
            guard !email.isEmpty, !pass.isEmpty else { return }
            DichVuSupabase.dungChung.dangKy(email: email, matKhau: pass) { kq in
                switch kq {
                case .success(let msg):
                    self?.veGiaoDien()
                    self?.hienThongBao("Thành công", msg)
                case .failure(let err):
                    self?.hienThongBao("Lỗi đăng ký", err.localizedDescription)
                }
            }
        })
        present(alert, animated: true)
    }

    private func moChonAnhNenKinh() {
        var config = PHPickerConfiguration(photoLibrary: .shared())
        config.selectionLimit = 1
        config.filter = .images
        let picker = PHPickerViewController(configuration: config)
        picker.delegate = self
        present(picker, animated: true)
    }

    func picker(_ picker: PHPickerViewController, didFinishPicking results: [PHPickerResult]) {
        picker.dismiss(animated: true)
        guard let provider = results.first?.itemProvider else { return }

        let luuAnhNen: (UIImage) -> Void = { [weak self] img in
            let maxCanh: CGFloat = 1800
            let anhDaNen: UIImage
            if max(img.size.width, img.size.height) > maxCanh {
                let tiLe = maxCanh / max(img.size.width, img.size.height)
                let kichThuocMoi = CGSize(width: img.size.width * tiLe, height: img.size.height * tiLe)
                let renderer = UIGraphicsImageRenderer(size: kichThuocMoi)
                anhDaNen = renderer.image { _ in
                    img.draw(in: CGRect(origin: .zero, size: kichThuocMoi))
                }
            } else {
                anhDaNen = img
            }
            guard let data = anhDaNen.jpegData(compressionQuality: 0.85) else { return }
            let urlDich = ThuMucDuLieu.dungChung.tepHinhNenKinh
            try? FileManager.default.createDirectory(
                at: urlDich.deletingLastPathComponent(),
                withIntermediateDirectories: true
            )
            try? data.write(to: urlDich, options: .atomic)
            DispatchQueue.main.async {
                NotificationCenter.default.post(name: .caiDatThayDoi, object: nil)
                self?.veGiaoDien()
                self?.hienToast("Đã cập nhật ảnh nền cho Giao diện Kính!")
            }
        }

        if provider.hasItemConformingToTypeIdentifier(UTType.image.identifier) {
            provider.loadDataRepresentation(forTypeIdentifier: UTType.image.identifier) { data, _ in
                if let data, let img = UIImage(data: data) {
                    luuAnhNen(img)
                } else if provider.canLoadObject(ofClass: UIImage.self) {
                    provider.loadObject(ofClass: UIImage.self) { obj, _ in
                        if let img = obj as? UIImage {
                            luuAnhNen(img)
                        }
                    }
                }
            }
        } else if provider.canLoadObject(ofClass: UIImage.self) {
            provider.loadObject(ofClass: UIImage.self) { obj, _ in
                if let img = obj as? UIImage {
                    luuAnhNen(img)
                }
            }
        }
    }

    private func hienThongBao(_ tieuDe: String, _ noiDung: String) {
        let alert = UIAlertController(title: tieuDe, message: noiDung, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Đóng", style: .default))
        present(alert, animated: true)
    }
}
