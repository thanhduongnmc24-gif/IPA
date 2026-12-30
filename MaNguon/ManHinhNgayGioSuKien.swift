import UIKit

// MARK: - Bảng màu hiện đại cho Tab Ngày Giỗ & Sự Kiện (Porcelain & Terracotta + Dark Mode)

private struct MauNgayGio {
    let laToi: Bool

    var nenTrang: UIColor { laToi ? UIColor(red: 0.08, green: 0.07, blue: 0.06, alpha: 1) : UIColor(red: 0.969, green: 0.961, blue: 0.941, alpha: 1) } // #F7F5F0
    var nenThe: UIColor { laToi ? UIColor(red: 0.12, green: 0.11, blue: 0.095, alpha: 1) : .white }
    var vien: UIColor { laToi ? UIColor(red: 0.20, green: 0.18, blue: 0.155, alpha: 1) : UIColor(red: 0.925, green: 0.906, blue: 0.875, alpha: 1) } // #ECE7DF
    var chuChinh: UIColor { laToi ? UIColor(red: 0.96, green: 0.95, blue: 0.93, alpha: 1) : UIColor(red: 0.110, green: 0.098, blue: 0.090, alpha: 1) } // #1C1917
    var chuPhu: UIColor { laToi ? UIColor(red: 0.66, green: 0.635, blue: 0.60, alpha: 1) : UIColor(red: 0.471, green: 0.443, blue: 0.424, alpha: 1) } // #78716C

    var terracotta: UIColor { laToi ? UIColor(red: 0.88, green: 0.36, blue: 0.28, alpha: 1) : UIColor(red: 0.722, green: 0.231, blue: 0.169, alpha: 1) } // #B83B2B
    var terracottaSoft: UIColor { laToi ? UIColor(red: 0.88, green: 0.36, blue: 0.28, alpha: 0.16) : UIColor(red: 0.992, green: 0.949, blue: 0.941, alpha: 1) } // #FDF2F0
    var terracottaBorder: UIColor { laToi ? UIColor(red: 0.88, green: 0.36, blue: 0.28, alpha: 0.34) : UIColor(red: 0.961, green: 0.835, blue: 0.816, alpha: 1) } // #F5D5D0

    var amberGold: UIColor { laToi ? UIColor(red: 0.90, green: 0.67, blue: 0.24, alpha: 1) : UIColor(red: 0.776, green: 0.545, blue: 0.173, alpha: 1) } // #C68B2C
    var amberSoft: UIColor { laToi ? UIColor(red: 0.90, green: 0.67, blue: 0.24, alpha: 0.15) : UIColor(red: 0.992, green: 0.973, blue: 0.925, alpha: 1) } // #FDF8EC
    var amberBorder: UIColor { laToi ? UIColor(red: 0.90, green: 0.67, blue: 0.24, alpha: 0.32) : UIColor(red: 0.953, green: 0.890, blue: 0.745, alpha: 1) } // #F3E3BE

    var emerald: UIColor { laToi ? UIColor(red: 0.20, green: 0.83, blue: 0.60, alpha: 1) : UIColor(red: 0.016, green: 0.471, blue: 0.341, alpha: 1) } // #047857

    var hopKetQuaBg: UIColor { laToi ? UIColor(red: 0.15, green: 0.13, blue: 0.11, alpha: 1) : UIColor(red: 0.980, green: 0.965, blue: 0.941, alpha: 1) } // #FAF6F0
    var hopKetQuaBorder: UIColor { laToi ? UIColor(red: 0.23, green: 0.20, blue: 0.17, alpha: 1) : UIColor(red: 0.937, green: 0.902, blue: 0.855, alpha: 1) } // #EFE6DA

    var heroGradColors: [CGColor] {
        if laToi {
            return [
                UIColor(red: 0.15, green: 0.125, blue: 0.105, alpha: 1).cgColor,
                UIColor(red: 0.125, green: 0.105, blue: 0.09, alpha: 1).cgColor,
                UIColor(red: 0.175, green: 0.13, blue: 0.095, alpha: 1).cgColor
            ]
        } else {
            return [
                UIColor(red: 1.0, green: 0.992, blue: 0.976, alpha: 1).cgColor,
                UIColor(red: 1.0, green: 0.976, blue: 0.949, alpha: 1).cgColor,
                UIColor(red: 0.984, green: 0.941, blue: 0.894, alpha: 1).cgColor
            ]
        }
    }

    var heroBorder: UIColor {
        laToi ? UIColor(red: 0.25, green: 0.20, blue: 0.16, alpha: 1) : UIColor(red: 0.937, green: 0.890, blue: 0.831, alpha: 1) // #EFE3D4
    }

    var pillTrackBg: UIColor {
        laToi ? UIColor(red: 0.16, green: 0.145, blue: 0.13, alpha: 1) : UIColor(red: 0.945, green: 0.933, blue: 0.914, alpha: 1)
    }

    func styleLoai(_ loai: LoaiSuKienNam) -> (icon: String, text: UIColor, bg: UIColor, border: UIColor) {
        switch loai {
        case .ngayGio:
            return ("flame.fill", terracotta, terracottaSoft, terracottaBorder)
        case .sinhNhat:
            let text = laToi ? UIColor(red: 0.96, green: 0.45, blue: 0.62, alpha: 1) : UIColor(red: 0.745, green: 0.204, blue: 0.400, alpha: 1)
            let bg = laToi ? text.withAlphaComponent(0.16) : UIColor(red: 0.992, green: 0.949, blue: 0.965, alpha: 1)
            let bd = laToi ? text.withAlphaComponent(0.32) : UIColor(red: 0.965, green: 0.835, blue: 0.886, alpha: 1)
            return ("birthday.cake.fill", text, bg, bd)
        case .kyNiem:
            return ("heart.fill", amberGold, amberSoft, amberBorder)
        case .khac:
            let text = laToi ? UIColor(red: 0.42, green: 0.68, blue: 0.98, alpha: 1) : UIColor(red: 0.173, green: 0.392, blue: 0.690, alpha: 1)
            let bg = laToi ? text.withAlphaComponent(0.16) : UIColor(red: 0.937, green: 0.961, blue: 0.988, alpha: 1)
            let bd = laToi ? text.withAlphaComponent(0.32) : UIColor(red: 0.835, green: 0.894, blue: 0.969, alpha: 1)
            return ("pin.fill", text, bg, bd)
        }
    }

    static var hienTai: MauNgayGio {
        MauNgayGio(laToi: KhoDuLieu.dungChung.caiDat.giaoDienToi)
    }
}

// MARK: - View thẻ Hero có Gradient ấm

private final class TheHeroGradient: UIView {
    private let lopGrad = CAGradientLayer()

    override init(frame: CGRect) {
        super.init(frame: frame)
        lopGrad.startPoint = CGPoint(x: 0.0, y: 0.0)
        lopGrad.endPoint = CGPoint(x: 1.0, y: 1.0)
        layer.insertSublayer(lopGrad, at: 0)
        layer.cornerRadius = 24
        layer.cornerCurve = .continuous
        layer.borderWidth = 1
        clipsToBounds = true
    }

    required init?(coder: NSCoder) {
        fatalError("Khong ho tro coder")
    }

    func apDung(_ mau: MauNgayGio) {
        lopGrad.colors = mau.heroGradColors
        layer.borderColor = mau.heroBorder.cgColor
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        lopGrad.frame = bounds
    }
}

// MARK: - Nút Tab lọc dạng Pill kèm số đếm

private final class NutLocPill: UIControl {
    private let nhanTen = UILabel()
    private let khungDem = UIView()
    private let nhanDem = UILabel()

    var dangChon: Bool = false {
        didSet { capNhatMau() }
    }

    init(ten: String) {
        super.init(frame: .zero)
        layer.cornerRadius = 18
        layer.cornerCurve = .continuous
        layer.borderWidth = 1

        nhanTen.text = ten
        nhanTen.font = .systemFont(ofSize: 13, weight: .semibold)
        nhanTen.translatesAutoresizingMaskIntoConstraints = false

        khungDem.layer.cornerRadius = 9
        khungDem.isUserInteractionEnabled = false
        khungDem.translatesAutoresizingMaskIntoConstraints = false

        nhanDem.font = .systemFont(ofSize: 11, weight: .bold)
        nhanDem.textAlignment = .center
        nhanDem.translatesAutoresizingMaskIntoConstraints = false
        khungDem.addSubview(nhanDem)

        let hang = UIStackView(arrangedSubviews: [nhanTen, khungDem])
        hang.axis = .horizontal
        hang.spacing = 6
        hang.alignment = .center
        hang.isUserInteractionEnabled = false
        hang.translatesAutoresizingMaskIntoConstraints = false
        addSubview(hang)

        NSLayoutConstraint.activate([
            nhanDem.topAnchor.constraint(equalTo: khungDem.topAnchor, constant: 2),
            nhanDem.bottomAnchor.constraint(equalTo: khungDem.bottomAnchor, constant: -2),
            nhanDem.leadingAnchor.constraint(equalTo: khungDem.leadingAnchor, constant: 6),
            nhanDem.trailingAnchor.constraint(equalTo: khungDem.trailingAnchor, constant: -6),
            khungDem.widthAnchor.constraint(greaterThanOrEqualToConstant: 20),

            hang.topAnchor.constraint(equalTo: topAnchor, constant: 7),
            hang.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -7),
            hang.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 13),
            hang.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -11)
        ])

        capNhatMau()
    }

    required init?(coder: NSCoder) {
        fatalError("Khong ho tro coder")
    }

    func datSoLuong(_ n: Int) {
        nhanDem.text = "\(n)"
        capNhatMau()
    }

    func capNhatMau() {
        let mau = MauNgayGio.hienTai
        if dangChon {
            backgroundColor = mau.laToi ? mau.terracotta : mau.chuChinh
            layer.borderColor = UIColor.clear.cgColor
            nhanTen.textColor = .white
            khungDem.backgroundColor = UIColor.white.withAlphaComponent(0.22)
            nhanDem.textColor = .white
        } else {
            backgroundColor = mau.nenThe
            layer.borderColor = mau.vien.cgColor
            nhanTen.textColor = mau.chuPhu
            khungDem.backgroundColor = mau.nenTrang
            nhanDem.textColor = mau.chuPhu
        }
    }
}

// MARK: - Ô hiển thị từng Ngày giỗ / Sự kiện trong năm (Card bo tròn 24pt + Chip phân loại)

private final class OSuKienNam: UITableViewCell {
    static let ma = "OSuKienNam"

    private let theNen = UIView()
    private let huyHieuConLai = UIView()
    private let nhanSoNgay = UILabel()
    private let nhanDonVi = UILabel()

    private let nhanTen = UILabel()
    private let chipLoai = UIView()
    private let iconChip = UIImageView()
    private let nhanChip = UILabel()

    private let iconAm = UIImageView()
    private let nhanAm = UILabel()

    private let iconDuong = UIImageView()
    private let nhanDuong = UILabel()

    private let iconNhac = UIImageView()
    private let nhanNhac = UILabel()

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        selectionStyle = .none
        backgroundColor = .clear
        contentView.backgroundColor = .clear

        theNen.layer.cornerRadius = 22
        theNen.layer.cornerCurve = .continuous
        theNen.layer.borderWidth = 1
        theNen.layer.shadowColor = UIColor.black.cgColor
        theNen.layer.shadowOpacity = 0.045
        theNen.layer.shadowRadius = 10
        theNen.layer.shadowOffset = CGSize(width: 0, height: 3)
        theNen.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(theNen)

        huyHieuConLai.layer.cornerRadius = 16
        huyHieuConLai.layer.cornerCurve = .continuous
        huyHieuConLai.layer.borderWidth = 1
        huyHieuConLai.translatesAutoresizingMaskIntoConstraints = false
        theNen.addSubview(huyHieuConLai)

        nhanSoNgay.font = .systemFont(ofSize: 21, weight: .bold)
        nhanSoNgay.textAlignment = .center
        nhanSoNgay.adjustsFontSizeToFitWidth = true
        nhanSoNgay.minimumScaleFactor = 0.7

        nhanDonVi.font = .systemFont(ofSize: 10, weight: .semibold)
        nhanDonVi.textAlignment = .center

        let cotHuyHieu = UIStackView(arrangedSubviews: [nhanSoNgay, nhanDonVi])
        cotHuyHieu.axis = .vertical
        cotHuyHieu.spacing = 2
        cotHuyHieu.translatesAutoresizingMaskIntoConstraints = false
        huyHieuConLai.addSubview(cotHuyHieu)

        // Hàng 1: Tên + Chip phân loại
        nhanTen.font = .systemFont(ofSize: 15.5, weight: .bold)
        nhanTen.numberOfLines = 1
        nhanTen.lineBreakMode = .byTruncatingTail
        nhanTen.setContentCompressionResistancePriority(.defaultLow, for: .horizontal)

        chipLoai.layer.cornerRadius = 10
        chipLoai.translatesAutoresizingMaskIntoConstraints = false
        chipLoai.setContentCompressionResistancePriority(.required, for: .horizontal)
        chipLoai.setContentHuggingPriority(.required, for: .horizontal)

        iconChip.contentMode = .scaleAspectFit
        iconChip.translatesAutoresizingMaskIntoConstraints = false

        nhanChip.font = .systemFont(ofSize: 10.5, weight: .semibold)
        nhanChip.translatesAutoresizingMaskIntoConstraints = false

        let hangChip = UIStackView(arrangedSubviews: [iconChip, nhanChip])
        hangChip.axis = .horizontal
        hangChip.spacing = 4
        hangChip.alignment = .center
        hangChip.translatesAutoresizingMaskIntoConstraints = false
        chipLoai.addSubview(hangChip)

        NSLayoutConstraint.activate([
            iconChip.widthAnchor.constraint(equalToConstant: 11),
            iconChip.heightAnchor.constraint(equalToConstant: 11),
            hangChip.topAnchor.constraint(equalTo: chipLoai.topAnchor, constant: 3.5),
            hangChip.bottomAnchor.constraint(equalTo: chipLoai.bottomAnchor, constant: -3.5),
            hangChip.leadingAnchor.constraint(equalTo: chipLoai.leadingAnchor, constant: 7),
            hangChip.trailingAnchor.constraint(equalTo: chipLoai.trailingAnchor, constant: -7)
        ])

        let hangTieuDe = UIStackView(arrangedSubviews: [nhanTen, chipLoai])
        hangTieuDe.axis = .horizontal
        hangTieuDe.spacing = 8
        hangTieuDe.alignment = .center

        // Hàng 2: Âm lịch
        let hangAm = taoHangIcon(icon: iconAm, label: nhanAm, symbol: "moon.fill", font: .systemFont(ofSize: 13, weight: .semibold))
        // Hàng 3: Dương lịch
        let hangDuong = taoHangIcon(icon: iconDuong, label: nhanDuong, symbol: "sun.max.fill", font: .systemFont(ofSize: 12.5, weight: .regular))
        // Hàng 4: Nhắc nhở & lặp lại
        let hangNhac = taoHangIcon(icon: iconNhac, label: nhanNhac, symbol: "repeat", font: .systemFont(ofSize: 11.5, weight: .medium))

