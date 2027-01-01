import UIKit
import CoreImage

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

// MARK: - Nền mờ phong cách iOS Liquid Glass (ảnh nền tự chọn làm mờ Gaussian rực màu hoặc bokeh mặc định)

private final class LopNenKinhMo: UIView {
    private static let ciContext = CIContext(options: [.useSoftwareRenderer: false])

    private let lopNenMacDinh = UIView()
    private let lopGradientNen = CAGradientLayer()
    private let cacDomSang: [CAGradientLayer] = (0..<6).map { _ in CAGradientLayer() }
    private var lopMoMacDinh: UIVisualEffectView?
    private let anhNen = UIImageView()
    private let lopPhuToi = UIView()

    private var ngaySuaTepDaCache: Date?
    private var kichThuocTepDaCache: NSNumber?
    private var anhMoDaCache: UIImage?

    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = UIColor(red: 0.09, green: 0.13, blue: 0.21, alpha: 1)

        lopNenMacDinh.backgroundColor = UIColor(red: 0.09, green: 0.13, blue: 0.21, alpha: 1)
        lopNenMacDinh.translatesAutoresizingMaskIntoConstraints = false
        addSubview(lopNenMacDinh)

        lopGradientNen.colors = [
            UIColor(red: 0.14, green: 0.22, blue: 0.36, alpha: 1).cgColor,
            UIColor(red: 0.22, green: 0.16, blue: 0.30, alpha: 1).cgColor,
            UIColor(red: 0.12, green: 0.18, blue: 0.28, alpha: 1).cgColor
        ]
        lopGradientNen.startPoint = CGPoint(x: 0.1, y: 0.0)
        lopGradientNen.endPoint = CGPoint(x: 0.9, y: 1.0)
        lopNenMacDinh.layer.addSublayer(lopGradientNen)

        let mauDom: [UIColor] = [
            UIColor(red: 0.20, green: 0.56, blue: 0.98, alpha: 0.72),
            UIColor(red: 0.96, green: 0.36, blue: 0.30, alpha: 0.62),
            UIColor(red: 0.98, green: 0.76, blue: 0.20, alpha: 0.58),
            UIColor(red: 0.16, green: 0.82, blue: 0.58, alpha: 0.62),
            UIColor(red: 0.64, green: 0.38, blue: 0.96, alpha: 0.56),
            UIColor(red: 0.18, green: 0.76, blue: 0.92, alpha: 0.58)
        ]

        for (idx, dom) in cacDomSang.enumerated() {
            dom.type = .radial
            let mau = mauDom[idx % mauDom.count]
            dom.colors = [mau.cgColor, mau.withAlphaComponent(0.0).cgColor]
            dom.startPoint = CGPoint(x: 0.5, y: 0.5)
            dom.endPoint = CGPoint(x: 1.0, y: 1.0)
            lopNenMacDinh.layer.addSublayer(dom)
        }

        anhNen.contentMode = .scaleAspectFill
        anhNen.clipsToBounds = true
        anhNen.translatesAutoresizingMaskIntoConstraints = false
        addSubview(anhNen)

        lopPhuToi.backgroundColor = UIColor.black.withAlphaComponent(0.14)
        lopPhuToi.isUserInteractionEnabled = false
        lopPhuToi.translatesAutoresizingMaskIntoConstraints = false
        addSubview(lopPhuToi)

        NSLayoutConstraint.activate([
            lopNenMacDinh.topAnchor.constraint(equalTo: topAnchor),
            lopNenMacDinh.bottomAnchor.constraint(equalTo: bottomAnchor),
            lopNenMacDinh.leadingAnchor.constraint(equalTo: leadingAnchor),
            lopNenMacDinh.trailingAnchor.constraint(equalTo: trailingAnchor),

            anhNen.topAnchor.constraint(equalTo: topAnchor),
            anhNen.bottomAnchor.constraint(equalTo: bottomAnchor),
            anhNen.leadingAnchor.constraint(equalTo: leadingAnchor),
            anhNen.trailingAnchor.constraint(equalTo: trailingAnchor),

            lopPhuToi.topAnchor.constraint(equalTo: topAnchor),
            lopPhuToi.bottomAnchor.constraint(equalTo: bottomAnchor),
            lopPhuToi.leadingAnchor.constraint(equalTo: leadingAnchor),
            lopPhuToi.trailingAnchor.constraint(equalTo: trailingAnchor)
        ])

