import UIKit

// MARK: - Màu biểu tượng riêng cho từng Tab trên Giao diện Kính (Liquid Glass)

extension LoaiTabUngDung {
    var capMauKinh: (UIColor, UIColor) {
        switch self {
        case .xuongCan:
            return (UIColor(red: 0.98, green: 0.56, blue: 0.14, alpha: 1), UIColor(red: 0.88, green: 0.30, blue: 0.08, alpha: 1))
        case .troLyCan:
            return (UIColor(red: 0.24, green: 0.42, blue: 0.96, alpha: 1), UIColor(red: 0.10, green: 0.18, blue: 0.58, alpha: 1))
        case .lenhSanXuat:
            return (UIColor(red: 0.08, green: 0.68, blue: 0.82, alpha: 1), UIColor(red: 0.05, green: 0.40, blue: 0.72, alpha: 1))
        case .baoCao:
            return (UIColor(red: 0.14, green: 0.74, blue: 0.52, alpha: 1), UIColor(red: 0.05, green: 0.48, blue: 0.38, alpha: 1))
        case .calendar:
            return (UIColor(red: 0.96, green: 0.32, blue: 0.34, alpha: 1), UIColor(red: 0.76, green: 0.14, blue: 0.22, alpha: 1))
        case .ngayGioSuKien:
            return (UIColor(red: 0.98, green: 0.72, blue: 0.14, alpha: 1), UIColor(red: 0.84, green: 0.44, blue: 0.06, alpha: 1))
        case .thucDon:
            return (UIColor(red: 0.96, green: 0.44, blue: 0.26, alpha: 1), UIColor(red: 0.82, green: 0.20, blue: 0.32, alpha: 1))
        case .notes:
            return (UIColor(red: 0.99, green: 0.80, blue: 0.12, alpha: 1), UIColor(red: 0.90, green: 0.58, blue: 0.04, alpha: 1))
        case .sheets:
            return (UIColor(red: 0.16, green: 0.78, blue: 0.42, alpha: 1), UIColor(red: 0.08, green: 0.52, blue: 0.24, alpha: 1))
        case .media:
            return (UIColor(red: 0.64, green: 0.32, blue: 0.96, alpha: 1), UIColor(red: 0.42, green: 0.16, blue: 0.80, alpha: 1))
        case .reminders:
            return (UIColor(red: 0.16, green: 0.56, blue: 0.98, alpha: 1), UIColor(red: 0.08, green: 0.32, blue: 0.82, alpha: 1))
        case .caiDat:
            return (UIColor(red: 0.48, green: 0.54, blue: 0.62, alpha: 1), UIColor(red: 0.24, green: 0.28, blue: 0.36, alpha: 1))
        }
    }
}

// MARK: - Nền mờ phong cách iOS Liquid Glass (hỗ trợ ảnh nền tự chọn hoặc bokeh mặc định)

private final class LopNenKinhMo: UIView {
    private let anhNen = UIImageView()
    private let lopGradientNen = CAGradientLayer()
    private let cacDomSang: [CAGradientLayer] = (0..<5).map { _ in CAGradientLayer() }
    private let lopMo = UIVisualEffectView(effect: UIBlurEffect(style: .systemUltraThinMaterialDark))
    private let lopPhuToi = UIView()

    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = UIColor(red: 0.07, green: 0.10, blue: 0.16, alpha: 1)

        lopGradientNen.colors = [
            UIColor(red: 0.12, green: 0.18, blue: 0.28, alpha: 1).cgColor,
            UIColor(red: 0.16, green: 0.14, blue: 0.22, alpha: 1).cgColor,
            UIColor(red: 0.10, green: 0.14, blue: 0.20, alpha: 1).cgColor
        ]
        lopGradientNen.startPoint = CGPoint(x: 0.1, y: 0.0)
        lopGradientNen.endPoint = CGPoint(x: 0.9, y: 1.0)
        layer.addSublayer(lopGradientNen)