        let cotPhai = UIStackView(arrangedSubviews: [hangTieuDe, hangAm, hangDuong, hangNhac])
        cotPhai.axis = .vertical
        cotPhai.spacing = 4.5
        cotPhai.translatesAutoresizingMaskIntoConstraints = false
        theNen.addSubview(cotPhai)

        NSLayoutConstraint.activate([
            theNen.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 5),
            theNen.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -5),
            theNen.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 14),
            theNen.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -14),

            huyHieuConLai.leadingAnchor.constraint(equalTo: theNen.leadingAnchor, constant: 12),
            huyHieuConLai.centerYAnchor.constraint(equalTo: theNen.centerYAnchor),
            huyHieuConLai.widthAnchor.constraint(equalToConstant: 66),
            huyHieuConLai.heightAnchor.constraint(equalToConstant: 74),

            cotHuyHieu.centerXAnchor.constraint(equalTo: huyHieuConLai.centerXAnchor),
            cotHuyHieu.centerYAnchor.constraint(equalTo: huyHieuConLai.centerYAnchor),
            cotHuyHieu.leadingAnchor.constraint(greaterThanOrEqualTo: huyHieuConLai.leadingAnchor, constant: 4),
            cotHuyHieu.trailingAnchor.constraint(lessThanOrEqualTo: huyHieuConLai.trailingAnchor, constant: -4),

            cotPhai.topAnchor.constraint(equalTo: theNen.topAnchor, constant: 12),
            cotPhai.bottomAnchor.constraint(equalTo: theNen.bottomAnchor, constant: -12),
            cotPhai.leadingAnchor.constraint(equalTo: huyHieuConLai.trailingAnchor, constant: 13),
            cotPhai.trailingAnchor.constraint(equalTo: theNen.trailingAnchor, constant: -13),

            theNen.heightAnchor.constraint(greaterThanOrEqualToConstant: 96)
        ])
    }

    required init?(coder: NSCoder) {
        fatalError("Khong ho tro coder")
    }

    private func taoHangIcon(icon: UIImageView, label: UILabel, symbol: String, font: UIFont) -> UIStackView {
        icon.image = UIImage(systemName: symbol)
        icon.contentMode = .scaleAspectFit
        icon.translatesAutoresizingMaskIntoConstraints = false
        icon.widthAnchor.constraint(equalToConstant: 13).isActive = true
        icon.heightAnchor.constraint(equalToConstant: 13).isActive = true

        label.font = font
        label.numberOfLines = 1
        label.lineBreakMode = .byTruncatingTail

        let st = UIStackView(arrangedSubviews: [icon, label])
        st.axis = .horizontal
        st.spacing = 6
        st.alignment = .center
        return st
    }

    func cauHinh(suKien: SuKienNam, ketQua: (ngayDuong: Date, ngayAm: NgayAmLich, soNgayConLai: Int, daDieuChinhNgay: Bool)?) {
        let mau = MauNgayGio.hienTai
        let stLoai = mau.styleLoai(suKien.loaiSuKien)

        theNen.backgroundColor = mau.nenThe
        theNen.layer.borderColor = mau.vien.cgColor
        theNen.layer.shadowOpacity = mau.laToi ? 0.0 : 0.05

        nhanTen.text = suKien.tenSuKien
        nhanTen.textColor = mau.chuChinh

        chipLoai.backgroundColor = stLoai.bg
        iconChip.image = UIImage(systemName: stLoai.icon)
        iconChip.tintColor = stLoai.text
        nhanChip.text = suKien.loaiSuKien.tenHienThi
        nhanChip.textColor = stLoai.text

        huyHieuConLai.backgroundColor = stLoai.bg
        huyHieuConLai.layer.borderColor = stLoai.border.cgColor
        nhanSoNgay.textColor = stLoai.text
        nhanDonVi.textColor = stLoai.text.withAlphaComponent(0.85)

        if let kq = ketQua {
            let soNgay = kq.soNgayConLai
            if soNgay < 0 {
                nhanSoNgay.text = "\(-soNgay)"
                nhanDonVi.text = "ngày trước"
            } else if soNgay == 0 {
                nhanSoNgay.text = "Hôm"
                nhanDonVi.text = "nay!"
            } else {
                nhanSoNgay.text = "\(soNgay)"
                nhanDonVi.text = "ngày nữa"
            }

            let thu = TienIchLich.thuVietNam(kq.ngayDuong)
            let chuoiDuong = TienIchLich.dinhDangNgayViet.string(from: kq.ngayDuong)
            let amHienThi = suKien.laAmLich ? suKien.chuoiNgayGoc : kq.ngayAm.chuoiDayDu
            let luuY29 = kq.daDieuChinhNgay ? " (tháng thiếu)" : ""

            nhanAm.text = "Âm lịch: \(amHienThi)\(luuY29)"
            nhanAm.textColor = mau.terracotta
            iconAm.tintColor = mau.terracotta

            nhanDuong.text = "Dương lịch: \(thu), \(chuoiDuong)"
            nhanDuong.textColor = mau.chuChinh.withAlphaComponent(0.85)
            iconDuong.tintColor = mau.amberGold
        } else {
            nhanSoNgay.text = "--"
            nhanDonVi.text = ""
            nhanAm.text = "Âm lịch: \(suKien.chuoiNgayGoc)"
            nhanAm.textColor = mau.terracotta
            iconAm.tintColor = mau.terracotta
            nhanDuong.text = "Không xác định được ngày dương"
            nhanDuong.textColor = mau.chuPhu
            iconDuong.tintColor = mau.chuPhu
        }

        let lapChu = suKien.lapHangNam ? "Lặp hàng năm" : "Một lần"
        let dangBatNhac = suKien.batNhacNho && KhoDuLieu.dungChung.caiDat.batThongBaoSuKienNam
        iconNhac.image = UIImage(systemName: suKien.lapHangNam ? "repeat" : "bell.fill")
        if dangBatNhac {
            nhanNhac.text = "Báo đầu tháng & trước 2 ngày • \(lapChu)"
            nhanNhac.textColor = mau.emerald
            iconNhac.tintColor = mau.emerald
        } else {
            nhanNhac.text = "Tắt nhắc nhở • \(lapChu)"
            nhanNhac.textColor = mau.chuPhu
            iconNhac.tintColor = mau.chuPhu
        }
    }
}

// MARK: - Màn hình chính Tab Ngày Giỗ & Sự Kiện (Giao diện hiện đại)

final class ManHinhNgayGioSuKien: UIViewController, UITableViewDataSource, UITableViewDelegate {
    private let bang = UITableView(frame: .zero, style: .plain)

    // Header của TableView
    private let khungHeader = UIView()
    private let nganHeader = UIStackView()

    // 1. Hero Card "Hôm nay"
    private let theHomNay = TheHeroGradient()
    private let khungIconMatTroi = UIView()
    private let iconMatTroi = UIImageView()
    private let nhanDuongHomNay = UILabel()
    private let khungIconMatTrang = UIView()
    private let iconMatTrang = UIImageView()
    private let nhanTieuDeAm = UILabel()
    private let nhanAmHomNay = UILabel()
    private let chipCanChi = UILabel()
    private let vachHero = UIView()
    private let iconThongKe = UIImageView()
    private let nhanThongKeThang = UILabel()
    private let iconGioBao = UIImageView()
    private let nhanGioBao = UILabel()

    // 2. Card Đổi ngày Âm ↔ Dương (Accordion)
    private let theDoiNgay = UIView()
    private let nutTieuDeDoiNgay = UIControl()
    private let khungIconDoi = UIView()
    private let iconDoi = UIImageView()
    private let nhanTieuDeDoi = UILabel()
    private let iconMuiTenDoi = UIImageView()
    private let khungNoiDungDoiNgay = UIStackView()

    private let thanhChuyenChieu = UIView()
    private let nutDuongSangAm = UIButton(type: .system)
    private let nutAmSangDuong = UIButton(type: .system)
    private var laChieuDuongSangAm: Bool = true

    private let nhomNhapDuong = UIStackView()
    private let nhanChonDuong = UILabel()
    private let chonNgayDuong = UIDatePicker()

    private let nhomNhapAm = UIStackView()
    private let oNgayAm = UITextField()
    private let oThangAm = UITextField()
    private let oNamAm = UITextField()
    private let congTacNhuan = UISwitch()
    private let nhanNhuanLabel = UILabel()
    private let nhanGoiYNhuan = UILabel()

    private let khungKetQuaDoi = UIView()
    private let iconKetQuaDoi = UIImageView()
    private let nhanKetQuaChinh = UILabel()
    private let nhanKetQuaPhu = UILabel()
    private let nutTaoTuDoiNgay = UIButton(type: .system)

    // 3. Thanh Filter Pill có số đếm
    private let cuonBoLoc = UIScrollView()
    private let hangBoLoc = UIStackView()
    private let nutLocTatCa = NutLocPill(ten: "Tất cả")
    private let nutLocThangNay = NutLocPill(ten: "Tháng này")
    private let nutLocNgayGio = NutLocPill(ten: "Ngày giỗ")
    private let nutLocSuKien = NutLocPill(ten: "Sự kiện")
    private var chiSoBoLoc: Int = 0

    // Empty State
    private let khungTrong = UIView()
    private let nhanTrongChinh = UILabel()
    private let nhanTrongPhu = UILabel()

    // Nút chuông trên NavBar (có chấm đỏ)
    private let chamThongBaoNav = UIView()
    private let nutThemTronNav = UIButton(type: .system)

    private var dangMoDoiNgay: Bool = true
    private var danhSachHienThi: [(suKien: SuKienNam, ketQua: (ngayDuong: Date, ngayAm: NgayAmLich, soNgayConLai: Int, daDieuChinhNgay: Bool)?)] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        navigationItem.title = "Ngày Giỗ & Sự Kiện"
        taoNutThanhDieuHuong()
        taoGiaoDien()
        napGiaTriMacDinhDoiNgay()
        capNhatToanBo()