        taiTaoLopMoMacDinh()
        napHinhNen()
    }

    required init?(coder: NSCoder) {
        fatalError("Khong ho tro coder")
    }

    func taiTaoLopMoMacDinh() {
        lopMoMacDinh?.removeFromSuperview()
        let blur = UIVisualEffectView(effect: UIBlurEffect(style: .systemUltraThinMaterialDark))
        blur.alpha = 1.0
        blur.isUserInteractionEnabled = false
        blur.translatesAutoresizingMaskIntoConstraints = false
        lopNenMacDinh.addSubview(blur)
        NSLayoutConstraint.activate([
            blur.topAnchor.constraint(equalTo: lopNenMacDinh.topAnchor),
            blur.bottomAnchor.constraint(equalTo: lopNenMacDinh.bottomAnchor),
            blur.leadingAnchor.constraint(equalTo: lopNenMacDinh.leadingAnchor),
            blur.trailingAnchor.constraint(equalTo: lopNenMacDinh.trailingAnchor)
        ])
        lopMoMacDinh = blur
    }

    func napHinhNen() {
        let url = ThuMucDuLieu.dungChung.tepHinhNenKinh
        let attrs = try? FileManager.default.attributesOfItem(atPath: url.path)
        let ngaySua = attrs?[.modificationDate] as? Date
        let kichThuoc = attrs?[.size] as? NSNumber

        if let ngaySua, let kichThuoc,
           ngaySua == ngaySuaTepDaCache,
           kichThuoc == kichThuocTepDaCache,
           let cached = anhMoDaCache {
            anhNen.image = cached
            anhNen.isHidden = false
            lopNenMacDinh.isHidden = true
            lopPhuToi.backgroundColor = UIColor.black.withAlphaComponent(0.12)
            return
        }

        if let data = try? Data(contentsOf: url), let img = UIImage(data: data) {
            let anhDaLamMo = Self.lamMoAnhNenIOS(img) ?? img
            ngaySuaTepDaCache = ngaySua
            kichThuocTepDaCache = kichThuoc
            anhMoDaCache = anhDaLamMo

            anhNen.image = anhDaLamMo
            anhNen.isHidden = false
            lopNenMacDinh.isHidden = true
            lopPhuToi.backgroundColor = UIColor.black.withAlphaComponent(0.12)
        } else {
            ngaySuaTepDaCache = nil
            kichThuocTepDaCache = nil
            anhMoDaCache = nil

            anhNen.image = nil
            anhNen.isHidden = true
            lopNenMacDinh.isHidden = false
            lopPhuToi.backgroundColor = UIColor.black.withAlphaComponent(0.16)
        }
    }

    /// Tạo hiệu ứng nền mờ rực màu chuẩn thư mục iOS (Gaussian Blur + tăng độ bão hòa, không tối viền)
    private static func lamMoAnhNenIOS(_ goc: UIImage) -> UIImage? {
        let maxCanh: CGFloat = 720
        let tiLe = min(1.0, maxCanh / max(goc.size.width, goc.size.height))
        let kichThuoc = CGSize(width: max(1, goc.size.width * tiLe), height: max(1, goc.size.height * tiLe))

        let renderer = UIGraphicsImageRenderer(size: kichThuoc)
        let anhThuNho = renderer.image { _ in
            goc.draw(in: CGRect(origin: .zero, size: kichThuoc))
        }

        guard let ciInput = CIImage(image: anhThuNho) else { return anhThuNho }
        let clamped = ciInput.clampedToExtent()

        guard let blurFilter = CIFilter(name: "CIGaussianBlur") else { return anhThuNho }
        blurFilter.setValue(clamped, forKey: kCIInputImageKey)
        blurFilter.setValue(14.0, forKey: kCIInputRadiusKey)
        guard var output = blurFilter.outputImage else { return anhThuNho }

        if let colorFilter = CIFilter(name: "CIColorControls") {
            colorFilter.setValue(output, forKey: kCIInputImageKey)
            colorFilter.setValue(1.22, forKey: kCIInputSaturationKey)
            colorFilter.setValue(0.02, forKey: kCIInputBrightnessKey)
            if let enhanced = colorFilter.outputImage {
                output = enhanced
            }
        }

        guard let cgImg = ciContext.createCGImage(output, from: ciInput.extent) else {
            return anhThuNho
        }
        return UIImage(cgImage: cgImg)
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        let w = bounds.width
        let h = bounds.height
        CATransaction.begin()
        CATransaction.setDisableActions(true)
        lopGradientNen.frame = bounds

        let khungDom: [CGRect] = [
            CGRect(x: -w * 0.15, y: h * 0.04, width: w * 0.85, height: w * 0.85),
            CGRect(x: w * 0.40, y: h * 0.08, width: w * 0.78, height: w * 0.78),
            CGRect(x: w * 0.10, y: h * 0.34, width: w * 0.90, height: w * 0.90),
            CGRect(x: -w * 0.12, y: h * 0.60, width: w * 0.82, height: w * 0.82),
            CGRect(x: w * 0.38, y: h * 0.62, width: w * 0.82, height: w * 0.82),
            CGRect(x: w * 0.18, y: h * 0.78, width: w * 0.70, height: w * 0.70)
        ]
        for (idx, dom) in cacDomSang.enumerated() where idx < khungDom.count {
            dom.frame = khungDom[idx]
        }
        CATransaction.commit()
    }
}