        let mauDom: [UIColor] = [
            UIColor(red: 0.20, green: 0.50, blue: 0.95, alpha: 0.55),
            UIColor(red: 0.92, green: 0.36, blue: 0.28, alpha: 0.45),
            UIColor(red: 0.95, green: 0.72, blue: 0.20, alpha: 0.42),
            UIColor(red: 0.18, green: 0.78, blue: 0.55, alpha: 0.45),
            UIColor(red: 0.62, green: 0.36, blue: 0.92, alpha: 0.40)
        ]

        for (idx, dom) in cacDomSang.enumerated() {
            dom.type = .radial
            let mau = mauDom[idx % mauDom.count]
            dom.colors = [mau.cgColor, mau.withAlphaComponent(0.0).cgColor]
            dom.startPoint = CGPoint(x: 0.5, y: 0.5)
            dom.endPoint = CGPoint(x: 1.0, y: 1.0)
            layer.addSublayer(dom)
        }

        anhNen.contentMode = .scaleAspectFill
        anhNen.clipsToBounds = true
        anhNen.translatesAutoresizingMaskIntoConstraints = false
        addSubview(anhNen)

        lopMo.translatesAutoresizingMaskIntoConstraints = false
        addSubview(lopMo)

        lopPhuToi.backgroundColor = UIColor.black.withAlphaComponent(0.18)
        lopPhuToi.translatesAutoresizingMaskIntoConstraints = false
        addSubview(lopPhuToi)

        NSLayoutConstraint.activate([
            anhNen.topAnchor.constraint(equalTo: topAnchor),
            anhNen.bottomAnchor.constraint(equalTo: bottomAnchor),
            anhNen.leadingAnchor.constraint(equalTo: leadingAnchor),
            anhNen.trailingAnchor.constraint(equalTo: trailingAnchor),

            lopMo.topAnchor.constraint(equalTo: topAnchor),
            lopMo.bottomAnchor.constraint(equalTo: bottomAnchor),
            lopMo.leadingAnchor.constraint(equalTo: leadingAnchor),
            lopMo.trailingAnchor.constraint(equalTo: trailingAnchor),

            lopPhuToi.topAnchor.constraint(equalTo: topAnchor),
            lopPhuToi.bottomAnchor.constraint(equalTo: bottomAnchor),
            lopPhuToi.leadingAnchor.constraint(equalTo: leadingAnchor),
            lopPhuToi.trailingAnchor.constraint(equalTo: trailingAnchor)
        ])

        napHinhNen()
    }

    required init?(coder: NSCoder) {
        fatalError("Khong ho tro coder")
    }

    func napHinhNen() {
        let url = ThuMucDuLieu.dungChung.tepHinhNenKinh
        if let data = try? Data(contentsOf: url), let img = UIImage(data: data) {
            anhNen.image = img
            anhNen.isHidden = false
        } else {
            anhNen.image = nil
            anhNen.isHidden = true
        }
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        let w = bounds.width
        let h = bounds.height
        lopGradientNen.frame = bounds

        let khungDom: [CGRect] = [
            CGRect(x: -w * 0.15, y: h * 0.04, width: w * 0.85, height: w * 0.85),
            CGRect(x: w * 0.40, y: h * 0.10, width: w * 0.78, height: w * 0.78),
            CGRect(x: w * 0.12, y: h * 0.36, width: w * 0.88, height: w * 0.88),
            CGRect(x: -w * 0.10, y: h * 0.62, width: w * 0.80, height: w * 0.80),
            CGRect(x: w * 0.38, y: h * 0.66, width: w * 0.80, height: w * 0.80)
        ]
        for (idx, dom) in cacDomSang.enumerated() where idx < khungDom.count {
            dom.frame = khungDom[idx]
        }
    }
}

// MARK: - Khung Kính Lỏng (Liquid Glass Folder Panel) có viền sáng phản quang