        let chamAnBanPhim = UITapGestureRecognizer(target: self, action: #selector(anBanPhim))
        chamAnBanPhim.cancelsTouchesInView = false
        view.addGestureRecognizer(chamAnBanPhim)

        NotificationCenter.default.addObserver(self, selector: #selector(capNhatToanBo), name: .caiDatThayDoi, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(capNhatToanBo), name: .duLieuDongBoXong, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(capNhatToanBo), name: .suKienNamCapNhat, object: nil)
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        capNhatToanBo()
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        capNhatChieuCaoHeader()
    }

    deinit {
        NotificationCenter.default.removeObserver(self)
    }

    @objc private func anBanPhim() {
        view.endEditing(true)
    }

    // MARK: - Thanh điều hướng (Nút Chuông + Nút Tròn Terracotta +)

    private func taoNutThanhDieuHuong() {
        let khungChuong = UIView(frame: CGRect(x: 0, y: 0, width: 34, height: 34))
        let nutChuong = UIButton(type: .system)
        nutChuong.frame = khungChuong.bounds
        nutChuong.setImage(UIImage(systemName: "bell", withConfiguration: UIImage.SymbolConfiguration(pointSize: 17, weight: .medium)), for: .normal)
        nutChuong.addTarget(self, action: #selector(bamTuyChonThongBao), for: .touchUpInside)
        khungChuong.addSubview(nutChuong)

        chamThongBaoNav.frame = CGRect(x: 21, y: 6, width: 7, height: 7)
        chamThongBaoNav.layer.cornerRadius = 3.5
        chamThongBaoNav.isUserInteractionEnabled = false
        khungChuong.addSubview(chamThongBaoNav)

        nutThemTronNav.frame = CGRect(x: 0, y: 0, width: 32, height: 32)
        nutThemTronNav.setImage(UIImage(systemName: "plus", withConfiguration: UIImage.SymbolConfiguration(pointSize: 15, weight: .bold)), for: .normal)
        nutThemTronNav.tintColor = .white
        nutThemTronNav.layer.cornerRadius = 16
        nutThemTronNav.addTarget(self, action: #selector(bamThemMoi), for: .touchUpInside)

        navigationItem.rightBarButtonItems = [
            UIBarButtonItem(customView: nutThemTronNav),
            UIBarButtonItem(customView: khungChuong)
        ]
    }

    // MARK: - Khởi tạo giao diện

    private func taoGiaoDien() {
        bang.dataSource = self
        bang.delegate = self
        bang.backgroundColor = .clear
        bang.separatorStyle = .none
        bang.keyboardDismissMode = .onDrag
        bang.register(OSuKienNam.self, forCellReuseIdentifier: OSuKienNam.ma)
        bang.contentInset = UIEdgeInsets(top: 0, left: 0, bottom: 32, right: 0)
        bang.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(bang)

        NSLayoutConstraint.activate([
            bang.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            bang.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            bang.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            bang.trailingAnchor.constraint(equalTo: view.trailingAnchor)
        ])

        nganHeader.axis = .vertical
        nganHeader.spacing = 12
        nganHeader.translatesAutoresizingMaskIntoConstraints = false
        khungHeader.addSubview(nganHeader)

        NSLayoutConstraint.activate([
            nganHeader.topAnchor.constraint(equalTo: khungHeader.topAnchor, constant: 12),
            nganHeader.bottomAnchor.constraint(equalTo: khungHeader.bottomAnchor, constant: -8),
            nganHeader.leadingAnchor.constraint(equalTo: khungHeader.leadingAnchor, constant: 14),
            nganHeader.trailingAnchor.constraint(equalTo: khungHeader.trailingAnchor, constant: -14)
        ])

        taoTheHomNay()
        taoTheDoiNgay()
        taoThanhBoLoc()
        taoKhungTrong()

        nganHeader.addArrangedSubview(theHomNay)
        nganHeader.addArrangedSubview(theDoiNgay)
        nganHeader.addArrangedSubview(cuonBoLoc)

        bang.tableHeaderView = khungHeader
    }

    private func taoTheHomNay() {
        // Hàng 1: Mặt trời + Ngày dương
        khungIconMatTroi.layer.cornerRadius = 14
        khungIconMatTroi.translatesAutoresizingMaskIntoConstraints = false
        iconMatTroi.image = UIImage(systemName: "sun.max.fill")
        iconMatTroi.contentMode = .scaleAspectFit
        iconMatTroi.translatesAutoresizingMaskIntoConstraints = false
        khungIconMatTroi.addSubview(iconMatTroi)

        NSLayoutConstraint.activate([
            khungIconMatTroi.widthAnchor.constraint(equalToConstant: 28),
            khungIconMatTroi.heightAnchor.constraint(equalToConstant: 28),
            iconMatTroi.centerXAnchor.constraint(equalTo: khungIconMatTroi.centerXAnchor),
            iconMatTroi.centerYAnchor.constraint(equalTo: khungIconMatTroi.centerYAnchor),
            iconMatTroi.widthAnchor.constraint(equalToConstant: 15),
            iconMatTroi.heightAnchor.constraint(equalToConstant: 15)
        ])

        nhanDuongHomNay.font = .systemFont(ofSize: 13.5, weight: .medium)
        nhanDuongHomNay.numberOfLines = 1

        let hangDuong = UIStackView(arrangedSubviews: [khungIconMatTroi, nhanDuongHomNay])
        hangDuong.axis = .horizontal
        hangDuong.spacing = 8
        hangDuong.alignment = .center

        // Hàng 2: Mặt trăng + Âm lịch nổi bật + Pill Can Chi
        khungIconMatTrang.layer.cornerRadius = 11
        khungIconMatTrang.translatesAutoresizingMaskIntoConstraints = false
        iconMatTrang.image = UIImage(systemName: "moon.fill")
        iconMatTrang.contentMode = .scaleAspectFit
        iconMatTrang.translatesAutoresizingMaskIntoConstraints = false
        khungIconMatTrang.addSubview(iconMatTrang)

        NSLayoutConstraint.activate([
            khungIconMatTrang.widthAnchor.constraint(equalToConstant: 36),
            khungIconMatTrang.heightAnchor.constraint(equalToConstant: 36),
            iconMatTrang.centerXAnchor.constraint(equalTo: khungIconMatTrang.centerXAnchor),
            iconMatTrang.centerYAnchor.constraint(equalTo: khungIconMatTrang.centerYAnchor),
            iconMatTrang.widthAnchor.constraint(equalToConstant: 18),
            iconMatTrang.heightAnchor.constraint(equalToConstant: 18)
        ])

        nhanTieuDeAm.text = "ÂM LỊCH HÔM NAY"
        nhanTieuDeAm.font = .systemFont(ofSize: 10.5, weight: .bold)

        nhanAmHomNay.font = .systemFont(ofSize: 19, weight: .bold)

        let cotAm = UIStackView(arrangedSubviews: [nhanTieuDeAm, nhanAmHomNay])
        cotAm.axis = .vertical
        cotAm.spacing = 1

        let nhomAmTrai = UIStackView(arrangedSubviews: [khungIconMatTrang, cotAm])
        nhomAmTrai.axis = .horizontal
        nhomAmTrai.spacing = 10
        nhomAmTrai.alignment = .center

        chipCanChi.font = .systemFont(ofSize: 12, weight: .semibold)
        chipCanChi.textAlignment = .center
        chipCanChi.layer.cornerRadius = 13
        chipCanChi.layer.borderWidth = 1
        chipCanChi.clipsToBounds = true
        chipCanChi.setContentHuggingPriority(.required, for: .horizontal)
        chipCanChi.setContentCompressionResistancePriority(.required, for: .horizontal)
        chipCanChi.heightAnchor.constraint(equalToConstant: 26).isActive = true

        let hangAm = UIStackView(arrangedSubviews: [nhomAmTrai, chipCanChi])
        hangAm.axis = .horizontal
        hangAm.spacing = 8
        hangAm.alignment = .center
        hangAm.distribution = .equalSpacing

        // Vạch ngăn
        vachHero.heightAnchor.constraint(equalToConstant: 1).isActive = true

        // Hàng thông tin đáy
        let hangTK = taoHangMetaHero(icon: iconThongKe, label: nhanThongKeThang, symbol: "calendar")
        let hangGB = taoHangMetaHero(icon: iconGioBao, label: nhanGioBao, symbol: "bell.badge")

        let st = UIStackView(arrangedSubviews: [hangDuong, hangAm, vachHero, hangTK, hangGB])
        st.axis = .vertical
        st.spacing = 10
        st.setCustomSpacing(6, after: hangTK)
        st.translatesAutoresizingMaskIntoConstraints = false
        theHomNay.addSubview(st)

        NSLayoutConstraint.activate([
            st.topAnchor.constraint(equalTo: theHomNay.topAnchor, constant: 15),
            st.bottomAnchor.constraint(equalTo: theHomNay.bottomAnchor, constant: -14),
            st.leadingAnchor.constraint(equalTo: theHomNay.leadingAnchor, constant: 15),
            st.trailingAnchor.constraint(equalTo: theHomNay.trailingAnchor, constant: -15)
        ])
    }

    private func taoHangMetaHero(icon: UIImageView, label: UILabel, symbol: String) -> UIStackView {
        icon.image = UIImage(systemName: symbol)
        icon.contentMode = .scaleAspectFit
        icon.translatesAutoresizingMaskIntoConstraints = false
        icon.widthAnchor.constraint(equalToConstant: 14).isActive = true
        icon.heightAnchor.constraint(equalToConstant: 14).isActive = true

        label.font = .systemFont(ofSize: 12.5, weight: .medium)
        label.numberOfLines = 1

        let h = UIStackView(arrangedSubviews: [icon, label])
        h.axis = .horizontal
        h.spacing = 7
        h.alignment = .center
        return h
    }

    private func taoTheDoiNgay() {
        theDoiNgay.layer.cornerRadius = 24
        theDoiNgay.layer.cornerCurve = .continuous
        theDoiNgay.layer.borderWidth = 1

        // Accordion Header
        nutTieuDeDoiNgay.addTarget(self, action: #selector(bamThuGonDoiNgay), for: .touchUpInside)

        khungIconDoi.layer.cornerRadius = 11
        khungIconDoi.layer.borderWidth = 1
        khungIconDoi.isUserInteractionEnabled = false
        khungIconDoi.translatesAutoresizingMaskIntoConstraints = false

        iconDoi.image = UIImage(systemName: "arrow.left.arrow.right")
        iconDoi.contentMode = .scaleAspectFit
        iconDoi.translatesAutoresizingMaskIntoConstraints = false
        khungIconDoi.addSubview(iconDoi)

        NSLayoutConstraint.activate([
            khungIconDoi.widthAnchor.constraint(equalToConstant: 32),
            khungIconDoi.heightAnchor.constraint(equalToConstant: 32),
            iconDoi.centerXAnchor.constraint(equalTo: khungIconDoi.centerXAnchor),
            iconDoi.centerYAnchor.constraint(equalTo: khungIconDoi.centerYAnchor),
            iconDoi.widthAnchor.constraint(equalToConstant: 15),
            iconDoi.heightAnchor.constraint(equalToConstant: 15)
        ])

        nhanTieuDeDoi.text = "Đổi ngày Âm ↔ Dương"
        nhanTieuDeDoi.font = .systemFont(ofSize: 15, weight: .bold)

        iconMuiTenDoi.image = UIImage(systemName: "chevron.down", withConfiguration: UIImage.SymbolConfiguration(pointSize: 13, weight: .semibold))
        iconMuiTenDoi.contentMode = .scaleAspectFit

        let hangHeaderTrai = UIStackView(arrangedSubviews: [khungIconDoi, nhanTieuDeDoi])
        hangHeaderTrai.axis = .horizontal
        hangHeaderTrai.spacing = 10
        hangHeaderTrai.alignment = .center
        hangHeaderTrai.isUserInteractionEnabled = false

        let hangHeaderDoi = UIStackView(arrangedSubviews: [hangHeaderTrai, iconMuiTenDoi])
        hangHeaderDoi.axis = .horizontal
        hangHeaderDoi.alignment = .center
        hangHeaderDoi.distribution = .equalSpacing
        hangHeaderDoi.isUserInteractionEnabled = false
        hangHeaderDoi.translatesAutoresizingMaskIntoConstraints = false
        nutTieuDeDoiNgay.addSubview(hangHeaderDoi)

        NSLayoutConstraint.activate([
            hangHeaderDoi.topAnchor.constraint(equalTo: nutTieuDeDoiNgay.topAnchor, constant: 2),
            hangHeaderDoi.bottomAnchor.constraint(equalTo: nutTieuDeDoiNgay.bottomAnchor, constant: -2),
            hangHeaderDoi.leadingAnchor.constraint(equalTo: nutTieuDeDoiNgay.leadingAnchor),
            hangHeaderDoi.trailingAnchor.constraint(equalTo: nutTieuDeDoiNgay.trailingAnchor)
        ])

        // Body
        khungNoiDungDoiNgay.axis = .vertical
        khungNoiDungDoiNgay.spacing = 12

        // Pill Segmented Control (Dương -> Âm | Âm -> Dương)
        thanhChuyenChieu.layer.cornerRadius = 15
        thanhChuyenChieu.layer.borderWidth = 1
        thanhChuyenChieu.translatesAutoresizingMaskIntoConstraints = false

        func setupNutChieu(_ b: UIButton, title: String, symbol: String) {
            var cfg = UIButton.Configuration.plain()
            cfg.title = title
            cfg.image = UIImage(systemName: symbol, withConfiguration: UIImage.SymbolConfiguration(pointSize: 12, weight: .semibold))
            cfg.imagePadding = 6
            cfg.titleTextAttributesTransformer = UIConfigurationTextAttributesTransformer { incoming in
                var out = incoming
                out.font = UIFont.systemFont(ofSize: 13, weight: .semibold)
                return out
            }
            b.configuration = cfg
            b.layer.cornerRadius = 12
            b.heightAnchor.constraint(equalToConstant: 36).isActive = true
        }

        setupNutChieu(nutDuongSangAm, title: "Dương → Âm", symbol: "sun.max.fill")
        setupNutChieu(nutAmSangDuong, title: "Âm → Dương", symbol: "moon.fill")
        nutDuongSangAm.addTarget(self, action: #selector(chonDuongSangAm), for: .touchUpInside)
        nutAmSangDuong.addTarget(self, action: #selector(chonAmSangDuong), for: .touchUpInside)

        let hangChieu = UIStackView(arrangedSubviews: [nutDuongSangAm, nutAmSangDuong])
        hangChieu.axis = .horizontal
        hangChieu.distribution = .fillEqually
        hangChieu.spacing = 4
        hangChieu.translatesAutoresizingMaskIntoConstraints = false
        thanhChuyenChieu.addSubview(hangChieu)

        NSLayoutConstraint.activate([
            hangChieu.topAnchor.constraint(equalTo: thanhChuyenChieu.topAnchor, constant: 4),
            hangChieu.bottomAnchor.constraint(equalTo: thanhChuyenChieu.bottomAnchor, constant: -4),
            hangChieu.leadingAnchor.constraint(equalTo: thanhChuyenChieu.leadingAnchor, constant: 4),
            hangChieu.trailingAnchor.constraint(equalTo: thanhChuyenChieu.trailingAnchor, constant: -4)
        ])

        // Nhóm Dương -> Âm
        nhanChonDuong.text = "Chọn ngày Dương:"
        nhanChonDuong.font = .systemFont(ofSize: 13.5, weight: .medium)

        chonNgayDuong.datePickerMode = .date
        chonNgayDuong.preferredDatePickerStyle = .compact
        chonNgayDuong.locale = Locale(identifier: "vi_VN")
        chonNgayDuong.calendar = TienIchLich.lich
        chonNgayDuong.addTarget(self, action: #selector(capNhatKetQuaDoiNgay), for: .valueChanged)

        nhomNhapDuong.axis = .horizontal
        nhomNhapDuong.distribution = .equalSpacing
        nhomNhapDuong.alignment = .center
        nhomNhapDuong.addArrangedSubview(nhanChonDuong)
        nhomNhapDuong.addArrangedSubview(chonNgayDuong)

        // Nhóm Âm -> Dương
        nhomNhapAm.axis = .vertical
        nhomNhapAm.spacing = 8

        let thanhDone = UIToolbar()
        thanhDone.sizeToFit()
        thanhDone.items = [
            UIBarButtonItem(barButtonSystemItem: .flexibleSpace, target: nil, action: nil),
            UIBarButtonItem(title: "Xong", style: .done, target: self, action: #selector(anBanPhim))
        ]

        func setupFieldSo(_ tf: UITextField, ph: String) {
            tf.borderStyle = .none
            tf.layer.cornerRadius = 12
            tf.layer.borderWidth = 1
            tf.keyboardType = .numberPad
            tf.textAlignment = .center
            tf.font = .systemFont(ofSize: 15, weight: .semibold)
            tf.placeholder = ph
            tf.inputAccessoryView = thanhDone
            tf.heightAnchor.constraint(equalToConstant: 40).isActive = true
            tf.addTarget(self, action: #selector(capNhatKetQuaDoiNgay), for: .editingChanged)
        }

        setupFieldSo(oNgayAm, ph: "Ngày")
        setupFieldSo(oThangAm, ph: "Tháng")
        setupFieldSo(oNamAm, ph: "Năm")

        let hangSoAm = UIStackView(arrangedSubviews: [
            taoCotNhap("Ngày ÂL (1-30)", oNgayAm),
            taoCotNhap("Tháng ÂL (1-12)", oThangAm),
            taoCotNhap("Năm ÂL", oNamAm)
        ])
        hangSoAm.axis = .horizontal
        hangSoAm.distribution = .fillEqually
        hangSoAm.spacing = 8

        nhanNhuanLabel.text = "Tháng nhuận"
        nhanNhuanLabel.font = .systemFont(ofSize: 13, weight: .medium)
        congTacNhuan.transform = CGAffineTransform(scaleX: 0.82, y: 0.82)
        congTacNhuan.addTarget(self, action: #selector(capNhatKetQuaDoiNgay), for: .valueChanged)
        nhanGoiYNhuan.font = .systemFont(ofSize: 11.5)
        nhanGoiYNhuan.textAlignment = .right

        let hangNhuan = UIStackView(arrangedSubviews: [nhanNhuanLabel, congTacNhuan, nhanGoiYNhuan])
        hangNhuan.axis = .horizontal
        hangNhuan.spacing = 8
        hangNhuan.alignment = .center

        nhomNhapAm.addArrangedSubview(hangSoAm)
        nhomNhapAm.addArrangedSubview(hangNhuan)
        nhomNhapAm.isHidden = true

        // Khung kết quả đổi ngày
        khungKetQuaDoi.layer.cornerRadius = 16
        khungKetQuaDoi.layer.borderWidth = 1

        iconKetQuaDoi.contentMode = .scaleAspectFit
        iconKetQuaDoi.translatesAutoresizingMaskIntoConstraints = false
        iconKetQuaDoi.widthAnchor.constraint(equalToConstant: 16).isActive = true
        iconKetQuaDoi.heightAnchor.constraint(equalToConstant: 16).isActive = true

        nhanKetQuaChinh.font = .systemFont(ofSize: 15, weight: .bold)
        nhanKetQuaChinh.numberOfLines = 0

        let hangKQChinh = UIStackView(arrangedSubviews: [iconKetQuaDoi, nhanKetQuaChinh])
        hangKQChinh.axis = .horizontal
        hangKQChinh.spacing = 7
        hangKQChinh.alignment = .center

        nhanKetQuaPhu.font = .systemFont(ofSize: 12)
        nhanKetQuaPhu.numberOfLines = 0

        let stKQ = UIStackView(arrangedSubviews: [hangKQChinh, nhanKetQuaPhu])
        stKQ.axis = .vertical
        stKQ.spacing = 4
        stKQ.translatesAutoresizingMaskIntoConstraints = false
        khungKetQuaDoi.addSubview(stKQ)

        NSLayoutConstraint.activate([
            stKQ.topAnchor.constraint(equalTo: khungKetQuaDoi.topAnchor, constant: 12),
            stKQ.bottomAnchor.constraint(equalTo: khungKetQuaDoi.bottomAnchor, constant: -12),
            stKQ.leadingAnchor.constraint(equalTo: khungKetQuaDoi.leadingAnchor, constant: 13),
            stKQ.trailingAnchor.constraint(equalTo: khungKetQuaDoi.trailingAnchor, constant: -13)
        ])

        // Nút hành động nhanh
        nutTaoTuDoiNgay.layer.cornerRadius = 15
        nutTaoTuDoiNgay.layer.borderWidth = 1
        nutTaoTuDoiNgay.titleLabel?.font = .systemFont(ofSize: 13.5, weight: .semibold)
        nutTaoTuDoiNgay.heightAnchor.constraint(equalToConstant: 42).isActive = true
        nutTaoTuDoiNgay.addTarget(self, action: #selector(bamTaoTuDoiNgay), for: .touchUpInside)

        khungNoiDungDoiNgay.addArrangedSubview(thanhChuyenChieu)
        khungNoiDungDoiNgay.addArrangedSubview(nhomNhapDuong)
        khungNoiDungDoiNgay.addArrangedSubview(nhomNhapAm)
        khungNoiDungDoiNgay.addArrangedSubview(khungKetQuaDoi)
        khungNoiDungDoiNgay.addArrangedSubview(nutTaoTuDoiNgay)

        let stTong = UIStackView(arrangedSubviews: [nutTieuDeDoiNgay, khungNoiDungDoiNgay])
        stTong.axis = .vertical
        stTong.spacing = 12
        stTong.translatesAutoresizingMaskIntoConstraints = false
        theDoiNgay.addSubview(stTong)

        NSLayoutConstraint.activate([
            stTong.topAnchor.constraint(equalTo: theDoiNgay.topAnchor, constant: 13),
            stTong.bottomAnchor.constraint(equalTo: theDoiNgay.bottomAnchor, constant: -14),
            stTong.leadingAnchor.constraint(equalTo: theDoiNgay.leadingAnchor, constant: 14),
            stTong.trailingAnchor.constraint(equalTo: theDoiNgay.trailingAnchor, constant: -14)
        ])
    }

    private func taoCotNhap(_ tieuDe: String, _ tf: UITextField) -> UIStackView {
        let lb = UILabel()
        lb.text = tieuDe
        lb.font = .systemFont(ofSize: 11, weight: .semibold)
        lb.textAlignment = .center
        lb.tag = 903
        let st = UIStackView(arrangedSubviews: [lb, tf])
        st.axis = .vertical
        st.spacing = 4
        return st
    }

    private func taoThanhBoLoc() {
        cuonBoLoc.showsHorizontalScrollIndicator = false
        cuonBoLoc.heightAnchor.constraint(equalToConstant: 38).isActive = true

        hangBoLoc.axis = .horizontal
        hangBoLoc.spacing = 8
        hangBoLoc.translatesAutoresizingMaskIntoConstraints = false
        cuonBoLoc.addSubview(hangBoLoc)

        NSLayoutConstraint.activate([
            hangBoLoc.topAnchor.constraint(equalTo: cuonBoLoc.topAnchor),
            hangBoLoc.bottomAnchor.constraint(equalTo: cuonBoLoc.bottomAnchor),
            hangBoLoc.leadingAnchor.constraint(equalTo: cuonBoLoc.leadingAnchor),
            hangBoLoc.trailingAnchor.constraint(equalTo: cuonBoLoc.trailingAnchor),
            hangBoLoc.heightAnchor.constraint(equalTo: cuonBoLoc.heightAnchor)
        ])

        let cacNut = [nutLocTatCa, nutLocThangNay, nutLocNgayGio, nutLocSuKien]
        for (idx, nut) in cacNut.enumerated() {
            nut.tag = idx
            nut.addTarget(self, action: #selector(bamChonBoLoc(_:)), for: .touchUpInside)
            hangBoLoc.addArrangedSubview(nut)
        }
    }

    private func taoKhungTrong() {
        khungTrong.frame = CGRect(x: 0, y: 0, width: 320, height: 150)

        let card = UIView()
        card.tag = 801
        card.layer.cornerRadius = 22
        card.layer.borderWidth = 1
        card.translatesAutoresizingMaskIntoConstraints = false
        khungTrong.addSubview(card)

        nhanTrongChinh.font = .systemFont(ofSize: 15, weight: .bold)
        nhanTrongChinh.textAlignment = .center

        nhanTrongPhu.font = .systemFont(ofSize: 12.5)
        nhanTrongPhu.textAlignment = .center
        nhanTrongPhu.numberOfLines = 0

        let st = UIStackView(arrangedSubviews: [nhanTrongChinh, nhanTrongPhu])
        st.axis = .vertical
        st.spacing = 6
        st.translatesAutoresizingMaskIntoConstraints = false
        card.addSubview(st)

        NSLayoutConstraint.activate([
            card.topAnchor.constraint(equalTo: khungTrong.topAnchor, constant: 8),
            card.bottomAnchor.constraint(equalTo: khungTrong.bottomAnchor, constant: -8),
            card.leadingAnchor.constraint(equalTo: khungTrong.leadingAnchor, constant: 14),
            card.trailingAnchor.constraint(equalTo: khungTrong.trailingAnchor, constant: -14),

            st.centerYAnchor.constraint(equalTo: card.centerYAnchor),
            st.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 20),
            st.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -20)
        ])
    }

    private func napGiaTriMacDinhDoiNgay() {
        let homNay = Date()
        chonNgayDuong.date = homNay
        let am = LichAmVietNam.doiDuongSangAm(homNay)
        oNgayAm.text = "\(am.ngay)"
        oThangAm.text = "\(am.thang)"
        oNamAm.text = "\(am.nam)"
        congTacNhuan.isOn = am.laThangNhuan
    }

    // MARK: - Cập nhật dữ liệu & Giao diện

    @objc private func capNhatToanBo() {
        let mau = MauNgayGio.hienTai
        view.backgroundColor = mau.nenTrang

        // NavBar buttons
        nutThemTronNav.backgroundColor = mau.terracotta
        chamThongBaoNav.backgroundColor = mau.terracotta
        chamThongBaoNav.isHidden = !KhoDuLieu.dungChung.caiDat.batThongBaoSuKienNam

        // 1. Hero Card
        theHomNay.apDung(mau)
        khungIconMatTroi.backgroundColor = mau.amberSoft
        iconMatTroi.tintColor = mau.amberGold
        khungIconMatTrang.backgroundColor = mau.terracottaSoft
        iconMatTrang.tintColor = mau.terracotta
        nhanTieuDeAm.textColor = mau.chuPhu
        nhanAmHomNay.textColor = mau.terracotta

        chipCanChi.backgroundColor = mau.nenThe
        chipCanChi.layer.borderColor = mau.amberBorder.cgColor
        chipCanChi.textColor = mau.amberGold

        vachHero.backgroundColor = mau.heroBorder
        iconThongKe.tintColor = mau.terracotta
        nhanThongKeThang.textColor = mau.chuPhu
        iconGioBao.tintColor = mau.amberGold
        nhanGioBao.textColor = mau.chuPhu

        let homNay = Date()
        let amHomNay = LichAmVietNam.doiDuongSangAm(homNay)
        let thuHomNay = TienIchLich.thuVietNam(homNay)
        let duongStr = TienIchLich.dinhDangNgayViet.string(from: homNay)

        let attrDuong = NSMutableAttributedString(
            string: "Hôm nay • ",
            attributes: [.foregroundColor: mau.chuPhu, .font: UIFont.systemFont(ofSize: 13.5, weight: .medium)]
        )
        attrDuong.append(NSAttributedString(
            string: "\(thuHomNay), \(duongStr)",
            attributes: [.foregroundColor: mau.chuChinh, .font: UIFont.systemFont(ofSize: 13.5, weight: .semibold)]
        ))
        nhanDuongHomNay.attributedText = attrDuong
        nhanAmHomNay.text = amHomNay.chuoiDayDu
        chipCanChi.text = "  Năm \(LichAmVietNam.tenCanChiNam(amHomNay.nam))  "

        // 2. Card Đổi ngày
        theDoiNgay.backgroundColor = mau.nenThe
        theDoiNgay.layer.borderColor = mau.vien.cgColor
        khungIconDoi.backgroundColor = mau.nenTrang
        khungIconDoi.layer.borderColor = mau.vien.cgColor
        iconDoi.tintColor = mau.terracotta
        nhanTieuDeDoi.textColor = mau.chuChinh
        iconMuiTenDoi.tintColor = mau.chuPhu
        iconMuiTenDoi.transform = dangMoDoiNgay ? CGAffineTransform(rotationAngle: .pi) : .identity
        khungNoiDungDoiNgay.isHidden = !dangMoDoiNgay

        thanhChuyenChieu.backgroundColor = mau.pillTrackBg
        thanhChuyenChieu.layer.borderColor = mau.vien.cgColor
        capNhatStyleNutChieu(mau)

        nhanChonDuong.textColor = mau.chuPhu
        nhanNhuanLabel.textColor = mau.chuChinh
        congTacNhuan.onTintColor = mau.terracotta
        nhanGoiYNhuan.textColor = mau.chuPhu
        [oNgayAm, oThangAm, oNamAm].forEach {
            $0.backgroundColor = mau.nenTrang
            $0.layer.borderColor = mau.vien.cgColor
            $0.textColor = mau.chuChinh
        }
        apDungMauNhanPhu(trong: nhomNhapAm, mauPhu: mau.chuPhu)

        khungKetQuaDoi.backgroundColor = mau.hopKetQuaBg
        khungKetQuaDoi.layer.borderColor = mau.hopKetQuaBorder.cgColor

        nutTaoTuDoiNgay.backgroundColor = mau.terracottaSoft
        nutTaoTuDoiNgay.layer.borderColor = mau.terracottaBorder.cgColor
        nutTaoTuDoiNgay.setTitleColor(mau.terracotta, for: .normal)
        nutTaoTuDoiNgay.setTitle("+ Tạo ngày giỗ / sự kiện từ ngày này", for: .normal)

        // 3. Tính toán danh sách & đếm số lượng cho bộ lọc
        let tatCa = KhoDuLieu.dungChung.danhSachSuKienNam
        let lich = TienIchLich.lich
        let tpHomNay = lich.dateComponents([.year, .month], from: homNay)

        var daTinh = tatCa.map { sk in
            (suKien: sk, ketQua: sk.ngayDuongDienRa(tu: homNay))
        }
        daTinh.sort { a, b in
            let sa = a.ketQua?.soNgayConLai ?? Int.max
            let sb = b.ketQua?.soNgayConLai ?? Int.max
            if (sa >= 0) != (sb >= 0) { return sa >= 0 }
            if sa != sb { return sa < sb }
            return a.suKien.tenSuKien.localizedCaseInsensitiveCompare(b.suKien.tenSuKien) == .orderedAscending
        }

        let dsThangNay = daTinh.filter { item in
            guard let d = item.ketQua?.ngayDuong else { return false }
            let tp = lich.dateComponents([.year, .month], from: d)
            return tp.year == tpHomNay.year && tp.month == tpHomNay.month
        }
        let dsNgayGio = daTinh.filter { $0.suKien.loaiSuKien == .ngayGio }
        let dsSuKienKhac = daTinh.filter { $0.suKien.loaiSuKien != .ngayGio }

        nhanThongKeThang.text = "Tháng \(tpHomNay.month ?? 1): \(dsThangNay.count) sự kiện • Tổng \(tatCa.count) mục"
        let gioStr = TienIchLich.dinhDangGioPhut.string(from: KhoDuLieu.dungChung.caiDat.gioThongBaoSuKienNam)
        nhanGioBao.text = KhoDuLieu.dungChung.caiDat.batThongBaoSuKienNam
            ? "Nhắc đầu tháng & trước 2 ngày lúc \(gioStr)"
            : "Đang tắt thông báo sự kiện năm"

        nutLocTatCa.datSoLuong(daTinh.count)
        nutLocThangNay.datSoLuong(dsThangNay.count)
        nutLocNgayGio.datSoLuong(dsNgayGio.count)
        nutLocSuKien.datSoLuong(dsSuKienKhac.count)

        let cacNut = [nutLocTatCa, nutLocThangNay, nutLocNgayGio, nutLocSuKien]
        for (idx, nut) in cacNut.enumerated() {
            nut.dangChon = (idx == chiSoBoLoc)
        }

        switch chiSoBoLoc {
        case 1: danhSachHienThi = dsThangNay
        case 2: danhSachHienThi = dsNgayGio
        case 3: danhSachHienThi = dsSuKienKhac
        default: danhSachHienThi = daTinh
        }

        capNhatKetQuaDoiNgay()

        if danhSachHienThi.isEmpty {
            if let card = khungTrong.viewWithTag(801) {
                card.backgroundColor = mau.nenThe
                card.layer.borderColor = mau.vien.cgColor
            }
            nhanTrongChinh.textColor = mau.chuChinh
            nhanTrongPhu.textColor = mau.chuPhu
            nhanTrongChinh.text = "Chưa có sự kiện nào"
            nhanTrongPhu.text = tatCa.isEmpty
                ? "Nhấn nút + ở góc trên để thêm ngày giỗ hoặc sự kiện mới."
                : "Không có sự kiện nào trong mục lọc này."
            bang.tableFooterView = khungTrong
        } else {
            bang.tableFooterView = UIView(frame: .zero)
        }

        bang.reloadData()
        capNhatChieuCaoHeader()
    }

    private func capNhatStyleNutChieu(_ mau: MauNgayGio) {
        func style(_ b: UIButton, active: Bool, iconColor: UIColor) {
            b.backgroundColor = active ? mau.nenThe : .clear
            b.tintColor = active ? iconColor : mau.chuPhu
            b.configuration?.baseForegroundColor = active ? mau.chuChinh : mau.chuPhu
            b.layer.shadowColor = UIColor.black.cgColor
            b.layer.shadowOpacity = (active && !mau.laToi) ? 0.08 : 0.0
            b.layer.shadowRadius = 4
            b.layer.shadowOffset = CGSize(width: 0, height: 1)
        }
        style(nutDuongSangAm, active: laChieuDuongSangAm, iconColor: mau.amberGold)
        style(nutAmSangDuong, active: !laChieuDuongSangAm, iconColor: mau.terracotta)
    }

    private func apDungMauNhanPhu(trong viewGoc: UIView, mauPhu: UIColor) {
        for sub in viewGoc.subviews {
            if let lb = sub as? UILabel, lb.tag == 903 {
                lb.textColor = mauPhu
            }
            apDungMauNhanPhu(trong: sub, mauPhu: mauPhu)
        }
    }

    private func capNhatChieuCaoHeader() {
        let rong = bang.bounds.width
        guard rong > 0 else { return }
        khungHeader.frame.size.width = rong
        let kichThuoc = khungHeader.systemLayoutSizeFitting(
            CGSize(width: rong, height: UIView.layoutFittingCompressedSize.height),
            withHorizontalFittingPriority: .required,
            verticalFittingPriority: .fittingSizeLevel
        )
        if abs(khungHeader.frame.height - kichThuoc.height) > 0.5 {
            khungHeader.frame.size.height = kichThuoc.height
            bang.tableHeaderView = khungHeader
        }
    }

    @objc private func bamThuGonDoiNgay() {
        dangMoDoiNgay.toggle()
        UIView.animate(withDuration: 0.25) {
            self.capNhatToanBo()
        }
    }

    @objc private func chonDuongSangAm() {
        view.endEditing(true)
        laChieuDuongSangAm = true
        nhomNhapDuong.isHidden = false
        nhomNhapAm.isHidden = true
        capNhatStyleNutChieu(MauNgayGio.hienTai)
        capNhatKetQuaDoiNgay()
        capNhatChieuCaoHeader()
    }

    @objc private func chonAmSangDuong() {
        view.endEditing(true)
        laChieuDuongSangAm = false
        nhomNhapDuong.isHidden = true
        nhomNhapAm.isHidden = false
        capNhatStyleNutChieu(MauNgayGio.hienTai)
        capNhatKetQuaDoiNgay()
        capNhatChieuCaoHeader()
    }

    @objc private func capNhatKetQuaDoiNgay() {
        let mau = MauNgayGio.hienTai
        if laChieuDuongSangAm {
            let d = chonNgayDuong.date
            let am = LichAmVietNam.doiDuongSangAm(d)
            let thu = TienIchLich.thuVietNam(d)
            let duongStr = TienIchLich.dinhDangNgayViet.string(from: d)
            let canChi = LichAmVietNam.tenCanChiNam(am.nam)
            let soNgayThang = LichAmVietNam.soNgayTrongThangAm(thangAm: am.thang, namAm: am.nam, laThangNhuan: am.laThangNhuan) ?? 29

            iconKetQuaDoi.image = UIImage(systemName: "moon.fill")
            iconKetQuaDoi.tintColor = mau.terracotta
            nhanKetQuaChinh.text = "Âm lịch: \(am.chuoiDayDu)"
            nhanKetQuaChinh.textColor = mau.terracotta
            nhanKetQuaPhu.text = "Năm \(canChi) • Tháng \(soNgayThang) ngày • Dương: \(thu), \(duongStr)"
            nhanKetQuaPhu.textColor = mau.chuPhu
        } else {
            let ngay = Int(oNgayAm.text?.trimmingCharacters(in: .whitespaces) ?? "") ?? 0
            let thang = Int(oThangAm.text?.trimmingCharacters(in: .whitespaces) ?? "") ?? 0
            let nam = Int(oNamAm.text?.trimmingCharacters(in: .whitespaces) ?? "") ?? 0

            if nam >= 1900 && nam <= 2100 {
                if let thangNhuan = LichAmVietNam.thangNhuanCuaNam(nam) {
                    nhanGoiYNhuan.text = "Năm \(nam) nhuận tháng \(thangNhuan)"
                } else {
                    nhanGoiYNhuan.text = "Năm \(nam) không nhuận"
                }
            } else {
                nhanGoiYNhuan.text = "Nhập năm 1900–2100"
            }

            iconKetQuaDoi.image = UIImage(systemName: "sun.max.fill")
            iconKetQuaDoi.tintColor = mau.amberGold

            guard (1...30).contains(ngay), (1...12).contains(thang), (1900...2100).contains(nam) else {
                nhanKetQuaChinh.text = "Nhập Ngày (1–30), Tháng (1–12), Năm"
                nhanKetQuaChinh.textColor = mau.chuPhu
                nhanKetQuaPhu.text = "Kết quả Dương lịch sẽ tự động hiện tại đây."
                nhanKetQuaPhu.textColor = mau.chuPhu
                return
            }

            if let kq = LichAmVietNam.doiAmSangDate(ngayAm: ngay, thangAm: thang, namAm: nam, laThangNhuan: congTacNhuan.isOn) {
                let thu = TienIchLich.thuVietNam(kq.date)
                let duongStr = TienIchLich.dinhDangNgayViet.string(from: kq.date)
                let canChi = LichAmVietNam.tenCanChiNam(nam)
                nhanKetQuaChinh.text = "Dương lịch: \(thu), \(duongStr)"
                nhanKetQuaChinh.textColor = mau.terracotta
                if kq.daDieuChinhNgay {
                    nhanKetQuaPhu.text = "⚠️ Tháng \(thang)/\(nam) ÂL chỉ có 29 ngày (đã đổi theo ngày 29) • Năm \(canChi)"
                    nhanKetQuaPhu.textColor = mau.amberGold
                } else {
                    nhanKetQuaPhu.text = "Âm lịch: \(String(format: "%02d/%02d", ngay, thang))\(congTacNhuan.isOn ? " nhuận" : "")/\(nam) • Năm \(canChi)"
                    nhanKetQuaPhu.textColor = mau.chuPhu
                }
            } else {
                nhanKetQuaChinh.text = "Năm \(nam) không có tháng \(thang) nhuận"
                nhanKetQuaChinh.textColor = mau.terracotta
                nhanKetQuaPhu.text = "Hãy tắt công tắc Tháng nhuận hoặc chọn đúng tháng nhuận của năm \(nam)."
                nhanKetQuaPhu.textColor = mau.chuPhu
            }
        }
    }

    @objc private func bamChonBoLoc(_ sender: NutLocPill) {
        chiSoBoLoc = sender.tag
        capNhatToanBo()
    }

    @objc private func bamThemMoi() {
        moTrinhSoan(suKien: nil, goiYAmLich: true, ngayMacDinh: nil, amMacDinh: nil)
    }

    @objc private func bamTaoTuDoiNgay() {
        if laChieuDuongSangAm {
            moTrinhSoan(suKien: nil, goiYAmLich: false, ngayMacDinh: chonNgayDuong.date, amMacDinh: nil)
        } else {
            let ngay = max(1, min(30, Int(oNgayAm.text ?? "") ?? 1))
            let thang = max(1, min(12, Int(oThangAm.text ?? "") ?? 1))
            let nam = max(1900, min(2100, Int(oNamAm.text ?? "") ?? TienIchLich.lich.component(.year, from: Date())))
            let am = NgayAmLich(ngay: ngay, thang: thang, nam: nam, laThangNhuan: congTacNhuan.isOn)
            moTrinhSoan(suKien: nil, goiYAmLich: true, ngayMacDinh: nil, amMacDinh: am)
        }
    }

    private func moTrinhSoan(suKien: SuKienNam?, goiYAmLich: Bool, ngayMacDinh: Date?, amMacDinh: NgayAmLich?) {
        let vc = ManHinhSoanSuKienNam(
            suKienCu: suKien,
            goiYAmLich: goiYAmLich,
            ngayDuongMacDinh: ngayMacDinh,
            ngayAmMacDinh: amMacDinh
        ) { [weak self] in
            self?.capNhatToanBo()
        }
        let nav = UINavigationController(rootViewController: vc)
        if let sheet = nav.sheetPresentationController {
            sheet.detents = [.large()]
            sheet.prefersGrabberVisible = true
            sheet.preferredCornerRadius = 30
        }
        present(nav, animated: true)
    }

    private func moChiTiet(_ item: (suKien: SuKienNam, ketQua: (ngayDuong: Date, ngayAm: NgayAmLich, soNgayConLai: Int, daDieuChinhNgay: Bool)?)) {
        let vc = ManHinhChiTietSuKienNam(
            suKien: item.suKien,
            ketQua: item.ketQua,
            khiSua: { [weak self] in
                self?.moTrinhSoan(suKien: item.suKien, goiYAmLich: item.suKien.laAmLich, ngayMacDinh: nil, amMacDinh: nil)
            },
            khiXoa: { [weak self] in
                var ds = KhoDuLieu.dungChung.danhSachSuKienNam
                ds.removeAll { $0.id == item.suKien.id }
                KhoDuLieu.dungChung.luuDanhSachSuKienNam(ds)
                self?.capNhatToanBo()
            }
        )
        if let sheet = vc.sheetPresentationController {
            sheet.detents = [.medium(), .large()]
            sheet.prefersGrabberVisible = true
            sheet.preferredCornerRadius = 30
        }
        present(vc, animated: true)
    }

    @objc private func bamTuyChonThongBao() {
        let cd = KhoDuLieu.dungChung.caiDat
        let gioStr = TienIchLich.dinhDangGioPhut.string(from: cd.gioThongBaoSuKienNam)
        let tt = cd.batThongBaoSuKienNam ? "Đang BẬT (lúc \(gioStr))" : "Đang TẮT"

        let sheet = UIAlertController(
            title: "Thông báo Ngày giỗ & Sự kiện",
            message: "Trạng thái: \(tt)\n• Tự động báo sáng mùng 01 đầu tháng\n• Tự động báo trước mỗi sự kiện 2 ngày",
            preferredStyle: .actionSheet
        )
        sheet.addAction(UIAlertAction(title: "🔔 Gửi thông báo thử ngay", style: .default) { _ in
            TienIchLich.guiThongBaoThuSuKienNam()
        })
        sheet.addAction(UIAlertAction(title: "🔄 Đồng bộ lại lịch thông báo", style: .default) { [weak self] _ in
            TienIchLich.xinQuyenThongBao()
            TienIchLich.capNhatTatCaThongBaoSuKienNam { soLuong in
                let alert = UIAlertController(
                    title: "Đã cập nhật thông báo",
                    message: "Đã lên lịch \(soLuong) thông báo sắp tới (đầu tháng & trước sự kiện 2 ngày).",
                    preferredStyle: .alert
                )
                alert.addAction(UIAlertAction(title: "Đóng", style: .default))
                self?.present(alert, animated: true)
            }
        })
        sheet.addAction(UIAlertAction(title: cd.batThongBaoSuKienNam ? "🔕 Tắt thông báo sự kiện năm" : "🔔 Bật thông báo sự kiện năm", style: .default) { [weak self] _ in
            var moi = KhoDuLieu.dungChung.caiDat
            moi.batThongBaoSuKienNam.toggle()
            KhoDuLieu.dungChung.luuCaiDat(moi, thongBao: true)
            self?.capNhatToanBo()
        })
        sheet.addAction(UIAlertAction(title: "Đóng", style: .cancel))

        if let pop = sheet.popoverPresentationController {
            pop.barButtonItem = navigationItem.rightBarButtonItems?.last
        }
        present(sheet, animated: true)
    }

    // MARK: - UITableViewDataSource & Delegate

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        danhSachHienThi.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: OSuKienNam.ma, for: indexPath) as! OSuKienNam
        let item = danhSachHienThi[indexPath.row]
        cell.cauHinh(suKien: item.suKien, ketQua: item.ketQua)
        return cell
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let item = danhSachHienThi[indexPath.row]
        moChiTiet(item)
    }

    func tableView(_ tableView: UITableView, trailingSwipeActionsConfigurationForRowAt indexPath: IndexPath) -> UISwipeActionsConfiguration? {
        let sk = danhSachHienThi[indexPath.row].suKien
        let xoa = UIContextualAction(style: .destructive, title: "Xóa") { [weak self] _, _, completion in
            var ds = KhoDuLieu.dungChung.danhSachSuKienNam
            ds.removeAll { $0.id == sk.id }
            KhoDuLieu.dungChung.luuDanhSachSuKienNam(ds)
            self?.capNhatToanBo()
            completion(true)
        }
        return UISwipeActionsConfiguration(actions: [xoa])
    }
}

// MARK: - Sheet Chi Tiết Sự Kiện (Giống Detail Bottom Sheet)

private final class ManHinhChiTietSuKienNam: UIViewController {
    private let suKien: SuKienNam
    private let ketQua: (ngayDuong: Date, ngayAm: NgayAmLich, soNgayConLai: Int, daDieuChinhNgay: Bool)?
    private let khiSua: () -> Void
    private let khiXoa: () -> Void

    init(
        suKien: SuKienNam,
        ketQua: (ngayDuong: Date, ngayAm: NgayAmLich, soNgayConLai: Int, daDieuChinhNgay: Bool)?,
        khiSua: @escaping () -> Void,
        khiXoa: @escaping () -> Void
    ) {
        self.suKien = suKien
        self.ketQua = ketQua
        self.khiSua = khiSua
        self.khiXoa = khiXoa
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("Khong ho tro coder")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        let mau = MauNgayGio.hienTai
        let stLoai = mau.styleLoai(suKien.loaiSuKien)
        view.backgroundColor = mau.nenTrang

        let cuon = UIScrollView()
        cuon.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(cuon)

        let ngan = UIStackView()
        ngan.axis = .vertical
        ngan.spacing = 14
        ngan.translatesAutoresizingMaskIntoConstraints = false
        cuon.addSubview(ngan)

        NSLayoutConstraint.activate([
            cuon.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            cuon.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            cuon.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            cuon.trailingAnchor.constraint(equalTo: view.trailingAnchor),

            ngan.topAnchor.constraint(equalTo: cuon.contentLayoutGuide.topAnchor, constant: 22),
            ngan.bottomAnchor.constraint(equalTo: cuon.contentLayoutGuide.bottomAnchor, constant: -28),
            ngan.leadingAnchor.constraint(equalTo: cuon.frameLayoutGuide.leadingAnchor, constant: 18),
            ngan.trailingAnchor.constraint(equalTo: cuon.frameLayoutGuide.trailingAnchor, constant: -18)
        ])

        // Top: Chip loại + Tên + Huy hiệu đếm ngược
        let chip = UILabel()
        chip.text = "  \(suKien.loaiSuKien.tenHienThi)  "
        chip.font = .systemFont(ofSize: 11.5, weight: .semibold)
        chip.textColor = stLoai.text
        chip.backgroundColor = stLoai.bg
        chip.layer.cornerRadius = 11
        chip.clipsToBounds = true
        chip.heightAnchor.constraint(equalToConstant: 24).isActive = true

        let hangChip = UIStackView(arrangedSubviews: [chip, UIView()])
        hangChip.axis = .horizontal

        let lbTen = UILabel()
        lbTen.text = suKien.tenSuKien
        lbTen.font = .systemFont(ofSize: 21, weight: .bold)
        lbTen.textColor = mau.chuChinh
        lbTen.numberOfLines = 0

        let cotTrai = UIStackView(arrangedSubviews: [hangChip, lbTen])
        cotTrai.axis = .vertical
        cotTrai.spacing = 6

        let badge = UIView()
        badge.backgroundColor = stLoai.bg
        badge.layer.cornerRadius = 16
        badge.layer.borderWidth = 1
        badge.layer.borderColor = stLoai.border.cgColor
        badge.translatesAutoresizingMaskIntoConstraints = false
        badge.widthAnchor.constraint(greaterThanOrEqualToConstant: 70).isActive = true

        let lbSo = UILabel()
        lbSo.font = .systemFont(ofSize: 21, weight: .bold)
        lbSo.textColor = stLoai.text
        lbSo.textAlignment = .center

        let lbDv = UILabel()
        lbDv.font = .systemFont(ofSize: 10.5, weight: .semibold)
        lbDv.textColor = stLoai.text.withAlphaComponent(0.85)
        lbDv.textAlignment = .center

        if let kq = ketQua {
            if kq.soNgayConLai == 0 {
                lbSo.text = "Hôm"
                lbDv.text = "nay!"
            } else if kq.soNgayConLai < 0 {
                lbSo.text = "\(-kq.soNgayConLai)"
                lbDv.text = "ngày trước"
            } else {
                lbSo.text = "\(kq.soNgayConLai)"
                lbDv.text = "ngày nữa"
            }
        } else {
            lbSo.text = "--"
            lbDv.text = ""
        }

        let stBadge = UIStackView(arrangedSubviews: [lbSo, lbDv])
        stBadge.axis = .vertical
        stBadge.spacing = 2
        stBadge.translatesAutoresizingMaskIntoConstraints = false
        badge.addSubview(stBadge)
        NSLayoutConstraint.activate([
            stBadge.topAnchor.constraint(equalTo: badge.topAnchor, constant: 10),
            stBadge.bottomAnchor.constraint(equalTo: badge.bottomAnchor, constant: -10),
            stBadge.leadingAnchor.constraint(equalTo: badge.leadingAnchor, constant: 12),
            stBadge.trailingAnchor.constraint(equalTo: badge.trailingAnchor, constant: -12)
        ])

        let hangDau = UIStackView(arrangedSubviews: [cotTrai, badge])
        hangDau.axis = .horizontal
        hangDau.spacing = 12
        hangDau.alignment = .top
        ngan.addArrangedSubview(hangDau)

        // Card Thông tin ngày
        let theThongTin = UIView()
        theThongTin.backgroundColor = mau.nenThe
        theThongTin.layer.cornerRadius = 18
        theThongTin.layer.borderWidth = 1
        theThongTin.layer.borderColor = mau.vien.cgColor

        let amText = suKien.laAmLich ? suKien.chuoiNgayGoc : (ketQua?.ngayAm.chuoiDayDu ?? "--")
        let duongText: String
        if let d = ketQua?.ngayDuong {
            duongText = "\(TienIchLich.thuVietNam(d)), \(TienIchLich.dinhDangNgayViet.string(from: d))"
        } else {
            duongText = "--"
        }
        let lapText = suKien.lapHangNam ? "Lặp hàng năm" : "Một lần"
        let nhacText = suKien.batNhacNho ? "Nhắc đầu tháng & trước 2 ngày • \(lapText)" : "Tắt nhắc nhở • \(lapText)"

        let stInfo = UIStackView(arrangedSubviews: [
            taoDongInfo(symbol: "moon.fill", mauIcon: mau.terracotta, chu: "Âm lịch: \(amText)", mauChu: mau.terracotta, dam: true),
            taoDongInfo(symbol: "sun.max.fill", mauIcon: mau.amberGold, chu: "Dương lịch: \(duongText)", mauChu: mau.chuChinh, dam: false),
            taoDongInfo(symbol: "bell.fill", mauIcon: mau.chuPhu, chu: nhacText, mauChu: mau.chuPhu, dam: false)
        ])
        stInfo.axis = .vertical
        stInfo.spacing = 10
        stInfo.translatesAutoresizingMaskIntoConstraints = false
        theThongTin.addSubview(stInfo)
        NSLayoutConstraint.activate([
            stInfo.topAnchor.constraint(equalTo: theThongTin.topAnchor, constant: 14),
            stInfo.bottomAnchor.constraint(equalTo: theThongTin.bottomAnchor, constant: -14),
            stInfo.leadingAnchor.constraint(equalTo: theThongTin.leadingAnchor, constant: 14),
            stInfo.trailingAnchor.constraint(equalTo: theThongTin.trailingAnchor, constant: -14)
        ])
        ngan.addArrangedSubview(theThongTin)

        // Card Ghi chú nếu có
        let gc = suKien.ghiChu.trimmingCharacters(in: .whitespacesAndNewlines)
        if !gc.isEmpty {
            let theGC = UIView()
            theGC.backgroundColor = mau.nenThe
            theGC.layer.cornerRadius = 18
            theGC.layer.borderWidth = 1
            theGC.layer.borderColor = mau.vien.cgColor

            let lbTieuDeGC = UILabel()
            lbTieuDeGC.text = "GHI CHÚ"
            lbTieuDeGC.font = .systemFont(ofSize: 11, weight: .bold)
            lbTieuDeGC.textColor = mau.chuPhu

            let lbNoiDungGC = UILabel()
            lbNoiDungGC.text = gc
            lbNoiDungGC.font = .systemFont(ofSize: 14)
            lbNoiDungGC.textColor = mau.chuChinh
            lbNoiDungGC.numberOfLines = 0

            let stGC = UIStackView(arrangedSubviews: [lbTieuDeGC, lbNoiDungGC])
            stGC.axis = .vertical
            stGC.spacing = 6
            stGC.translatesAutoresizingMaskIntoConstraints = false
            theGC.addSubview(stGC)
            NSLayoutConstraint.activate([
                stGC.topAnchor.constraint(equalTo: theGC.topAnchor, constant: 14),
                stGC.bottomAnchor.constraint(equalTo: theGC.bottomAnchor, constant: -14),
                stGC.leadingAnchor.constraint(equalTo: theGC.leadingAnchor, constant: 14),
                stGC.trailingAnchor.constraint(equalTo: theGC.trailingAnchor, constant: -14)
            ])
            ngan.addArrangedSubview(theGC)
        }

        // Hàng nút Đóng | Sửa | Xóa
        let nutDong = UIButton(type: .system)
        nutDong.setTitle("Đóng", for: .normal)
        nutDong.setTitleColor(mau.chuChinh, for: .normal)
        nutDong.titleLabel?.font = .systemFont(ofSize: 14.5, weight: .semibold)
        nutDong.backgroundColor = mau.nenThe
        nutDong.layer.cornerRadius = 15
        nutDong.layer.borderWidth = 1
        nutDong.layer.borderColor = mau.vien.cgColor
        nutDong.heightAnchor.constraint(equalToConstant: 46).isActive = true
        nutDong.addAction(UIAction { [weak self] _ in
            self?.dismiss(animated: true)
        }, for: .touchUpInside)

        let nutSua = UIButton(type: .system)
        nutSua.setTitle("Sửa", for: .normal)
        nutSua.setTitleColor(.white, for: .normal)
        nutSua.titleLabel?.font = .systemFont(ofSize: 14.5, weight: .semibold)
        nutSua.backgroundColor = mau.terracotta
        nutSua.layer.cornerRadius = 15
        nutSua.heightAnchor.constraint(equalToConstant: 46).isActive = true
        nutSua.addAction(UIAction { [weak self] _ in
            guard let self else { return }
            self.dismiss(animated: true) { self.khiSua() }
        }, for: .touchUpInside)

        let nutXoa = UIButton(type: .system)
        nutXoa.setTitle("Xóa", for: .normal)
        nutXoa.setTitleColor(mau.terracotta, for: .normal)
        nutXoa.titleLabel?.font = .systemFont(ofSize: 14.5, weight: .semibold)
        nutXoa.backgroundColor = mau.terracottaSoft
        nutXoa.layer.cornerRadius = 15
        nutXoa.layer.borderWidth = 1
        nutXoa.layer.borderColor = mau.terracottaBorder.cgColor
        nutXoa.heightAnchor.constraint(equalToConstant: 46).isActive = true
        nutXoa.addAction(UIAction { [weak self] _ in
            guard let self else { return }
            self.dismiss(animated: true) { self.khiXoa() }
        }, for: .touchUpInside)

        let hangNut = UIStackView(arrangedSubviews: [nutDong, nutSua, nutXoa])
        hangNut.axis = .horizontal
        hangNut.distribution = .fillEqually
        hangNut.spacing = 10
        ngan.addArrangedSubview(hangNut)
    }

    private func taoDongInfo(symbol: String, mauIcon: UIColor, chu: String, mauChu: UIColor, dam: Bool) -> UIStackView {
        let iv = UIImageView(image: UIImage(systemName: symbol))
        iv.tintColor = mauIcon
        iv.contentMode = .scaleAspectFit
        iv.widthAnchor.constraint(equalToConstant: 16).isActive = true
        iv.heightAnchor.constraint(equalToConstant: 16).isActive = true

        let lb = UILabel()
        lb.text = chu
        lb.font = .systemFont(ofSize: 14, weight: dam ? .semibold : .regular)
        lb.textColor = mauChu
        lb.numberOfLines = 0

        let st = UIStackView(arrangedSubviews: [iv, lb])
        st.axis = .horizontal
        st.spacing = 10
        st.alignment = .center
        return st
    }
}

// MARK: - Nút chọn Phân loại 4 ô có Icon lớn

private final class NutPhanLoaiCard: UIControl {
    let loai: LoaiSuKienNam
    private let icon = UIImageView()
    private let nhan = UILabel()

    var dangChon: Bool = false {
        didSet { capNhatMau() }
    }

    init(loai: LoaiSuKienNam) {
        self.loai = loai
        super.init(frame: .zero)
        layer.cornerRadius = 16
        layer.cornerCurve = .continuous

        let stLoai = MauNgayGio.hienTai.styleLoai(loai)
        icon.image = UIImage(systemName: stLoai.icon, withConfiguration: UIImage.SymbolConfiguration(pointSize: 18, weight: .semibold))
        icon.contentMode = .scaleAspectFit
        icon.isUserInteractionEnabled = false

        nhan.text = loai.tenHienThi
        nhan.font = .systemFont(ofSize: 11, weight: .semibold)
        nhan.textAlignment = .center
        nhan.isUserInteractionEnabled = false

        let st = UIStackView(arrangedSubviews: [icon, nhan])
        st.axis = .vertical
        st.spacing = 6
        st.alignment = .center
        st.isUserInteractionEnabled = false
        st.translatesAutoresizingMaskIntoConstraints = false
        addSubview(st)

        NSLayoutConstraint.activate([
            st.topAnchor.constraint(equalTo: topAnchor, constant: 12),
            st.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -12),
            st.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 4),
            st.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -4)
        ])

        capNhatMau()
    }

    required init?(coder: NSCoder) {
        fatalError("Khong ho tro coder")
    }

    func capNhatMau() {
        let mau = MauNgayGio.hienTai
        if dangChon {
            backgroundColor = mau.terracottaSoft
            layer.borderWidth = 2
            layer.borderColor = mau.terracotta.cgColor
            icon.tintColor = mau.terracotta
            nhan.textColor = mau.terracotta
        } else {
            backgroundColor = mau.nenThe
            layer.borderWidth = 1
            layer.borderColor = mau.vien.cgColor
            icon.tintColor = mau.chuPhu
            nhan.textColor = mau.chuPhu
        }
    }
}

// MARK: - Màn hình Thêm / Sửa Ngày Giỗ & Sự Kiện (Bottom Sheet hiện đại)

final class ManHinhSoanSuKienNam: UIViewController {
    private let suKienCu: SuKienNam?
    private let goiYAmLich: Bool
    private let ngayDuongMacDinh: Date?
    private let ngayAmMacDinh: NgayAmLich?
    private let khiLuu: () -> Void

    private let oTen = UITextField()
    private var cacNutLoai: [NutPhanLoaiCard] = []
    private var loaiDangChon: LoaiSuKienNam = .ngayGio

    private let thanhChonHeLich = UIView()
    private let nutHeAm = UIButton(type: .system)
    private let nutHeDuong = UIButton(type: .system)
    private var dangChonHeAm: Bool = true

    // Nhập Âm lịch
    private let theNhapAm = UIView()
    private let oNgayAm = UITextField()
    private let oThangAm = UITextField()
    private let oNamAm = UITextField()
    private let congTacNhuan = UISwitch()

    // Nhập Dương lịch
    private let theNhapDuong = UIView()
    private let chonNgayDuong = UIDatePicker()

    // Khung tự động quy đổi trực tiếp Âm ↔ Dương
    private let khungQuyDoi = UIView()
    private let iconQuyDoi = UIImageView()
    private let nhanQuyDoiChinh = UILabel()
    private let nhanQuyDoiPhu = UILabel()

    private let congTacLapHangNam = UISwitch()
    private let congTacBatNhac = UISwitch()
    private let oGhiChu = UITextView()

    init(
        suKienCu: SuKienNam?,
        goiYAmLich: Bool,
        ngayDuongMacDinh: Date?,
        ngayAmMacDinh: NgayAmLich?,
        khiLuu: @escaping () -> Void
    ) {
        self.suKienCu = suKienCu
        self.goiYAmLich = goiYAmLich
        self.ngayDuongMacDinh = ngayDuongMacDinh
        self.ngayAmMacDinh = ngayAmMacDinh
        self.khiLuu = khiLuu
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("Khong ho tro coder")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        let mau = MauNgayGio.hienTai
        view.backgroundColor = mau.nenTrang
        navigationItem.title = suKienCu == nil ? "Thêm Ngày Giỗ / Sự Kiện" : "Sửa Sự Kiện"

        let nutHuy = UIBarButtonItem(title: "Hủy", style: .plain, target: self, action: #selector(dong))
        nutHuy.tintColor = mau.chuPhu
        navigationItem.leftBarButtonItem = nutHuy

        let nutLuuPill = UIButton(type: .system)
        nutLuuPill.setTitle("Lưu", for: .normal)
        nutLuuPill.setTitleColor(.white, for: .normal)
        nutLuuPill.titleLabel?.font = .systemFont(ofSize: 13.5, weight: .bold)
        nutLuuPill.backgroundColor = mau.terracotta
        nutLuuPill.layer.cornerRadius = 15
        nutLuuPill.contentEdgeInsets = UIEdgeInsets(top: 6, left: 16, bottom: 6, right: 16)
        nutLuuPill.addTarget(self, action: #selector(luu), for: .touchUpInside)
        navigationItem.rightBarButtonItem = UIBarButtonItem(customView: nutLuuPill)

        taoGiaoDien()
        napDuLieuBanDau()
        capNhatHienThiHeLich()
        capNhatQuyDoiTrucTiep()

        let cham = UITapGestureRecognizer(target: self, action: #selector(anBanPhim))
        cham.cancelsTouchesInView = false
        view.addGestureRecognizer(cham)
    }

    @objc private func anBanPhim() {
        view.endEditing(true)
    }

    private func taoGiaoDien() {
        let mau = MauNgayGio.hienTai

        let cuon = UIScrollView()
        cuon.alwaysBounceVertical = true
        cuon.keyboardDismissMode = .interactive
        cuon.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(cuon)

        let ngan = UIStackView()
        ngan.axis = .vertical
        ngan.spacing = 12
        ngan.translatesAutoresizingMaskIntoConstraints = false
        cuon.addSubview(ngan)

        NSLayoutConstraint.activate([
            cuon.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            cuon.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            cuon.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            cuon.trailingAnchor.constraint(equalTo: view.trailingAnchor),

            ngan.topAnchor.constraint(equalTo: cuon.contentLayoutGuide.topAnchor, constant: 16),
            ngan.bottomAnchor.constraint(equalTo: cuon.contentLayoutGuide.bottomAnchor, constant: -36),
            ngan.leadingAnchor.constraint(equalTo: cuon.frameLayoutGuide.leadingAnchor, constant: 16),
            ngan.trailingAnchor.constraint(equalTo: cuon.frameLayoutGuide.trailingAnchor, constant: -16)
        ])

        let thanhDone = UIToolbar()
        thanhDone.sizeToFit()
        thanhDone.items = [
            UIBarButtonItem(barButtonSystemItem: .flexibleSpace, target: nil, action: nil),
            UIBarButtonItem(title: "Xong", style: .done, target: self, action: #selector(anBanPhim))
        ]

        // 1. Tên sự kiện
        oTen.borderStyle = .none
        oTen.backgroundColor = mau.nenThe
        oTen.textColor = mau.chuChinh
        oTen.font = .systemFont(ofSize: 15, weight: .medium)
        oTen.placeholder = "VD: Giỗ Ông Nội, Sinh nhật Mẹ..."
        oTen.layer.cornerRadius = 16
        oTen.layer.borderWidth = 1
        oTen.layer.borderColor = mau.vien.cgColor
        oTen.leftView = UIView(frame: CGRect(x: 0, y: 0, width: 14, height: 1))
        oTen.leftViewMode = .always
        oTen.rightView = UIView(frame: CGRect(x: 0, y: 0, width: 14, height: 1))
        oTen.rightViewMode = .always
        oTen.inputAccessoryView = thanhDone
        oTen.heightAnchor.constraint(equalToConstant: 48).isActive = true

        // 2. Lưới 4 ô Phân loại
        let hangLoai = UIStackView()
        hangLoai.axis = .horizontal
        hangLoai.distribution = .fillEqually
        hangLoai.spacing = 8
        for loai in LoaiSuKienNam.allCases {
            let nut = NutPhanLoaiCard(loai: loai)
            nut.addTarget(self, action: #selector(bamChonLoai(_:)), for: .touchUpInside)
            cacNutLoai.append(nut)
            hangLoai.addArrangedSubview(nut)
        }

        // 3. Segmented Pill Hệ lịch
        thanhChonHeLich.backgroundColor = mau.pillTrackBg
        thanhChonHeLich.layer.cornerRadius = 15
        thanhChonHeLich.layer.borderWidth = 1
        thanhChonHeLich.layer.borderColor = mau.vien.cgColor

        func setupNutHe(_ b: UIButton, title: String, symbol: String) {
            var cfg = UIButton.Configuration.plain()
            cfg.title = title
            cfg.image = UIImage(systemName: symbol, withConfiguration: UIImage.SymbolConfiguration(pointSize: 12, weight: .semibold))
            cfg.imagePadding = 6
            cfg.titleTextAttributesTransformer = UIConfigurationTextAttributesTransformer { inc in
                var out = inc
                out.font = UIFont.systemFont(ofSize: 13, weight: .semibold)
                return out
            }
            b.configuration = cfg
            b.layer.cornerRadius = 12
            b.heightAnchor.constraint(equalToConstant: 36).isActive = true
        }
        setupNutHe(nutHeAm, title: "Theo Âm lịch", symbol: "moon.fill")
        setupNutHe(nutHeDuong, title: "Theo Dương lịch", symbol: "sun.max.fill")
        nutHeAm.addTarget(self, action: #selector(chonHeAm), for: .touchUpInside)
        nutHeDuong.addTarget(self, action: #selector(chonHeDuong), for: .touchUpInside)

        let hangHe = UIStackView(arrangedSubviews: [nutHeAm, nutHeDuong])
        hangHe.axis = .horizontal
        hangHe.distribution = .fillEqually
        hangHe.spacing = 4
        hangHe.translatesAutoresizingMaskIntoConstraints = false
        thanhChonHeLich.addSubview(hangHe)
        NSLayoutConstraint.activate([
            hangHe.topAnchor.constraint(equalTo: thanhChonHeLich.topAnchor, constant: 4),
            hangHe.bottomAnchor.constraint(equalTo: thanhChonHeLich.bottomAnchor, constant: -4),
            hangHe.leadingAnchor.constraint(equalTo: thanhChonHeLich.leadingAnchor, constant: 4),
            hangHe.trailingAnchor.constraint(equalTo: thanhChonHeLich.trailingAnchor, constant: -4)
        ])

        // Khung chọn ngày Âm
        theNhapAm.backgroundColor = mau.nenThe
        theNhapAm.layer.cornerRadius = 16
        theNhapAm.layer.borderWidth = 1
        theNhapAm.layer.borderColor = mau.vien.cgColor

        func setupField(_ tf: UITextField, ph: String) {
            tf.borderStyle = .none
            tf.backgroundColor = mau.nenTrang
            tf.textColor = mau.chuChinh
            tf.layer.cornerRadius = 12
            tf.layer.borderWidth = 1
            tf.layer.borderColor = mau.vien.cgColor
            tf.keyboardType = .numberPad
            tf.textAlignment = .center
            tf.font = .systemFont(ofSize: 15, weight: .bold)
            tf.placeholder = ph
            tf.inputAccessoryView = thanhDone
            tf.heightAnchor.constraint(equalToConstant: 40).isActive = true
            tf.addTarget(self, action: #selector(capNhatQuyDoiTrucTiep), for: .editingChanged)
        }
        setupField(oNgayAm, ph: "Ngày")
        setupField(oThangAm, ph: "Tháng")
        setupField(oNamAm, ph: "Năm")

        let hangSoAm = UIStackView(arrangedSubviews: [
            taoCot("Ngày ÂL (1-30)", oNgayAm),
            taoCot("Tháng ÂL (1-12)", oThangAm),
            taoCot("Năm tham chiếu", oNamAm)
        ])
        hangSoAm.axis = .horizontal
        hangSoAm.distribution = .fillEqually
        hangSoAm.spacing = 8

        congTacNhuan.addTarget(self, action: #selector(capNhatQuyDoiTrucTiep), for: .valueChanged)
        let hangNhuan = taoHangCongTac("Tháng nhuận (nếu có)", symbol: "calendar.badge.plus", sw: congTacNhuan)

        let stAm = UIStackView(arrangedSubviews: [hangSoAm, hangNhuan])
        stAm.axis = .vertical
        stAm.spacing = 10
        stAm.translatesAutoresizingMaskIntoConstraints = false
        theNhapAm.addSubview(stAm)
        NSLayoutConstraint.activate([
            stAm.topAnchor.constraint(equalTo: theNhapAm.topAnchor, constant: 12),
            stAm.bottomAnchor.constraint(equalTo: theNhapAm.bottomAnchor, constant: -12),
            stAm.leadingAnchor.constraint(equalTo: theNhapAm.leadingAnchor, constant: 14),
            stAm.trailingAnchor.constraint(equalTo: theNhapAm.trailingAnchor, constant: -14)
        ])

        // Khung chọn ngày Dương
        theNhapDuong.backgroundColor = mau.nenThe
        theNhapDuong.layer.cornerRadius = 16
        theNhapDuong.layer.borderWidth = 1
        theNhapDuong.layer.borderColor = mau.vien.cgColor

        let lbDuong = UILabel()
        lbDuong.text = "Chọn ngày Dương lịch:"
        lbDuong.font = .systemFont(ofSize: 14, weight: .medium)
        lbDuong.textColor = mau.chuChinh

        chonNgayDuong.datePickerMode = .date
        chonNgayDuong.preferredDatePickerStyle = .compact
        chonNgayDuong.locale = Locale(identifier: "vi_VN")
        chonNgayDuong.calendar = TienIchLich.lich
        chonNgayDuong.addTarget(self, action: #selector(capNhatQuyDoiTrucTiep), for: .valueChanged)

        let hangDuong = UIStackView(arrangedSubviews: [lbDuong, chonNgayDuong])
        hangDuong.axis = .horizontal
        hangDuong.distribution = .equalSpacing
        hangDuong.alignment = .center
        hangDuong.translatesAutoresizingMaskIntoConstraints = false
        theNhapDuong.addSubview(hangDuong)
        NSLayoutConstraint.activate([
            hangDuong.topAnchor.constraint(equalTo: theNhapDuong.topAnchor, constant: 10),
            hangDuong.bottomAnchor.constraint(equalTo: theNhapDuong.bottomAnchor, constant: -10),
            hangDuong.leadingAnchor.constraint(equalTo: theNhapDuong.leadingAnchor, constant: 14),
            hangDuong.trailingAnchor.constraint(equalTo: theNhapDuong.trailingAnchor, constant: -14)
        ])

        // Khung kết quả quy đổi trực tiếp (màu terracotta-soft)
        khungQuyDoi.backgroundColor = mau.terracottaSoft
        khungQuyDoi.layer.cornerRadius = 16
        khungQuyDoi.layer.borderWidth = 1
        khungQuyDoi.layer.borderColor = mau.terracottaBorder.cgColor

        iconQuyDoi.contentMode = .scaleAspectFit
        iconQuyDoi.translatesAutoresizingMaskIntoConstraints = false
        iconQuyDoi.widthAnchor.constraint(equalToConstant: 16).isActive = true
        iconQuyDoi.heightAnchor.constraint(equalToConstant: 16).isActive = true

        nhanQuyDoiChinh.font = .systemFont(ofSize: 14.5, weight: .bold)
        nhanQuyDoiChinh.numberOfLines = 0

        let hangQDChinh = UIStackView(arrangedSubviews: [iconQuyDoi, nhanQuyDoiChinh])
        hangQDChinh.axis = .horizontal
        hangQDChinh.spacing = 7
        hangQDChinh.alignment = .center

        nhanQuyDoiPhu.font = .systemFont(ofSize: 12)
        nhanQuyDoiPhu.numberOfLines = 0

        let stQD = UIStackView(arrangedSubviews: [hangQDChinh, nhanQuyDoiPhu])
        stQD.axis = .vertical
        stQD.spacing = 4
        stQD.translatesAutoresizingMaskIntoConstraints = false
        khungQuyDoi.addSubview(stQD)
        NSLayoutConstraint.activate([
            stQD.topAnchor.constraint(equalTo: khungQuyDoi.topAnchor, constant: 12),
            stQD.bottomAnchor.constraint(equalTo: khungQuyDoi.bottomAnchor, constant: -12),
            stQD.leadingAnchor.constraint(equalTo: khungQuyDoi.leadingAnchor, constant: 14),
            stQD.trailingAnchor.constraint(equalTo: khungQuyDoi.trailingAnchor, constant: -14)
        ])

        // 4. Tùy chọn lặp & nhắc nhở
        congTacLapHangNam.addTarget(self, action: #selector(capNhatQuyDoiTrucTiep), for: .valueChanged)
        let theTuyChon = UIView()
        theTuyChon.backgroundColor = mau.nenThe
        theTuyChon.layer.cornerRadius = 16
        theTuyChon.layer.borderWidth = 1
        theTuyChon.layer.borderColor = mau.vien.cgColor

        let vach = UIView()
        vach.backgroundColor = mau.vien
        vach.heightAnchor.constraint(equalToConstant: 1).isActive = true

        let stTC = UIStackView(arrangedSubviews: [
            taoHangCongTac("Lặp lại hàng năm", symbol: "repeat", sw: congTacLapHangNam),
            vach,
            taoHangCongTac("Nhắc đầu tháng & trước 2 ngày", symbol: "bell", sw: congTacBatNhac)
        ])
        stTC.axis = .vertical
        stTC.spacing = 10
        stTC.translatesAutoresizingMaskIntoConstraints = false
        theTuyChon.addSubview(stTC)
        NSLayoutConstraint.activate([
            stTC.topAnchor.constraint(equalTo: theTuyChon.topAnchor, constant: 12),
            stTC.bottomAnchor.constraint(equalTo: theTuyChon.bottomAnchor, constant: -12),
            stTC.leadingAnchor.constraint(equalTo: theTuyChon.leadingAnchor, constant: 14),
            stTC.trailingAnchor.constraint(equalTo: theTuyChon.trailingAnchor, constant: -14)
        ])

        // 5. Ghi chú
        oGhiChu.backgroundColor = mau.nenThe
        oGhiChu.textColor = mau.chuChinh
        oGhiChu.font = .systemFont(ofSize: 14.5)
        oGhiChu.layer.cornerRadius = 16
        oGhiChu.layer.borderWidth = 1
        oGhiChu.layer.borderColor = mau.vien.cgColor
        oGhiChu.textContainerInset = UIEdgeInsets(top: 12, left: 10, bottom: 12, right: 10)
        oGhiChu.inputAccessoryView = thanhDone
        oGhiChu.heightAnchor.constraint(equalToConstant: 96).isActive = true

        [
            taoTieuDeNho("TÊN NGÀY GIỖ / SỰ KIỆN"),
            oTen,
            taoTieuDeNho("PHÂN LOẠI"),
            hangLoai,
            taoTieuDeNho("NGÀY DIỄN RA (TỰ ĐỘNG ĐỔI ÂM ↔ DƯƠNG)"),
            thanhChonHeLich,
            theNhapAm,
            theNhapDuong,
            khungQuyDoi,
            theTuyChon,
            taoTieuDeNho("GHI CHÚ THÊM"),
            oGhiChu
        ].forEach { ngan.addArrangedSubview($0) }

        if suKienCu != nil {
            let nutXoa = UIButton(type: .system)
            nutXoa.setTitle("🗑️ Xóa sự kiện này", for: .normal)
            nutXoa.setTitleColor(mau.terracotta, for: .normal)
            nutXoa.titleLabel?.font = .systemFont(ofSize: 14.5, weight: .semibold)
            nutXoa.backgroundColor = mau.terracottaSoft
            nutXoa.layer.cornerRadius = 15
            nutXoa.layer.borderWidth = 1
            nutXoa.layer.borderColor = mau.terracottaBorder.cgColor
            nutXoa.heightAnchor.constraint(equalToConstant: 46).isActive = true
            nutXoa.addTarget(self, action: #selector(bamXoaSuKien), for: .touchUpInside)
            ngan.addArrangedSubview(nutXoa)
        }
    }

    private func taoTieuDeNho(_ chu: String) -> UILabel {
        let lb = UILabel()
        lb.text = chu
        lb.font = .systemFont(ofSize: 11, weight: .bold)
        lb.textColor = MauNgayGio.hienTai.chuPhu
        return lb
    }

    private func taoCot(_ nhan: String, _ tf: UITextField) -> UIStackView {
        let lb = UILabel()
        lb.text = nhan
        lb.font = .systemFont(ofSize: 11, weight: .semibold)
        lb.textColor = MauNgayGio.hienTai.chuPhu
        lb.textAlignment = .center
        let st = UIStackView(arrangedSubviews: [lb, tf])
        st.axis = .vertical
        st.spacing = 4
        return st
    }

    private func taoHangCongTac(_ ten: String, symbol: String, sw: UISwitch) -> UIStackView {
        let mau = MauNgayGio.hienTai
        let iv = UIImageView(image: UIImage(systemName: symbol))
        iv.tintColor = mau.chuPhu
        iv.contentMode = .scaleAspectFit
        iv.widthAnchor.constraint(equalToConstant: 16).isActive = true
        iv.heightAnchor.constraint(equalToConstant: 16).isActive = true

        let lb = UILabel()
        lb.text = ten
        lb.font = .systemFont(ofSize: 14, weight: .medium)
        lb.textColor = mau.chuChinh

        let trai = UIStackView(arrangedSubviews: [iv, lb])
        trai.axis = .horizontal
        trai.spacing = 10
        trai.alignment = .center

        sw.onTintColor = mau.terracotta
        sw.transform = CGAffineTransform(scaleX: 0.85, y: 0.85)

        let h = UIStackView(arrangedSubviews: [trai, sw])
        h.axis = .horizontal
        h.distribution = .equalSpacing
        h.alignment = .center
        return h
    }

    private func napDuLieuBanDau() {
        let homNay = Date()
        let amHomNay = LichAmVietNam.doiDuongSangAm(homNay)

        if let cu = suKienCu {
            oTen.text = cu.tenSuKien
            loaiDangChon = cu.loaiSuKien
            dangChonHeAm = cu.laAmLich
            congTacLapHangNam.isOn = cu.lapHangNam
            congTacBatNhac.isOn = cu.batNhacNho
            oGhiChu.text = cu.ghiChu

            if cu.laAmLich {
                oNgayAm.text = "\(cu.ngay)"
                oThangAm.text = "\(cu.thang)"
                let namRef = cu.namCuThe ?? amHomNay.nam
                oNamAm.text = "\(namRef)"
                congTacNhuan.isOn = cu.laThangNhuan
                if let kq = LichAmVietNam.doiAmSangDate(ngayAm: cu.ngay, thangAm: cu.thang, namAm: namRef, laThangNhuan: cu.laThangNhuan) {
                    chonNgayDuong.date = kq.date
                } else {
                    chonNgayDuong.date = homNay
                }
            } else {
                var comp = DateComponents()
                comp.year = cu.namCuThe ?? TienIchLich.lich.component(.year, from: homNay)
                comp.month = cu.thang
                comp.day = cu.ngay
                let d = TienIchLich.lich.date(from: comp) ?? homNay
                chonNgayDuong.date = d
                let am = LichAmVietNam.doiDuongSangAm(d)
                oNgayAm.text = "\(am.ngay)"
                oThangAm.text = "\(am.thang)"
                oNamAm.text = "\(am.nam)"
                congTacNhuan.isOn = am.laThangNhuan
            }
        } else {
            loaiDangChon = goiYAmLich ? .ngayGio : .sinhNhat
            dangChonHeAm = goiYAmLich
            congTacLapHangNam.isOn = true
            congTacBatNhac.isOn = true

            if let am = ngayAmMacDinh {
                oNgayAm.text = "\(am.ngay)"
                oThangAm.text = "\(am.thang)"
                oNamAm.text = "\(am.nam)"
                congTacNhuan.isOn = am.laThangNhuan
                if let kq = LichAmVietNam.doiAmSangDate(ngayAm: am.ngay, thangAm: am.thang, namAm: am.nam, laThangNhuan: am.laThangNhuan) {
                    chonNgayDuong.date = kq.date
                } else {
                    chonNgayDuong.date = homNay
                }
            } else {
                let d = ngayDuongMacDinh ?? homNay
                chonNgayDuong.date = d
                let am = LichAmVietNam.doiDuongSangAm(d)
                oNgayAm.text = "\(am.ngay)"
                oThangAm.text = "\(am.thang)"
                oNamAm.text = "\(am.nam)"
                congTacNhuan.isOn = am.laThangNhuan
            }
        }
        capNhatChonLoai()
    }

    private func capNhatChonLoai() {
        for nut in cacNutLoai {
            nut.dangChon = (nut.loai == loaiDangChon)
        }
    }

    @objc private func bamChonLoai(_ sender: NutPhanLoaiCard) {
        loaiDangChon = sender.loai
        capNhatChonLoai()
        guard suKienCu == nil else { return }
        if loaiDangChon == .ngayGio && !dangChonHeAm {
            chonHeAm()
        } else if loaiDangChon == .sinhNhat && dangChonHeAm {
            chonHeDuong()
        }
    }

    @objc private func chonHeAm() {
        view.endEditing(true)
        if !dangChonHeAm {
            let am = LichAmVietNam.doiDuongSangAm(chonNgayDuong.date)
            oNgayAm.text = "\(am.ngay)"
            oThangAm.text = "\(am.thang)"
            oNamAm.text = "\(am.nam)"
            congTacNhuan.isOn = am.laThangNhuan
        }
        dangChonHeAm = true
        capNhatHienThiHeLich()
        capNhatQuyDoiTrucTiep()
    }

    @objc private func chonHeDuong() {
        view.endEditing(true)
        if dangChonHeAm {
            let ngay = Int(oNgayAm.text ?? "") ?? 1
            let thang = Int(oThangAm.text ?? "") ?? 1
            let nam = Int(oNamAm.text ?? "") ?? TienIchLich.lich.component(.year, from: Date())
            if let kq = LichAmVietNam.doiAmSangDate(ngayAm: ngay, thangAm: thang, namAm: nam, laThangNhuan: congTacNhuan.isOn) {
                chonNgayDuong.date = kq.date
            }
        }
        dangChonHeAm = false
        capNhatHienThiHeLich()
        capNhatQuyDoiTrucTiep()
    }

    private func capNhatHienThiHeLich() {
        let mau = MauNgayGio.hienTai
        theNhapAm.isHidden = !dangChonHeAm
        theNhapDuong.isHidden = dangChonHeAm

        func style(_ b: UIButton, active: Bool, iconColor: UIColor) {
            b.backgroundColor = active ? mau.nenThe : .clear
            b.tintColor = active ? iconColor : mau.chuPhu
            b.configuration?.baseForegroundColor = active ? mau.chuChinh : mau.chuPhu
            b.layer.shadowColor = UIColor.black.cgColor
            b.layer.shadowOpacity = (active && !mau.laToi) ? 0.08 : 0.0
            b.layer.shadowRadius = 4
            b.layer.shadowOffset = CGSize(width: 0, height: 1)
        }
        style(nutHeAm, active: dangChonHeAm, iconColor: mau.terracotta)
        style(nutHeDuong, active: !dangChonHeAm, iconColor: mau.amberGold)
    }

    @objc private func capNhatQuyDoiTrucTiep() {
        let mau = MauNgayGio.hienTai

        if dangChonHeAm {
            iconQuyDoi.image = UIImage(systemName: "sun.max.fill")
            iconQuyDoi.tintColor = mau.amberGold

            let ngay = Int(oNgayAm.text?.trimmingCharacters(in: .whitespaces) ?? "") ?? 0
            let thang = Int(oThangAm.text?.trimmingCharacters(in: .whitespaces) ?? "") ?? 0
            let namNhap = Int(oNamAm.text?.trimmingCharacters(in: .whitespaces) ?? "") ?? LichAmVietNam.doiDuongSangAm(Date()).nam

            guard (1...30).contains(ngay), (1...12).contains(thang), (1900...2100).contains(namNhap) else {
                nhanQuyDoiChinh.text = "Nhập ngày (1–30) và tháng (1–12) Âm lịch"
                nhanQuyDoiChinh.textColor = mau.chuPhu
                nhanQuyDoiPhu.text = "Ngày Dương lịch tương ứng sẽ tự động hiện tại đây."
                nhanQuyDoiPhu.textColor = mau.chuPhu
                return
            }

            let skTam = SuKienNam(
                tenSuKien: "",
                loaiSuKien: loaiDangChon,
                laAmLich: true,
                ngay: ngay,
                thang: thang,
                laThangNhuan: congTacNhuan.isOn,
                lapHangNam: congTacLapHangNam.isOn,
                namCuThe: congTacLapHangNam.isOn ? nil : namNhap
            )

            if let sapToi = skTam.ngayDuongDienRa(tu: Date()) {
                let thu = TienIchLich.thuVietNam(sapToi.ngayDuong)
                let duongStr = TienIchLich.dinhDangNgayViet.string(from: sapToi.ngayDuong)
                nhanQuyDoiChinh.text = "Đổi sang Dương: \(thu), \(duongStr)"
                nhanQuyDoiChinh.textColor = mau.terracotta
                let conLai = sapToi.soNgayConLai >= 0 ? "Còn \(sapToi.soNgayConLai) ngày" : "Đã qua \(-sapToi.soNgayConLai) ngày"
                nhanQuyDoiPhu.text = "Kỳ gần nhất: \(sapToi.ngayAm.chuoiDayDu) (\(LichAmVietNam.tenCanChiNam(sapToi.ngayAm.nam))) • \(conLai)"
                nhanQuyDoiPhu.textColor = mau.chuPhu
            } else {
                nhanQuyDoiChinh.text = "Không đổi được sang Dương lịch"
                nhanQuyDoiChinh.textColor = mau.terracotta
                nhanQuyDoiPhu.text = "Kiểm tra lại ngày/tháng nhuận của năm \(namNhap)."
                nhanQuyDoiPhu.textColor = mau.chuPhu
            }
        } else {
            iconQuyDoi.image = UIImage(systemName: "moon.fill")
            iconQuyDoi.tintColor = mau.terracotta

            let d = chonNgayDuong.date
            let am = LichAmVietNam.doiDuongSangAm(d)
            let thu = TienIchLich.thuVietNam(d)
            let duongStr = TienIchLich.dinhDangNgayViet.string(from: d)
            nhanQuyDoiChinh.text = "Đổi sang Âm: \(am.chuoiDayDu)"
            nhanQuyDoiChinh.textColor = mau.terracotta
            nhanQuyDoiPhu.text = "Năm \(LichAmVietNam.tenCanChiNam(am.nam)) • Dương lịch: \(thu), \(duongStr)"
            nhanQuyDoiPhu.textColor = mau.chuPhu
        }
    }

    @objc private func dong() {
        dismiss(animated: true)
    }

    @objc private func bamXoaSuKien() {
        guard let cu = suKienCu else { return }
        let alert = UIAlertController(title: "Xóa sự kiện?", message: "Bạn có chắc muốn xóa \"\(cu.tenSuKien)\" không?", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Hủy", style: .cancel))
        alert.addAction(UIAlertAction(title: "Xóa", style: .destructive) { [weak self] _ in
            var ds = KhoDuLieu.dungChung.danhSachSuKienNam
            ds.removeAll { $0.id == cu.id }
            KhoDuLieu.dungChung.luuDanhSachSuKienNam(ds)
            self?.dismiss(animated: true, completion: self?.khiLuu)
        })
        present(alert, animated: true)
    }

    @objc private func luu() {
        view.endEditing(true)
        let ten = oTen.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        guard !ten.isEmpty else {
            baoLoi("Thiếu tên sự kiện", "Vui lòng nhập tên ngày giỗ hoặc sự kiện trước khi lưu.")
            return
        }

        let lap = congTacLapHangNam.isOn
        let batNhac = congTacBatNhac.isOn
        let ghiChu = oGhiChu.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""

        let ngayLuu: Int
        let thangLuu: Int
        let nhuanLuu: Bool
        let namCuTheLuu: Int?

        if dangChonHeAm {
            guard let n = Int(oNgayAm.text?.trimmingCharacters(in: .whitespaces) ?? ""), (1...30).contains(n),
                  let t = Int(oThangAm.text?.trimmingCharacters(in: .whitespaces) ?? ""), (1...12).contains(t) else {
                baoLoi("Ngày Âm lịch chưa hợp lệ", "Vui lòng nhập Ngày từ 1–30 và Tháng từ 1–12.")
                return
            }
            let namNhap = Int(oNamAm.text?.trimmingCharacters(in: .whitespaces) ?? "") ?? LichAmVietNam.doiDuongSangAm(Date()).nam
            if !lap && (namNhap < 1900 || namNhap > 2100) {
                baoLoi("Năm chưa hợp lệ", "Vui lòng nhập năm từ 1900 đến 2100.")
                return
            }
            if !lap && congTacNhuan.isOn {
                if LichAmVietNam.doiAmSangDate(ngayAm: n, thangAm: t, namAm: namNhap, laThangNhuan: true) == nil {
                    baoLoi("Tháng nhuận không tồn tại", "Năm \(namNhap) không có tháng \(t) nhuận.")
                    return
                }
            }
            ngayLuu = n
            thangLuu = t
            nhuanLuu = congTacNhuan.isOn
            namCuTheLuu = lap ? nil : namNhap
        } else {
            let tp = TienIchLich.lich.dateComponents([.year, .month, .day], from: chonNgayDuong.date)
            ngayLuu = tp.day ?? 1
            thangLuu = tp.month ?? 1
            nhuanLuu = false
            namCuTheLuu = lap ? nil : (tp.year ?? TienIchLich.lich.component(.year, from: Date()))
        }

        let skMoi = SuKienNam(
            id: suKienCu?.id ?? UUID().uuidString,
            tenSuKien: ten,
            loaiSuKien: loaiDangChon,
            laAmLich: dangChonHeAm,
            ngay: ngayLuu,
            thang: thangLuu,
            laThangNhuan: nhuanLuu,
            lapHangNam: lap,
            namCuThe: namCuTheLuu,
            ghiChu: ghiChu,
            batNhacNho: batNhac
        )

        var ds = KhoDuLieu.dungChung.danhSachSuKienNam
        if let cu = suKienCu, let idx = ds.firstIndex(where: { $0.id == cu.id }) {
            ds[idx] = skMoi
        } else {
            ds.append(skMoi)
        }
        KhoDuLieu.dungChung.luuDanhSachSuKienNam(ds)
        dismiss(animated: true, completion: khiLuu)
    }

    private func baoLoi(_ tieuDe: String, _ noiDung: String) {
        let alert = UIAlertController(title: tieuDe, message: noiDung, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Đóng", style: .default))
        present(alert, animated: true)
    }
}