// MARK: - Khung Kính Lỏng (iOS 26 Liquid Glass Folder Panel) — luôn tái tạo blur sống động

private final class KhungKinhLong: UIView {
    private let khungCatGoc = UIView()
    private var lopKinh: UIVisualEffectView?
    private let lopAnhSang = CAGradientLayer()
    private let vienGradient = CAGradientLayer()
    private let matNaVien = CAShapeLayer()
    private let banKinhGoc: CGFloat = 36

    /// Vùng chứa nội dung (lưới icon) nằm bên trên lớp kính mờ
    let vungNoiDung = UIView()

    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = .clear

        layer.shadowColor = UIColor.black.cgColor
        layer.shadowOpacity = 0.24
        layer.shadowRadius = 28
        layer.shadowOffset = CGSize(width: 0, height: 14)

        khungCatGoc.backgroundColor = .clear
        khungCatGoc.clipsToBounds = true
        khungCatGoc.layer.cornerRadius = banKinhGoc
        khungCatGoc.layer.cornerCurve = .continuous
        khungCatGoc.translatesAutoresizingMaskIntoConstraints = false
        addSubview(khungCatGoc)

        // Lớp ánh sáng phản chiếu nhẹ trên bề mặt kính (trong suốt sáng giống kính iOS 26, không đục xám)
        lopAnhSang.colors = [
            UIColor.white.withAlphaComponent(0.22).cgColor,
            UIColor.white.withAlphaComponent(0.06).cgColor,
            UIColor.white.withAlphaComponent(0.02).cgColor,
            UIColor.white.withAlphaComponent(0.12).cgColor
        ]
        lopAnhSang.locations = [0.0, 0.28, 0.72, 1.0]
        lopAnhSang.startPoint = CGPoint(x: 0.0, y: 0.0)
        lopAnhSang.endPoint = CGPoint(x: 1.0, y: 1.0)
        khungCatGoc.layer.addSublayer(lopAnhSang)