private final class KhungKinhLong: UIView {
    private let lopKinh = UIVisualEffectView(effect: UIBlurEffect(style: .systemUltraThinMaterialDark))
    private let lopAnhSang = UIView()
    private let vienGradient = CAGradientLayer()
    private let matNaVien = CAShapeLayer()
    private let banKinhGoc: CGFloat = 34

    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = .clear

        layer.shadowColor = UIColor.black.cgColor
        layer.shadowOpacity = 0.28
        layer.shadowRadius = 26
        layer.shadowOffset = CGSize(width: 0, height: 12)

        lopKinh.clipsToBounds = true
        lopKinh.layer.cornerRadius = banKinhGoc
        lopKinh.layer.cornerCurve = .continuous
        lopKinh.alpha = 0.82
        lopKinh.translatesAutoresizingMaskIntoConstraints = false
        addSubview(lopKinh)

        lopAnhSang.backgroundColor = UIColor.white.withAlphaComponent(0.08)
        lopAnhSang.isUserInteractionEnabled = false
        lopAnhSang.layer.cornerRadius = banKinhGoc
        lopAnhSang.layer.cornerCurve = .continuous
        lopAnhSang.translatesAutoresizingMaskIntoConstraints = false
        addSubview(lopAnhSang)

        // Viền kính lỏng phản sáng góc trên-trái và dưới-phải giống hệt iOS 26 Liquid Glass
        vienGradient.colors = [
            UIColor.white.withAlphaComponent(0.75).cgColor,
            UIColor.white.withAlphaComponent(0.22).cgColor,
            UIColor.white.withAlphaComponent(0.10).cgColor,
            UIColor(red: 1.0, green: 0.92, blue: 0.82, alpha: 0.65).cgColor
        ]
        vienGradient.locations = [0.0, 0.30, 0.70, 1.0]
        vienGradient.startPoint = CGPoint(x: 0.0, y: 0.0)
        vienGradient.endPoint = CGPoint(x: 1.0, y: 1.0)

        matNaVien.fillColor = UIColor.clear.cgColor
        matNaVien.strokeColor = UIColor.white.cgColor
        matNaVien.lineWidth = 1.4
        vienGradient.mask = matNaVien
        layer.addSublayer(vienGradient)

        NSLayoutConstraint.activate([
            lopKinh.topAnchor.constraint(equalTo: topAnchor),
            lopKinh.bottomAnchor.constraint(equalTo: bottomAnchor),
            lopKinh.leadingAnchor.constraint(equalTo: leadingAnchor),
            lopKinh.trailingAnchor.constraint(equalTo: trailingAnchor),

            lopAnhSang.topAnchor.constraint(equalTo: topAnchor),
            lopAnhSang.bottomAnchor.constraint(equalTo: bottomAnchor),
            lopAnhSang.leadingAnchor.constraint(equalTo: leadingAnchor),
            lopAnhSang.trailingAnchor.constraint(equalTo: trailingAnchor)
        ])
    }

    required init?(coder: NSCoder) {
        fatalError("Khong ho tro coder")
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        vienGradient.frame = bounds
        let path = UIBezierPath(roundedRect: bounds.insetBy(dx: 0.7, dy: 0.7), cornerRadius: banKinhGoc)
        matNaVien.path = path.cgPath
        layer.shadowPath = UIBezierPath(roundedRect: bounds, cornerRadius: banKinhGoc).cgPath
    }
}

// MARK: - Ô Biểu tượng ứng dụng trong Lưới Kính 3 cột

private final class OBieuTuongKinh: UICollectionViewCell {
    static let ma = "OBieuTuongKinh"

    private let khungIcon = UIView()
    private let lopGradientIcon = CAGradientLayer()
    private let lopBongKinh = CAGradientLayer()
    private let anhBieuTuong = UIImageView()
    private let nhanTen = UILabel()
    private let chamDangChon = UIView()

    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = .clear
        contentView.backgroundColor = .clear