        vungNoiDung.backgroundColor = .clear
        vungNoiDung.translatesAutoresizingMaskIntoConstraints = false
        khungCatGoc.addSubview(vungNoiDung)

        // Viền kính lỏng phản sáng rực ở góc trên-trái và ánh ấm góc dưới-phải giống hệt iOS 26
        vienGradient.colors = [
            UIColor.white.withAlphaComponent(0.92).cgColor,
            UIColor.white.withAlphaComponent(0.32).cgColor,
            UIColor.white.withAlphaComponent(0.16).cgColor,
            UIColor(red: 1.0, green: 0.90, blue: 0.78, alpha: 0.85).cgColor
        ]
        vienGradient.locations = [0.0, 0.28, 0.72, 1.0]
        vienGradient.startPoint = CGPoint(x: 0.0, y: 0.0)
        vienGradient.endPoint = CGPoint(x: 1.0, y: 1.0)

        matNaVien.fillColor = UIColor.clear.cgColor
        matNaVien.strokeColor = UIColor.white.cgColor
        matNaVien.lineWidth = 1.6
        vienGradient.mask = matNaVien
        layer.addSublayer(vienGradient)

        NSLayoutConstraint.activate([
            khungCatGoc.topAnchor.constraint(equalTo: topAnchor),
            khungCatGoc.bottomAnchor.constraint(equalTo: bottomAnchor),
            khungCatGoc.leadingAnchor.constraint(equalTo: leadingAnchor),
            khungCatGoc.trailingAnchor.constraint(equalTo: trailingAnchor),

            vungNoiDung.topAnchor.constraint(equalTo: khungCatGoc.topAnchor),
            vungNoiDung.bottomAnchor.constraint(equalTo: khungCatGoc.bottomAnchor),
            vungNoiDung.leadingAnchor.constraint(equalTo: khungCatGoc.leadingAnchor),
            vungNoiDung.trailingAnchor.constraint(equalTo: khungCatGoc.trailingAnchor)
        ])

        taiTaoLopKinh()
    }

    required init?(coder: NSCoder) {
        fatalError("Khong ho tro coder")
    }

    /// Tái tạo UIVisualEffectView mới hoàn toàn mỗi khi mở menu để iOS không bao giờ làm mất hiệu ứng kính mờ
    func taiTaoLopKinh() {
        lopKinh?.removeFromSuperview()

        let hieuUng = UIBlurEffect(style: .systemUltraThinMaterialLight)
        let blur = UIVisualEffectView(effect: hieuUng)
        blur.overrideUserInterfaceStyle = .light
        blur.alpha = 1.0
        blur.isUserInteractionEnabled = false
        blur.translatesAutoresizingMaskIntoConstraints = false

        khungCatGoc.insertSubview(blur, at: 0)
        NSLayoutConstraint.activate([
            blur.topAnchor.constraint(equalTo: khungCatGoc.topAnchor),
            blur.bottomAnchor.constraint(equalTo: khungCatGoc.bottomAnchor),
            blur.leadingAnchor.constraint(equalTo: khungCatGoc.leadingAnchor),
            blur.trailingAnchor.constraint(equalTo: khungCatGoc.trailingAnchor)
        ])

        // Đảm bảo lớp ánh sáng và nội dung luôn nằm trên lớp kính mờ
        lopAnhSang.removeFromSuperlayer()
        khungCatGoc.layer.insertSublayer(lopAnhSang, above: blur.layer)
        khungCatGoc.bringSubviewToFront(vungNoiDung)

        lopKinh = blur
        setNeedsLayout()
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        CATransaction.begin()
        CATransaction.setDisableActions(true)
        lopAnhSang.frame = khungCatGoc.bounds
        vienGradient.frame = bounds
        let path = UIBezierPath(roundedRect: bounds.insetBy(dx: 0.8, dy: 0.8), cornerRadius: banKinhGoc)
        matNaVien.path = path.cgPath
        layer.shadowPath = UIBezierPath(roundedRect: bounds, cornerRadius: banKinhGoc).cgPath
        CATransaction.commit()
    }
}