        khungIcon.layer.cornerRadius = 16
        khungIcon.layer.cornerCurve = .continuous
        khungIcon.clipsToBounds = true
        khungIcon.layer.borderWidth = 0.8
        khungIcon.layer.borderColor = UIColor.white.withAlphaComponent(0.38).cgColor
        khungIcon.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(khungIcon)

        lopGradientIcon.startPoint = CGPoint(x: 0.1, y: 0.0)
        lopGradientIcon.endPoint = CGPoint(x: 0.9, y: 1.0)
        khungIcon.layer.addSublayer(lopGradientIcon)

        lopBongKinh.colors = [
            UIColor.white.withAlphaComponent(0.32).cgColor,
            UIColor.white.withAlphaComponent(0.0).cgColor
        ]
        lopBongKinh.startPoint = CGPoint(x: 0.5, y: 0.0)
        lopBongKinh.endPoint = CGPoint(x: 0.5, y: 0.55)
        khungIcon.layer.addSublayer(lopBongKinh)

        anhBieuTuong.contentMode = .scaleAspectFit
        anhBieuTuong.tintColor = .white
        anhBieuTuong.translatesAutoresizingMaskIntoConstraints = false
        khungIcon.addSubview(anhBieuTuong)

        nhanTen.font = .systemFont(ofSize: 12, weight: .medium)
        nhanTen.textColor = .white
        nhanTen.textAlignment = .center
        nhanTen.numberOfLines = 2
        nhanTen.lineBreakMode = .byTruncatingTail
        nhanTen.layer.shadowColor = UIColor.black.cgColor
        nhanTen.layer.shadowOpacity = 0.55
        nhanTen.layer.shadowRadius = 2.5
        nhanTen.layer.shadowOffset = CGSize(width: 0, height: 1)
        nhanTen.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(nhanTen)

        chamDangChon.backgroundColor = .white
        chamDangChon.layer.cornerRadius = 2.5
        chamDangChon.isHidden = true
        chamDangChon.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(chamDangChon)

        NSLayoutConstraint.activate([
            khungIcon.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 4),
            khungIcon.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            khungIcon.widthAnchor.constraint(equalToConstant: 64),
            khungIcon.heightAnchor.constraint(equalToConstant: 64),

            anhBieuTuong.centerXAnchor.constraint(equalTo: khungIcon.centerXAnchor),
            anhBieuTuong.centerYAnchor.constraint(equalTo: khungIcon.centerYAnchor),
            anhBieuTuong.widthAnchor.constraint(equalToConstant: 30),
            anhBieuTuong.heightAnchor.constraint(equalToConstant: 30),

            nhanTen.topAnchor.constraint(equalTo: khungIcon.bottomAnchor, constant: 6),
            nhanTen.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 2),
            nhanTen.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -2),

            chamDangChon.topAnchor.constraint(equalTo: nhanTen.bottomAnchor, constant: 3),
            chamDangChon.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            chamDangChon.widthAnchor.constraint(equalToConstant: 5),
            chamDangChon.heightAnchor.constraint(equalToConstant: 5)
        ])
    }

    required init?(coder: NSCoder) {
        fatalError("Khong ho tro coder")
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        lopGradientIcon.frame = khungIcon.bounds
        lopBongKinh.frame = khungIcon.bounds
    }

    override var isHighlighted: Bool {
        didSet {
            UIView.animate(withDuration: 0.14) {
                self.khungIcon.transform = self.isHighlighted
                    ? CGAffineTransform(scaleX: 0.90, y: 0.90)
                    : .identity
            }
        }
    }

    func cauHinh(loai: LoaiTabUngDung, dangChon: Bool) {
        let capMau = loai.capMauKinh
        lopGradientIcon.colors = [capMau.0.cgColor, capMau.1.cgColor]

        let cfg = UIImage.SymbolConfiguration(pointSize: 27, weight: .semibold)
        anhBieuTuong.image = UIImage(systemName: loai.bieuTuong, withConfiguration: cfg)
            ?? UIImage(systemName: "doc.text", withConfiguration: cfg)

        nhanTen.text = loai.tieuDeTab
        chamDangChon.isHidden = !dangChon
        khungIcon.layer.borderWidth = dangChon ? 1.8 : 0.8
        khungIcon.layer.borderColor = UIColor.white.withAlphaComponent(dangChon ? 0.88 : 0.38).cgColor
    }
}

// MARK: - Màn hình Menu Kính Lỏng (Liquid Glass Hub)

final class ManHinhKinhMenu: UIView,
                             UICollectionViewDataSource,
                             UICollectionViewDelegateFlowLayout,
                             UICollectionViewDragDelegate,
                             UICollectionViewDropDelegate,
                             UIGestureRecognizerDelegate {
    private let lopNen = LopNenKinhMo()
    private let nhanTieuDe = UILabel()
    private let nutDong = UIButton(type: .system)
    private let khungKinh = KhungKinhLong()
    private let nhanHuongDan = UILabel()

    private lazy var luoiIcon: UICollectionView = {
        let boCuc = UICollectionViewFlowLayout()
        boCuc.minimumLineSpacing = 14
        boCuc.minimumInteritemSpacing = 8
        boCuc.sectionInset = UIEdgeInsets(top: 22, left: 16, bottom: 20, right: 16)
        let cv = UICollectionView(frame: .zero, collectionViewLayout: boCuc)
        cv.backgroundColor = .clear
        cv.showsVerticalScrollIndicator = false
        cv.alwaysBounceVertical = true
        cv.dataSource = self
        cv.delegate = self
        cv.dragDelegate = self
        cv.dropDelegate = self
        cv.dragInteractionEnabled = true
        cv.register(OBieuTuongKinh.self, forCellWithReuseIdentifier: OBieuTuongKinh.ma)
        return cv
    }()

    private var danhSachTab: [LoaiTabUngDung] = []
    private var tabDangChon: LoaiTabUngDung?

    var khiChonTab: ((LoaiTabUngDung) -> Void)?
    var khiDoiThuTu: (([LoaiTabUngDung]) -> Void)?
    var khiDongMenu: (() -> Void)?

    override init(frame: CGRect) {
        super.init(frame: frame)
        taoGiaoDien()
    }

    required init?(coder: NSCoder) {
        fatalError("Khong ho tro coder")
    }

    private func taoGiaoDien() {
        lopNen.translatesAutoresizingMaskIntoConstraints = false
        addSubview(lopNen)

        let chamNen = UITapGestureRecognizer(target: self, action: #selector(xuLyChamNen))
        chamNen.delegate = self
        lopNen.addGestureRecognizer(chamNen)

        nhanTieuDe.text = "DUONGNT"
        nhanTieuDe.font = .systemFont(ofSize: 30, weight: .bold)
        nhanTieuDe.textColor = .white
        nhanTieuDe.layer.shadowColor = UIColor.black.cgColor
        nhanTieuDe.layer.shadowOpacity = 0.35
        nhanTieuDe.layer.shadowRadius = 6
        nhanTieuDe.layer.shadowOffset = CGSize(width: 0, height: 2)
        nhanTieuDe.translatesAutoresizingMaskIntoConstraints = false
        addSubview(nhanTieuDe)

        let cfgX = UIImage.SymbolConfiguration(pointSize: 13, weight: .bold)
        nutDong.setImage(UIImage(systemName: "xmark", withConfiguration: cfgX), for: .normal)
        nutDong.tintColor = .white
        nutDong.backgroundColor = UIColor.white.withAlphaComponent(0.16)
        nutDong.layer.cornerRadius = 17
        nutDong.layer.borderWidth = 0.8
        nutDong.layer.borderColor = UIColor.white.withAlphaComponent(0.35).cgColor
        nutDong.translatesAutoresizingMaskIntoConstraints = false
        nutDong.addTarget(self, action: #selector(bamDong), for: .touchUpInside)
        addSubview(nutDong)

        khungKinh.translatesAutoresizingMaskIntoConstraints = false
        addSubview(khungKinh)

        luoiIcon.translatesAutoresizingMaskIntoConstraints = false
        khungKinh.addSubview(luoiIcon)

        nhanHuongDan.text = "Chạm biểu tượng để mở • Nhấn giữ kéo để sắp xếp"
        nhanHuongDan.font = .systemFont(ofSize: 12, weight: .medium)
        nhanHuongDan.textColor = UIColor.white.withAlphaComponent(0.68)
        nhanHuongDan.textAlignment = .center
        nhanHuongDan.translatesAutoresizingMaskIntoConstraints = false
        addSubview(nhanHuongDan)

        let chieuRongUuTien = khungKinh.widthAnchor.constraint(equalTo: widthAnchor, multiplier: 0.86)
        chieuRongUuTien.priority = .defaultHigh

        let chieuCaoUuTien = khungKinh.heightAnchor.constraint(equalTo: heightAnchor, multiplier: 0.56)
        chieuCaoUuTien.priority = .defaultHigh

        NSLayoutConstraint.activate([
            lopNen.topAnchor.constraint(equalTo: topAnchor),
            lopNen.bottomAnchor.constraint(equalTo: bottomAnchor),
            lopNen.leadingAnchor.constraint(equalTo: leadingAnchor),
            lopNen.trailingAnchor.constraint(equalTo: trailingAnchor),

            khungKinh.centerXAnchor.constraint(equalTo: centerXAnchor),
            khungKinh.centerYAnchor.constraint(equalTo: centerYAnchor, constant: 12),
            chieuRongUuTien,
            khungKinh.widthAnchor.constraint(lessThanOrEqualToConstant: 370),
            chieuCaoUuTien,
            khungKinh.heightAnchor.constraint(greaterThanOrEqualToConstant: 360),
            khungKinh.heightAnchor.constraint(lessThanOrEqualToConstant: 520),

            nhanTieuDe.leadingAnchor.constraint(equalTo: khungKinh.leadingAnchor, constant: 10),
            nhanTieuDe.bottomAnchor.constraint(equalTo: khungKinh.topAnchor, constant: -18),

            nutDong.trailingAnchor.constraint(equalTo: khungKinh.trailingAnchor, constant: -6),
            nutDong.centerYAnchor.constraint(equalTo: nhanTieuDe.centerYAnchor),
            nutDong.widthAnchor.constraint(equalToConstant: 34),
            nutDong.heightAnchor.constraint(equalToConstant: 34),

            luoiIcon.topAnchor.constraint(equalTo: khungKinh.topAnchor),
            luoiIcon.bottomAnchor.constraint(equalTo: khungKinh.bottomAnchor),
            luoiIcon.leadingAnchor.constraint(equalTo: khungKinh.leadingAnchor),
            luoiIcon.trailingAnchor.constraint(equalTo: khungKinh.trailingAnchor),

            nhanHuongDan.topAnchor.constraint(equalTo: khungKinh.bottomAnchor, constant: 16),
            nhanHuongDan.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 20),
            nhanHuongDan.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -20)
        ])
    }

    func capNhat(danhSach: [LoaiTabUngDung], dangChon: LoaiTabUngDung?) {
        self.danhSachTab = danhSach
        self.tabDangChon = dangChon
        lopNen.napHinhNen()
        luoiIcon.reloadData()
    }

    func hien(coHieuUng: Bool) {
        lopNen.napHinhNen()
        isHidden = false
        if coHieuUng {
            alpha = 0
            khungKinh.transform = CGAffineTransform(scaleX: 0.88, y: 0.88)
            nhanTieuDe.transform = CGAffineTransform(translationX: 0, y: 10)
            UIView.animate(
                withDuration: 0.28,
                delay: 0,
                usingSpringWithDamping: 0.84,
                initialSpringVelocity: 0.4,
                options: [.curveEaseOut]
            ) {
                self.alpha = 1
                self.khungKinh.transform = .identity
                self.nhanTieuDe.transform = .identity
            }
        } else {
            alpha = 1
            khungKinh.transform = .identity
            nhanTieuDe.transform = .identity
        }
    }

    func an(coHieuUng: Bool) {
        if coHieuUng {
            UIView.animate(withDuration: 0.20, delay: 0, options: [.curveEaseIn]) {
                self.alpha = 0
                self.khungKinh.transform = CGAffineTransform(scaleX: 0.92, y: 0.92)
            } completion: { _ in
                self.isHidden = true
                self.khungKinh.transform = .identity
            }
        } else {
            alpha = 0
            isHidden = true
        }
    }

    @objc private func xuLyChamNen() {
        khiDongMenu?()
    }

    @objc private func bamDong() {
        khiDongMenu?()
    }

    func gestureRecognizer(_ gestureRecognizer: UIGestureRecognizer, shouldReceive touch: UITouch) -> Bool {
        let diem = touch.location(in: self)
        return !khungKinh.frame.contains(diem)
    }

    // MARK: - UICollectionViewDataSource & DelegateFlowLayout

    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        danhSachTab.count
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let o = collectionView.dequeueReusableCell(withReuseIdentifier: OBieuTuongKinh.ma, for: indexPath) as! OBieuTuongKinh
        let loai = danhSachTab[indexPath.item]
        o.cauHinh(loai: loai, dangChon: loai == tabDangChon)
        return o
    }

    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        guard indexPath.item < danhSachTab.count else { return }
        let loai = danhSachTab[indexPath.item]
        tabDangChon = loai
        collectionView.reloadData()
        khiChonTab?(loai)
    }

    func collectionView(
        _ collectionView: UICollectionView,
        layout collectionViewLayout: UICollectionViewLayout,
        sizeForItemAt indexPath: IndexPath
    ) -> CGSize {
        let rongKhaDung = collectionView.bounds.width - 32 - 16 // inset 16*2 + spacing 8*2
        let rongO = floor(rongKhaDung / 3.0)
        return CGSize(width: max(76, rongO), height: 104)
    }

    // MARK: - Kéo thả đổi thứ tự biểu tượng trực tiếp trong Khung Kính

    func collectionView(_ collectionView: UICollectionView, itemsForBeginning session: UIDragSession, at indexPath: IndexPath) -> [UIDragItem] {
        let loai = danhSachTab[indexPath.item]
        let itemProvider = NSItemProvider(object: loai.rawValue as NSString)
        let dragItem = UIDragItem(itemProvider: itemProvider)
        dragItem.localObject = loai
        return [dragItem]
    }

    func collectionView(_ collectionView: UICollectionView, dropSessionDidUpdate session: UIDropSession, withDestinationIndexPath destinationIndexPath: IndexPath?) -> UICollectionViewDropProposal {
        guard collectionView.hasActiveDrag else {
            return UICollectionViewDropProposal(operation: .forbidden)
        }
        return UICollectionViewDropProposal(operation: .move, intent: .insertAtDestinationIndexPath)
    }

    func collectionView(_ collectionView: UICollectionView, performDropWith coordinator: UICollectionViewDropCoordinator) {
        guard let dest = coordinator.destinationIndexPath,
              let item = coordinator.items.first,
              let src = item.sourceIndexPath,
              src.item < danhSachTab.count,
              dest.item < danhSachTab.count,
              src.item != dest.item else { return }

        collectionView.performBatchUpdates({
            let phanTu = danhSachTab.remove(at: src.item)
            danhSachTab.insert(phanTu, at: dest.item)
            collectionView.deleteItems(at: [src])
            collectionView.insertItems(at: [dest])
        }, completion: { _ in
            self.khiDoiThuTu?(self.danhSachTab)
        })
        coordinator.drop(item.dragItem, toItemAt: dest)
    }
}