// MARK: - Khung nền Gradient tự cập nhật kích thước (tránh mất màu icon lúc mới mở app)

private final class KhungIconGradient: UIView {
    let lopGradient = CAGradientLayer()
    let lopBongKinh = CAGradientLayer()

    override init(frame: CGRect) {
        super.init(frame: frame)
        lopGradient.startPoint = CGPoint(x: 0.1, y: 0.0)
        lopGradient.endPoint = CGPoint(x: 0.9, y: 1.0)
        layer.insertSublayer(lopGradient, at: 0)

        lopBongKinh.colors = [
            UIColor.white.withAlphaComponent(0.32).cgColor,
            UIColor.white.withAlphaComponent(0.0).cgColor
        ]
        lopBongKinh.startPoint = CGPoint(x: 0.5, y: 0.0)
        lopBongKinh.endPoint = CGPoint(x: 0.5, y: 0.55)
        layer.insertSublayer(lopBongKinh, at: 1)
    }

    required init?(coder: NSCoder) {
        fatalError("Khong ho tro coder")
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        CATransaction.begin()
        CATransaction.setDisableActions(true)
        lopGradient.frame = bounds
        lopBongKinh.frame = bounds
        CATransaction.commit()
    }
}

// MARK: - Ô Biểu tượng ứng dụng trong Lưới Kính 3 cột

private final class OBieuTuongKinh: UICollectionViewCell {
    static let ma = "OBieuTuongKinh"

    private let khungIcon = KhungIconGradient()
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
        khungIcon.layer.borderColor = UIColor.white.withAlphaComponent(0.45).cgColor
        khungIcon.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(khungIcon)

        anhBieuTuong.contentMode = .scaleAspectFit
        anhBieuTuong.tintColor = .white
        anhBieuTuong.translatesAutoresizingMaskIntoConstraints = false
        khungIcon.addSubview(anhBieuTuong)

        nhanTen.font = .systemFont(ofSize: 12, weight: .semibold)
        nhanTen.textColor = .white
        nhanTen.textAlignment = .center
        nhanTen.numberOfLines = 2
        nhanTen.lineBreakMode = .byTruncatingTail
        nhanTen.layer.shadowColor = UIColor.black.cgColor
        nhanTen.layer.shadowOpacity = 0.72
        nhanTen.layer.shadowRadius = 3.0
        nhanTen.layer.shadowOffset = CGSize(width: 0, height: 1)
        nhanTen.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(nhanTen)

        chamDangChon.backgroundColor = .white
        chamDangChon.layer.cornerRadius = 2.5
        chamDangChon.layer.shadowColor = UIColor.black.cgColor
        chamDangChon.layer.shadowOpacity = 0.45
        chamDangChon.layer.shadowRadius = 2
        chamDangChon.layer.shadowOffset = CGSize(width: 0, height: 1)
        chamDangChon.isHidden = true
        chamDangChon.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(chamDangChon)

        NSLayoutConstraint.activate([
            khungIcon.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 2),
            khungIcon.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            khungIcon.widthAnchor.constraint(equalToConstant: 62),
            khungIcon.heightAnchor.constraint(equalToConstant: 62),

            anhBieuTuong.centerXAnchor.constraint(equalTo: khungIcon.centerXAnchor),
            anhBieuTuong.centerYAnchor.constraint(equalTo: khungIcon.centerYAnchor),
            anhBieuTuong.widthAnchor.constraint(equalToConstant: 29),
            anhBieuTuong.heightAnchor.constraint(equalToConstant: 29),

            nhanTen.topAnchor.constraint(equalTo: khungIcon.bottomAnchor, constant: 5),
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
        CATransaction.begin()
        CATransaction.setDisableActions(true)
        khungIcon.lopGradient.colors = [capMau.0.cgColor, capMau.1.cgColor]
        CATransaction.commit()
        khungIcon.setNeedsLayout()

        let cfg = UIImage.SymbolConfiguration(pointSize: 26, weight: .semibold)
        anhBieuTuong.image = UIImage(systemName: loai.bieuTuong, withConfiguration: cfg)
            ?? UIImage(systemName: "doc.text", withConfiguration: cfg)

        nhanTen.text = loai.tieuDeTab
        chamDangChon.isHidden = !dangChon
        khungIcon.layer.borderWidth = dangChon ? 1.8 : 0.8
        khungIcon.layer.borderColor = UIColor.white.withAlphaComponent(dangChon ? 0.92 : 0.45).cgColor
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

    private var dangHien: Bool = false

    private lazy var luoiIcon: UICollectionView = {
        let boCuc = UICollectionViewFlowLayout()
        boCuc.minimumLineSpacing = 12
        boCuc.minimumInteritemSpacing = 8
        boCuc.sectionInset = UIEdgeInsets(top: 18, left: 16, bottom: 18, right: 16)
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
        backgroundColor = .clear
        alpha = 1.0

        lopNen.translatesAutoresizingMaskIntoConstraints = false
        addSubview(lopNen)

        let chamNen = UITapGestureRecognizer(target: self, action: #selector(xuLyChamNen))
        chamNen.delegate = self
        lopNen.addGestureRecognizer(chamNen)

        nhanTieuDe.text = "DUONGNT"
        nhanTieuDe.font = .systemFont(ofSize: 30, weight: .bold)
        nhanTieuDe.textColor = .white
        nhanTieuDe.layer.shadowColor = UIColor.black.cgColor
        nhanTieuDe.layer.shadowOpacity = 0.45
        nhanTieuDe.layer.shadowRadius = 6
        nhanTieuDe.layer.shadowOffset = CGSize(width: 0, height: 2)
        nhanTieuDe.translatesAutoresizingMaskIntoConstraints = false
        addSubview(nhanTieuDe)

        let cfgX = UIImage.SymbolConfiguration(pointSize: 13, weight: .bold)
        nutDong.setImage(UIImage(systemName: "xmark", withConfiguration: cfgX), for: .normal)
        nutDong.tintColor = .white
        nutDong.backgroundColor = UIColor.white.withAlphaComponent(0.20)
        nutDong.layer.cornerRadius = 17
        nutDong.layer.borderWidth = 0.9
        nutDong.layer.borderColor = UIColor.white.withAlphaComponent(0.45).cgColor
        nutDong.translatesAutoresizingMaskIntoConstraints = false
        nutDong.addTarget(self, action: #selector(bamDong), for: .touchUpInside)
        addSubview(nutDong)

        khungKinh.translatesAutoresizingMaskIntoConstraints = false
        addSubview(khungKinh)

        luoiIcon.translatesAutoresizingMaskIntoConstraints = false
        khungKinh.vungNoiDung.addSubview(luoiIcon)

        nhanHuongDan.text = "Chạm biểu tượng để mở • Nhấn giữ kéo để sắp xếp"
        nhanHuongDan.font = .systemFont(ofSize: 12, weight: .medium)
        nhanHuongDan.textColor = UIColor.white.withAlphaComponent(0.82)
        nhanHuongDan.textAlignment = .center
        nhanHuongDan.layer.shadowColor = UIColor.black.cgColor
        nhanHuongDan.layer.shadowOpacity = 0.55
        nhanHuongDan.layer.shadowRadius = 3
        nhanHuongDan.layer.shadowOffset = CGSize(width: 0, height: 1)
        nhanHuongDan.translatesAutoresizingMaskIntoConstraints = false
        addSubview(nhanHuongDan)

        let chieuRongUuTien = khungKinh.widthAnchor.constraint(equalTo: widthAnchor, multiplier: 0.86)
        chieuRongUuTien.priority = .defaultHigh

        let chieuCaoUuTien = khungKinh.heightAnchor.constraint(equalTo: heightAnchor, multiplier: 0.62)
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
            khungKinh.heightAnchor.constraint(greaterThanOrEqualToConstant: 380),
            khungKinh.heightAnchor.constraint(lessThanOrEqualToConstant: 560),

            nhanTieuDe.leadingAnchor.constraint(equalTo: khungKinh.leadingAnchor, constant: 10),
            nhanTieuDe.bottomAnchor.constraint(equalTo: khungKinh.topAnchor, constant: -16),

            nutDong.trailingAnchor.constraint(equalTo: khungKinh.trailingAnchor, constant: -6),
            nutDong.centerYAnchor.constraint(equalTo: nhanTieuDe.centerYAnchor),
            nutDong.widthAnchor.constraint(equalToConstant: 34),
            nutDong.heightAnchor.constraint(equalToConstant: 34),

            luoiIcon.topAnchor.constraint(equalTo: khungKinh.vungNoiDung.topAnchor),
            luoiIcon.bottomAnchor.constraint(equalTo: khungKinh.vungNoiDung.bottomAnchor),
            luoiIcon.leadingAnchor.constraint(equalTo: khungKinh.vungNoiDung.leadingAnchor),
            luoiIcon.trailingAnchor.constraint(equalTo: khungKinh.vungNoiDung.trailingAnchor),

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
        dangHien = true
        lopNen.napHinhNen()

        // Luôn giữ alpha = 1.0 và transform = .identity trên self và khungKinh
        // đồng thời tái tạo UIVisualEffectView mới để blur kính mờ KHÔNG BAO GIỜ bị mất
        alpha = 1.0
        khungKinh.alpha = 1.0
        khungKinh.transform = .identity
        isHidden = false
        isUserInteractionEnabled = true

        lopNen.taiTaoLopMoMacDinh()
        khungKinh.taiTaoLopKinh()
        layoutIfNeeded()

        if coHieuUng {
            luoiIcon.alpha = 0
            luoiIcon.transform = CGAffineTransform(scaleX: 0.94, y: 0.94)
            nhanTieuDe.alpha = 0
            nhanTieuDe.transform = CGAffineTransform(translationX: 0, y: 8)
            nutDong.alpha = 0
            nhanHuongDan.alpha = 0

            UIView.animate(
                withDuration: 0.22,
                delay: 0,
                options: [.curveEaseOut, .beginFromCurrentState]
            ) {
                self.luoiIcon.alpha = 1
                self.luoiIcon.transform = .identity
                self.nhanTieuDe.alpha = 1
                self.nhanTieuDe.transform = .identity
                self.nutDong.alpha = 1
                self.nhanHuongDan.alpha = 1
            }
        } else {
            luoiIcon.alpha = 1
            luoiIcon.transform = .identity
            nhanTieuDe.alpha = 1
            nhanTieuDe.transform = .identity
            nutDong.alpha = 1
            nhanHuongDan.alpha = 1
        }
    }

    func an(coHieuUng: Bool) {
        dangHien = false
        isUserInteractionEnabled = false

        if coHieuUng {
            UIView.animate(
                withDuration: 0.16,
                delay: 0,
                options: [.curveEaseIn, .beginFromCurrentState]
            ) {
                self.luoiIcon.alpha = 0
                self.luoiIcon.transform = CGAffineTransform(scaleX: 0.95, y: 0.95)
                self.nhanTieuDe.alpha = 0
                self.nutDong.alpha = 0
                self.nhanHuongDan.alpha = 0
            } completion: { _ in
                guard !self.dangHien else { return }
                self.isHidden = true
                self.luoiIcon.transform = .identity
            }
        } else {
            luoiIcon.alpha = 0
            luoiIcon.transform = .identity
            nhanTieuDe.alpha = 0
            nutDong.alpha = 0
            nhanHuongDan.alpha = 0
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
        return CGSize(width: max(76, rongO), height: 98)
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
