import UIKit

// MARK: - Ô hiển thị từng Ngày giỗ / Sự kiện trong năm

private final class OSuKienNam: UITableViewCell {
    static let ma = "OSuKienNam"

    private let theNen = UIView()
    private let huyHieuConLai = UIView()
    private let nhanSoNgay = UILabel()
    private let nhanDonVi = UILabel()
    private let nhanTen = UILabel()
    private let nhanNgayChinh = UILabel()
    private let nhanNgayPhu = UILabel()
    private let nhanGhiChu = UILabel()
    private let nhanNhac = UILabel()

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        selectionStyle = .none
        backgroundColor = .clear
        contentView.backgroundColor = .clear

        theNen.layer.cornerRadius = 14
        theNen.layer.borderWidth = 1
        theNen.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(theNen)

        huyHieuConLai.layer.cornerRadius = 12
        huyHieuConLai.translatesAutoresizingMaskIntoConstraints = false
        theNen.addSubview(huyHieuConLai)

        nhanSoNgay.font = .systemFont(ofSize: 17, weight: .bold)
        nhanSoNgay.textAlignment = .center
        nhanDonVi.font = .systemFont(ofSize: 10, weight: .semibold)
        nhanDonVi.textAlignment = .center

        let cotHuyHieu = UIStackView(arrangedSubviews: [nhanSoNgay, nhanDonVi])
        cotHuyHieu.axis = .vertical
        cotHuyHieu.spacing = 1
        cotHuyHieu.translatesAutoresizingMaskIntoConstraints = false
        huyHieuConLai.addSubview(cotHuyHieu)

        nhanTen.font = .systemFont(ofSize: 15.5, weight: .bold)
        nhanTen.numberOfLines = 2

        nhanNgayChinh.font = .systemFont(ofSize: 13, weight: .semibold)
        nhanNgayChinh.numberOfLines = 1

        nhanNgayPhu.font = .systemFont(ofSize: 12.5, weight: .regular)
        nhanNgayPhu.numberOfLines = 1

        nhanGhiChu.font = .systemFont(ofSize: 12)
        nhanGhiChu.numberOfLines = 2

        nhanNhac.font = .systemFont(ofSize: 11, weight: .medium)
        nhanNhac.numberOfLines = 1

        let cotThongTin = UIStackView(arrangedSubviews: [nhanTen, nhanNgayChinh, nhanNgayPhu, nhanGhiChu, nhanNhac])
        cotThongTin.axis = .vertical
        cotThongTin.spacing = 3
        cotThongTin.translatesAutoresizingMaskIntoConstraints = false
        theNen.addSubview(cotThongTin)

        NSLayoutConstraint.activate([
            theNen.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 5),
            theNen.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -5),
            theNen.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 12),
            theNen.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -12),

            huyHieuConLai.leadingAnchor.constraint(equalTo: theNen.leadingAnchor, constant: 10),
            huyHieuConLai.centerYAnchor.constraint(equalTo: theNen.centerYAnchor),
            huyHieuConLai.widthAnchor.constraint(equalToConstant: 56),
            huyHieuConLai.heightAnchor.constraint(equalToConstant: 56),

            cotHuyHieu.centerXAnchor.constraint(equalTo: huyHieuConLai.centerXAnchor),
            cotHuyHieu.centerYAnchor.constraint(equalTo: huyHieuConLai.centerYAnchor),
            cotHuyHieu.leadingAnchor.constraint(greaterThanOrEqualTo: huyHieuConLai.leadingAnchor, constant: 3),
            cotHuyHieu.trailingAnchor.constraint(lessThanOrEqualTo: huyHieuConLai.trailingAnchor, constant: -3),

            cotThongTin.topAnchor.constraint(equalTo: theNen.topAnchor, constant: 10),
            cotThongTin.bottomAnchor.constraint(equalTo: theNen.bottomAnchor, constant: -10),
            cotThongTin.leadingAnchor.constraint(equalTo: huyHieuConLai.trailingAnchor, constant: 12),
            cotThongTin.trailingAnchor.constraint(equalTo: theNen.trailingAnchor, constant: -12),

            theNen.heightAnchor.constraint(greaterThanOrEqualToConstant: 78)
        ])
    }

    required init?(coder: NSCoder) {
        fatalError("Khong ho tro coder")
    }

    func cauHinh(suKien: SuKienNam, ketQua: (ngayDuong: Date, ngayAm: NgayAmLich, soNgayConLai: Int, daDieuChinhNgay: Bool)?) {
        let mau = KhoDuLieu.dungChung.mauSac
        theNen.backgroundColor = mau.card
        theNen.layer.borderColor = mau.border.cgColor

        nhanTen.text = "\(suKien.loaiSuKien.bieuTuongEmoji) \(suKien.tenSuKien)"
        nhanTen.textColor = mau.text

        if let kq = ketQua {
            let soNgay = kq.soNgayConLai
            let mauNhan: UIColor
            if soNgay < 0 {
                nhanSoNgay.text = "Qua"
                nhanDonVi.text = "\(-soNgay) ngày"
                mauNhan = mau.subText
            } else if soNgay == 0 {
                nhanSoNgay.text = "Hôm"
                nhanDonVi.text = "nay!"
                mauNhan = mau.error
            } else if soNgay <= 2 {
                nhanSoNgay.text = "\(soNgay)"
                nhanDonVi.text = "ngày nữa"
                mauNhan = mau.error
            } else if soNgay <= 7 {
                nhanSoNgay.text = "\(soNgay)"
                nhanDonVi.text = "ngày nữa"
                mauNhan = mau.xuongCanAccent
            } else {
                nhanSoNgay.text = "\(soNgay)"
                nhanDonVi.text = "ngày nữa"
                mauNhan = mau.primary
            }

            huyHieuConLai.backgroundColor = mauNhan.withAlphaComponent(0.14)
            nhanSoNgay.textColor = mauNhan
            nhanDonVi.textColor = mauNhan

            let thu = TienIchLich.thuVietNam(kq.ngayDuong)
            let chuoiDuong = TienIchLich.dinhDangNgayViet.string(from: kq.ngayDuong)
            let chuoiAm = kq.ngayAm.chuoiDayDu

            if suKien.laAmLich {
                let luuY29 = kq.daDieuChinhNgay ? " (tháng thiếu)" : ""
                nhanNgayChinh.text = "🌙 Âm lịch: \(suKien.chuoiNgayGoc)\(luuY29)"
                nhanNgayChinh.textColor = mau.xuongCanAccent
                nhanNgayPhu.text = "☀️ Dương lịch: \(thu), \(chuoiDuong)"
                nhanNgayPhu.textColor = mau.text
            } else {
                nhanNgayChinh.text = "☀️ Dương lịch: \(thu), \(chuoiDuong)"
                nhanNgayChinh.textColor = mau.primary
                nhanNgayPhu.text = "🌙 Âm lịch: \(chuoiAm)"
                nhanNgayPhu.textColor = mau.subText
            }
        } else {
            huyHieuConLai.backgroundColor = mau.iconBg
            nhanSoNgay.text = "--"
            nhanDonVi.text = ""
            nhanSoNgay.textColor = mau.subText
            nhanDonVi.textColor = mau.subText
            nhanNgayChinh.text = suKien.laAmLich ? "🌙 Âm lịch: \(suKien.chuoiNgayGoc)" : "☀️ Dương lịch: \(suKien.chuoiNgayGoc)"
            nhanNgayChinh.textColor = mau.text
            nhanNgayPhu.text = "Không xác định được ngày dương tương ứng"
            nhanNgayPhu.textColor = mau.error
        }

        let gc = suKien.ghiChu.trimmingCharacters(in: .whitespacesAndNewlines)
        nhanGhiChu.isHidden = gc.isEmpty
        nhanGhiChu.text = "📝 \(gc)"
        nhanGhiChu.textColor = mau.subText

        let lapChu = suKien.lapHangNam ? "Lặp hàng năm" : "Một lần"
        if suKien.batNhacNho && KhoDuLieu.dungChung.caiDat.batThongBaoSuKienNam {
            nhanNhac.text = "🔔 Báo đầu tháng & trước 2 ngày • \(lapChu)"
            nhanNhac.textColor = mau.success
        } else {
            nhanNhac.text = "🔕 Đang tắt nhắc nhở • \(lapChu)"
            nhanNhac.textColor = mau.subText
        }
    }
}

// MARK: - Màn hình chính Tab Ngày Giỗ & Sự Kiện

final class ManHinhNgayGioSuKien: UIViewController, UITableViewDataSource, UITableViewDelegate {
    private let bang = UITableView(frame: .zero, style: .plain)

    // Thành phần Header (Hôm nay + Đổi ngày Âm ↔ Dương + Bộ lọc)
    private let khungHeader = UIView()
    private let nganHeader = UIStackView()

    // Card Hôm nay
    private let theHomNay = UIView()
    private let nhanDuongHomNay = UILabel()
    private let nhanAmHomNay = UILabel()
    private let nhanThongKeThang = UILabel()

    // Card Đổi ngày Âm ↔ Dương
    private let theDoiNgay = UIView()
    private let nutThuGonDoiNgay = UIButton(type: .system)
    private let khungNoiDungDoiNgay = UIStackView()
    private let chonChieuDoi = UISegmentedControl(items: ["☀️ Dương → Âm", "🌙 Âm → Dương"])
    private let nhomNhapDuong = UIStackView()
    private let chonNgayDuong = UIDatePicker()
    private let nhomNhapAm = UIStackView()
    private let oNgayAm = UITextField()
    private let oThangAm = UITextField()
    private let oNamAm = UITextField()
    private let congTacNhuan = UISwitch()
    private let nhanGoiYNhuan = UILabel()
    private let khungKetQuaDoi = UIView()
    private let nhanKetQuaChinh = UILabel()
    private let nhanKetQuaPhu = UILabel()
    private let nutTaoTuDoiNgay = UIButton(type: .system)

    // Bộ lọc danh sách
    private let chonBoLoc = UISegmentedControl(items: ["Tất cả", "Tháng này", "Ngày giỗ", "Sự kiện"])
    private let nhanTrong = UILabel()

    private var dangMoDoiNgay: Bool = true
    private var danhSachHienThi: [(suKien: SuKienNam, ketQua: (ngayDuong: Date, ngayAm: NgayAmLich, soNgayConLai: Int, daDieuChinhNgay: Bool)?)] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        navigationItem.title = "Ngày Giỗ & Sự Kiện"

        let nutThem = UIBarButtonItem(
            image: UIImage(systemName: "plus.circle.fill"),
            style: .plain,
            target: self,
            action: #selector(bamThemMoi)
        )
        let nutThongBao = UIBarButtonItem(
            image: UIImage(systemName: "bell.badge.fill"),
            style: .plain,
            target: self,
            action: #selector(bamTuyChonThongBao)
        )
        navigationItem.rightBarButtonItems = [nutThem, nutThongBao]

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

    // MARK: - Khởi tạo giao diện

    private func taoGiaoDien() {
        bang.dataSource = self
        bang.delegate = self
        bang.backgroundColor = .clear
        bang.separatorStyle = .none
        bang.keyboardDismissMode = .onDrag
        bang.register(OSuKienNam.self, forCellReuseIdentifier: OSuKienNam.ma)
        bang.contentInset = UIEdgeInsets(top: 0, left: 0, bottom: 28, right: 0)
        bang.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(bang)

        NSLayoutConstraint.activate([
            bang.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            bang.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            bang.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            bang.trailingAnchor.constraint(equalTo: view.trailingAnchor)
        ])

        nganHeader.axis = .vertical
        nganHeader.spacing = 10
        nganHeader.translatesAutoresizingMaskIntoConstraints = false
        khungHeader.addSubview(nganHeader)

        NSLayoutConstraint.activate([
            nganHeader.topAnchor.constraint(equalTo: khungHeader.topAnchor, constant: 10),
            nganHeader.bottomAnchor.constraint(equalTo: khungHeader.bottomAnchor, constant: -8),
            nganHeader.leadingAnchor.constraint(equalTo: khungHeader.leadingAnchor, constant: 12),
            nganHeader.trailingAnchor.constraint(equalTo: khungHeader.trailingAnchor, constant: -12)
        ])

        taoTheHomNay()
        taoTheDoiNgay()

        chonBoLoc.selectedSegmentIndex = 0
        chonBoLoc.addTarget(self, action: #selector(khiDoiBoLoc), for: .valueChanged)

        nganHeader.addArrangedSubview(theHomNay)
        nganHeader.addArrangedSubview(theDoiNgay)
        nganHeader.addArrangedSubview(chonBoLoc)

        bang.tableHeaderView = khungHeader

        nhanTrong.font = .italicSystemFont(ofSize: 14)
        nhanTrong.textAlignment = .center
        nhanTrong.numberOfLines = 0
        nhanTrong.frame = CGRect(x: 0, y: 0, width: 300, height: 100)
    }

    private func taoTheHomNay() {
        theHomNay.layer.cornerRadius = 14
        theHomNay.layer.borderWidth = 1

        nhanDuongHomNay.font = .systemFont(ofSize: 16, weight: .bold)
        nhanDuongHomNay.numberOfLines = 1

        nhanAmHomNay.font = .systemFont(ofSize: 14, weight: .semibold)
        nhanAmHomNay.numberOfLines = 2

        nhanThongKeThang.font = .systemFont(ofSize: 12.5, weight: .medium)
        nhanThongKeThang.numberOfLines = 2

        let st = UIStackView(arrangedSubviews: [nhanDuongHomNay, nhanAmHomNay, nhanThongKeThang])
        st.axis = .vertical
        st.spacing = 4
        st.translatesAutoresizingMaskIntoConstraints = false
        theHomNay.addSubview(st)

        NSLayoutConstraint.activate([
            st.topAnchor.constraint(equalTo: theHomNay.topAnchor, constant: 12),
            st.bottomAnchor.constraint(equalTo: theHomNay.bottomAnchor, constant: -12),
            st.leadingAnchor.constraint(equalTo: theHomNay.leadingAnchor, constant: 14),
            st.trailingAnchor.constraint(equalTo: theHomNay.trailingAnchor, constant: -14)
        ])
    }

    private func taoTheDoiNgay() {
        theDoiNgay.layer.cornerRadius = 14
        theDoiNgay.layer.borderWidth = 1

        nutThuGonDoiNgay.contentHorizontalAlignment = .left
        nutThuGonDoiNgay.titleLabel?.font = .systemFont(ofSize: 14.5, weight: .bold)
        nutThuGonDoiNgay.addTarget(self, action: #selector(bamThuGonDoiNgay), for: .touchUpInside)

        khungNoiDungDoiNgay.axis = .vertical
        khungNoiDungDoiNgay.spacing = 10

        chonChieuDoi.selectedSegmentIndex = 0
        chonChieuDoi.addTarget(self, action: #selector(khiDoiChieuConvert), for: .valueChanged)

        // Nhóm Dương -> Âm
        let lbChonDuong = UILabel()
        lbChonDuong.text = "Chọn ngày Dương:"
        lbChonDuong.font = .systemFont(ofSize: 13.5, weight: .medium)
        lbChonDuong.tag = 901

        chonNgayDuong.datePickerMode = .date
        chonNgayDuong.preferredDatePickerStyle = .compact
        chonNgayDuong.locale = Locale(identifier: "vi_VN")
        chonNgayDuong.calendar = TienIchLich.lich
        chonNgayDuong.addTarget(self, action: #selector(capNhatKetQuaDoiNgay), for: .valueChanged)

        nhomNhapDuong.axis = .horizontal
        nhomNhapDuong.distribution = .equalSpacing
        nhomNhapDuong.alignment = .center
        nhomNhapDuong.addArrangedSubview(lbChonDuong)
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

        func cauHinhONhapSo(_ tf: UITextField, placeholder: String) {
            tf.borderStyle = .roundedRect
            tf.keyboardType = .numberPad
            tf.textAlignment = .center
            tf.font = .systemFont(ofSize: 15, weight: .semibold)
            tf.placeholder = placeholder
            tf.inputAccessoryView = thanhDone
            tf.addTarget(self, action: #selector(capNhatKetQuaDoiNgay), for: .editingChanged)
        }

        cauHinhONhapSo(oNgayAm, placeholder: "Ngày")
        cauHinhONhapSo(oThangAm, placeholder: "Tháng")
        cauHinhONhapSo(oNamAm, placeholder: "Năm")

        let cotNgay = taoCotNhapCoNhan("Ngày ÂL (1-30)", field: oNgayAm)
        let cotThang = taoCotNhapCoNhan("Tháng ÂL (1-12)", field: oThangAm)
        let cotNam = taoCotNhapCoNhan("Năm ÂL", field: oNamAm)

        let hangNhapAm = UIStackView(arrangedSubviews: [cotNgay, cotThang, cotNam])
        hangNhapAm.axis = .horizontal
        hangNhapAm.distribution = .fillEqually
        hangNhapAm.spacing = 8

        let lbNhuan = UILabel()
        lbNhuan.text = "Tháng nhuận"
        lbNhuan.font = .systemFont(ofSize: 13, weight: .medium)
        lbNhuan.tag = 902

        congTacNhuan.transform = CGAffineTransform(scaleX: 0.82, y: 0.82)
        congTacNhuan.addTarget(self, action: #selector(capNhatKetQuaDoiNgay), for: .valueChanged)

        nhanGoiYNhuan.font = .systemFont(ofSize: 11.5)
        nhanGoiYNhuan.numberOfLines = 1
        nhanGoiYNhuan.textAlignment = .right

        let hangNhuan = UIStackView(arrangedSubviews: [lbNhuan, congTacNhuan, nhanGoiYNhuan])
        hangNhuan.axis = .horizontal
        hangNhuan.spacing = 8
        hangNhuan.alignment = .center

        nhomNhapAm.addArrangedSubview(hangNhapAm)
        nhomNhapAm.addArrangedSubview(hangNhuan)
        nhomNhapAm.isHidden = true

        // Khung hiển thị kết quả đổi ngày
        khungKetQuaDoi.layer.cornerRadius = 10
        khungKetQuaDoi.layer.borderWidth = 1

        nhanKetQuaChinh.font = .systemFont(ofSize: 15, weight: .bold)
        nhanKetQuaChinh.numberOfLines = 0

        nhanKetQuaPhu.font = .systemFont(ofSize: 12.5)
        nhanKetQuaPhu.numberOfLines = 0

        let stKQ = UIStackView(arrangedSubviews: [nhanKetQuaChinh, nhanKetQuaPhu])
        stKQ.axis = .vertical
        stKQ.spacing = 3
        stKQ.translatesAutoresizingMaskIntoConstraints = false
        khungKetQuaDoi.addSubview(stKQ)

        NSLayoutConstraint.activate([
            stKQ.topAnchor.constraint(equalTo: khungKetQuaDoi.topAnchor, constant: 10),
            stKQ.bottomAnchor.constraint(equalTo: khungKetQuaDoi.bottomAnchor, constant: -10),
            stKQ.leadingAnchor.constraint(equalTo: khungKetQuaDoi.leadingAnchor, constant: 12),
            stKQ.trailingAnchor.constraint(equalTo: khungKetQuaDoi.trailingAnchor, constant: -12)
        ])

        var cfgTao = UIButton.Configuration.tinted()
        cfgTao.title = "+ Tạo ngày giỗ / sự kiện từ ngày này"
        cfgTao.cornerStyle = .medium
        nutTaoTuDoiNgay.configuration = cfgTao
        nutTaoTuDoiNgay.heightAnchor.constraint(equalToConstant: 36).isActive = true
        nutTaoTuDoiNgay.addTarget(self, action: #selector(bamTaoTuDoiNgay), for: .touchUpInside)

        khungNoiDungDoiNgay.addArrangedSubview(chonChieuDoi)
        khungNoiDungDoiNgay.addArrangedSubview(nhomNhapDuong)
        khungNoiDungDoiNgay.addArrangedSubview(nhomNhapAm)
        khungNoiDungDoiNgay.addArrangedSubview(khungKetQuaDoi)
        khungNoiDungDoiNgay.addArrangedSubview(nutTaoTuDoiNgay)

        let stTong = UIStackView(arrangedSubviews: [nutThuGonDoiNgay, khungNoiDungDoiNgay])
        stTong.axis = .vertical
        stTong.spacing = 10
        stTong.translatesAutoresizingMaskIntoConstraints = false
        theDoiNgay.addSubview(stTong)

        NSLayoutConstraint.activate([
            stTong.topAnchor.constraint(equalTo: theDoiNgay.topAnchor, constant: 10),
            stTong.bottomAnchor.constraint(equalTo: theDoiNgay.bottomAnchor, constant: -12),
            stTong.leadingAnchor.constraint(equalTo: theDoiNgay.leadingAnchor, constant: 12),
            stTong.trailingAnchor.constraint(equalTo: theDoiNgay.trailingAnchor, constant: -12)
        ])
    }

    private func taoCotNhapCoNhan(_ tieuDe: String, field: UITextField) -> UIStackView {
        let lb = UILabel()
        lb.text = tieuDe
        lb.font = .systemFont(ofSize: 11, weight: .semibold)
        lb.textAlignment = .center
        lb.tag = 903

        let st = UIStackView(arrangedSubviews: [lb, field])
        st.axis = .vertical
        st.spacing = 4
        return st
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
        let mau = KhoDuLieu.dungChung.mauSac
        view.backgroundColor = mau.bg

        // Màu Card Hôm nay
        theHomNay.backgroundColor = mau.card
        theHomNay.layer.borderColor = mau.primary.withAlphaComponent(0.35).cgColor
        nhanDuongHomNay.textColor = mau.text
        nhanAmHomNay.textColor = mau.xuongCanAccent
        nhanThongKeThang.textColor = mau.subText

        // Màu Card Đổi ngày
        theDoiNgay.backgroundColor = mau.card
        theDoiNgay.layer.borderColor = mau.border.cgColor
        nutThuGonDoiNgay.setTitleColor(mau.primary, for: .normal)
        nutThuGonDoiNgay.setTitle(dangMoDoiNgay ? "🔄 Đổi ngày Âm ↔ Dương  ▾" : "🔄 Đổi ngày Âm ↔ Dương  ▸", for: .normal)
        khungNoiDungDoiNgay.isHidden = !dangMoDoiNgay

        khungKetQuaDoi.backgroundColor = mau.iconBg
        khungKetQuaDoi.layer.borderColor = mau.border.cgColor
        nhanKetQuaChinh.textColor = mau.text
        nhanKetQuaPhu.textColor = mau.subText
        nhanGoiYNhuan.textColor = mau.subText

        [oNgayAm, oThangAm, oNamAm].forEach {
            $0.backgroundColor = mau.iconBg
            $0.textColor = mau.text
        }
        apDungMauNhanPhu(trong: theDoiNgay, mauChu: mau.text, mauPhu: mau.subText)

        // Thông tin Hôm nay
        let homNay = Date()
        let amHomNay = LichAmVietNam.doiDuongSangAm(homNay)
        let thuHomNay = TienIchLich.thuVietNam(homNay)
        let duongStr = TienIchLich.dinhDangNgayViet.string(from: homNay)
        nhanDuongHomNay.text = "☀️ Hôm nay: \(thuHomNay), \(duongStr)"
        nhanAmHomNay.text = "🌙 Âm lịch: \(amHomNay.chuoiDayDu) (Năm \(LichAmVietNam.tenCanChiNam(amHomNay.nam)))"

        // Lọc & sắp xếp sự kiện
        let tatCa = KhoDuLieu.dungChung.danhSachSuKienNam
        let lich = TienIchLich.lich
        let tpHomNay = lich.dateComponents([.year, .month], from: homNay)

        var daTinh = tatCa.map { sk in
            (suKien: sk, ketQua: sk.ngayDuongDienRa(tu: homNay))
        }
        daTinh.sort { a, b in
            let sa = a.ketQua?.soNgayConLai ?? Int.max
            let sb = b.ketQua?.soNgayConLai ?? Int.max
            // Ưu tiên sự kiện sắp tới (>= 0) lên trước sự kiện đã qua (< 0)
            if (sa >= 0) != (sb >= 0) {
                return sa >= 0
            }
            if sa != sb {
                return sa < sb
            }
            return a.suKien.tenSuKien.localizedCaseInsensitiveCompare(b.suKien.tenSuKien) == .orderedAscending
        }

        let soTrongThang = daTinh.filter { item in
            guard let d = item.ketQua?.ngayDuong else { return false }
            let tp = lich.dateComponents([.year, .month], from: d)
            return tp.year == tpHomNay.year && tp.month == tpHomNay.month
        }.count

        let gioStr = TienIchLich.dinhDangGioPhut.string(from: KhoDuLieu.dungChung.caiDat.gioThongBaoSuKienNam)
        let ttBao = KhoDuLieu.dungChung.caiDat.batThongBaoSuKienNam
            ? "🔔 Nhắc đầu tháng & trước 2 ngày lúc \(gioStr)"
            : "🔕 Đang tắt thông báo sự kiện năm"
        nhanThongKeThang.text = "📌 Tháng \(tpHomNay.month ?? 1): \(soTrongThang) sự kiện • Tổng \(tatCa.count) mục\n\(ttBao)"

        switch chonBoLoc.selectedSegmentIndex {
        case 1: // Tháng này
            danhSachHienThi = daTinh.filter { item in
                guard let d = item.ketQua?.ngayDuong else { return false }
                let tp = lich.dateComponents([.year, .month], from: d)
                return tp.year == tpHomNay.year && tp.month == tpHomNay.month
            }
        case 2: // Ngày giỗ
            danhSachHienThi = daTinh.filter { $0.suKien.loaiSuKien == .ngayGio }
        case 3: // Sự kiện khác
            danhSachHienThi = daTinh.filter { $0.suKien.loaiSuKien != .ngayGio }
        default:
            danhSachHienThi = daTinh
        }

        capNhatKetQuaDoiNgay()

        if danhSachHienThi.isEmpty {
            nhanTrong.textColor = mau.subText
            nhanTrong.text = tatCa.isEmpty
                ? "Chưa có ngày giỗ hay sự kiện nào.\nBấm dấu + ở góc phải trên để thêm mới!"
                : "Không có sự kiện nào trong mục lọc này."
            bang.tableFooterView = nhanTrong
        } else {
            bang.tableFooterView = UIView(frame: .zero)
        }

        bang.reloadData()
        capNhatChieuCaoHeader()
    }

    private func apDungMauNhanPhu(trong viewGoc: UIView, mauChu: UIColor, mauPhu: UIColor) {
        for sub in viewGoc.subviews {
            if let lb = sub as? UILabel {
                if lb.tag == 901 || lb.tag == 902 {
                    lb.textColor = mauChu
                } else if lb.tag == 903 {
                    lb.textColor = mauPhu
                }
            }
            apDungMauNhanPhu(trong: sub, mauChu: mauChu, mauPhu: mauPhu)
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
        capNhatToanBo()
    }

    @objc private func khiDoiChieuConvert() {
        view.endEditing(true)
        let laDuongSangAm = (chonChieuDoi.selectedSegmentIndex == 0)
        nhomNhapDuong.isHidden = !laDuongSangAm
        nhomNhapAm.isHidden = laDuongSangAm
        capNhatKetQuaDoiNgay()
        capNhatChieuCaoHeader()
    }

    @objc private func capNhatKetQuaDoiNgay() {
        let mau = KhoDuLieu.dungChung.mauSac
        if chonChieuDoi.selectedSegmentIndex == 0 {
            // Dương -> Âm
            let d = chonNgayDuong.date
            let am = LichAmVietNam.doiDuongSangAm(d)
            let thu = TienIchLich.thuVietNam(d)
            let duongStr = TienIchLich.dinhDangNgayViet.string(from: d)
            let canChi = LichAmVietNam.tenCanChiNam(am.nam)
            let soNgayThang = LichAmVietNam.soNgayTrongThangAm(thangAm: am.thang, namAm: am.nam, laThangNhuan: am.laThangNhuan) ?? 29

            nhanKetQuaChinh.text = "🌙 Âm lịch: \(am.chuoiDayDu)"
            nhanKetQuaChinh.textColor = mau.xuongCanAccent
            nhanKetQuaPhu.text = "Năm \(canChi) • Tháng \(soNgayThang) ngày • Dương: \(thu), \(duongStr)"
            nhanKetQuaPhu.textColor = mau.subText
        } else {
            // Âm -> Dương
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

            guard (1...30).contains(ngay), (1...12).contains(thang), (1900...2100).contains(nam) else {
                nhanKetQuaChinh.text = "Nhập Ngày (1–30), Tháng (1–12), Năm (1900–2100)"
                nhanKetQuaChinh.textColor = mau.subText
                nhanKetQuaPhu.text = "Kết quả Dương lịch sẽ tự động hiện tại đây."
                nhanKetQuaPhu.textColor = mau.subText
                return
            }

            if let kq = LichAmVietNam.doiAmSangDate(ngayAm: ngay, thangAm: thang, namAm: nam, laThangNhuan: congTacNhuan.isOn) {
                let thu = TienIchLich.thuVietNam(kq.date)
                let duongStr = TienIchLich.dinhDangNgayViet.string(from: kq.date)
                let canChi = LichAmVietNam.tenCanChiNam(nam)
                nhanKetQuaChinh.text = "☀️ Dương lịch: \(thu), \(duongStr)"
                nhanKetQuaChinh.textColor = mau.primary
                if kq.daDieuChinhNgay {
                    nhanKetQuaPhu.text = "⚠️ Tháng \(thang)/\(nam) ÂL chỉ có 29 ngày (đã đổi theo ngày 29) • Năm \(canChi)"
                    nhanKetQuaPhu.textColor = mau.xuongCanAccent
                } else {
                    nhanKetQuaPhu.text = "Âm lịch: \(String(format: "%02d/%02d", ngay, thang))\(congTacNhuan.isOn ? " nhuận" : "")/\(nam) • Năm \(canChi)"
                    nhanKetQuaPhu.textColor = mau.subText
                }
            } else {
                nhanKetQuaChinh.text = "⚠️ Năm \(nam) không có tháng \(thang) nhuận"
                nhanKetQuaChinh.textColor = mau.error
                nhanKetQuaPhu.text = "Hãy tắt công tắc Tháng nhuận hoặc chọn đúng tháng nhuận của năm \(nam)."
                nhanKetQuaPhu.textColor = mau.subText
            }
        }
    }

    @objc private func khiDoiBoLoc() {
        capNhatToanBo()
    }

    @objc private func bamThemMoi() {
        moTrinhSoan(suKien: nil, goiYAmLich: true, ngayMacDinh: nil, amMacDinh: nil)
    }

    @objc private func bamTaoTuDoiNgay() {
        if chonChieuDoi.selectedSegmentIndex == 0 {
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
        present(nav, animated: true)
    }

    @objc private func bamTuyChonThongBao() {
        let cd = KhoDuLieu.dungChung.caiDat
        let gioStr = TienIchLich.dinhDangGioPhut.string(from: cd.gioThongBaoSuKienNam)
        let tt = cd.batThongBaoSuKienNam ? "Đang BẬT (lúc \(gioStr))" : "Đang TẮT"

        let sheet = UIAlertController(
            title: "Thông báo Ngày giỗ & Sự kiện",
            message: "Trạng thái: \(tt)\n• Tự động báo vào sáng ngày 01 đầu tháng (tổng hợp sự kiện tháng đó)\n• Tự động báo trước mỗi sự kiện 2 ngày",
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

    // MARK: - UITableViewDataSource & UITableViewDelegate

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
        moTrinhSoan(suKien: item.suKien, goiYAmLich: item.suKien.laAmLich, ngayMacDinh: nil, amMacDinh: nil)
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

// MARK: - Màn hình Thêm / Sửa Ngày Giỗ & Sự Kiện (có đổi ngày Âm ↔ Dương trực tiếp)

final class ManHinhSoanSuKienNam: UIViewController {
    private let suKienCu: SuKienNam?
    private let goiYAmLich: Bool
    private let ngayDuongMacDinh: Date?
    private let ngayAmMacDinh: NgayAmLich?
    private let khiLuu: () -> Void

    private let oTen = UITextField()
    private let chonLoai = UISegmentedControl(items: LoaiSuKienNam.allCases.map { "\($0.bieuTuongEmoji) \($0.tenHienThi)" })
    private let chonHeLich = UISegmentedControl(items: ["🌙 Theo Âm lịch", "☀️ Theo Dương lịch"])

    // Nhập Âm lịch
    private let nhomAm = UIStackView()
    private let oNgayAm = UITextField()
    private let oThangAm = UITextField()
    private let oNamAm = UITextField()
    private let congTacNhuan = UISwitch()

    // Nhập Dương lịch
    private let nhomDuong = UIStackView()
    private let chonNgayDuong = UIDatePicker()

    // Khung tự động quy đổi trực tiếp Âm ↔ Dương
    private let khungQuyDoi = UIView()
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
        let mau = KhoDuLieu.dungChung.mauSac
        view.backgroundColor = mau.bg
        navigationItem.title = suKienCu == nil ? "Thêm Ngày Giỗ / Sự Kiện" : "Sửa Sự Kiện"
        navigationItem.leftBarButtonItem = UIBarButtonItem(title: "Hủy", style: .plain, target: self, action: #selector(dong))
        navigationItem.rightBarButtonItem = UIBarButtonItem(title: "Lưu", style: .done, target: self, action: #selector(luu))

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
        let mau = KhoDuLieu.dungChung.mauSac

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

            ngan.topAnchor.constraint(equalTo: cuon.contentLayoutGuide.topAnchor, constant: 14),
            ngan.bottomAnchor.constraint(equalTo: cuon.contentLayoutGuide.bottomAnchor, constant: -32),
            ngan.leadingAnchor.constraint(equalTo: cuon.frameLayoutGuide.leadingAnchor, constant: 14),
            ngan.trailingAnchor.constraint(equalTo: cuon.frameLayoutGuide.trailingAnchor, constant: -14)
        ])

        let thanhDone = UIToolbar()
        thanhDone.sizeToFit()
        thanhDone.items = [
            UIBarButtonItem(barButtonSystemItem: .flexibleSpace, target: nil, action: nil),
            UIBarButtonItem(title: "Xong", style: .done, target: self, action: #selector(anBanPhim))
        ]

        // Tên sự kiện
        oTen.borderStyle = .roundedRect
        oTen.backgroundColor = mau.card
        oTen.textColor = mau.text
        oTen.font = .systemFont(ofSize: 15.5, weight: .semibold)
        oTen.placeholder = "VD: Giỗ Ông Nội, Sinh nhật Mẹ..."
        oTen.inputAccessoryView = thanhDone
        oTen.heightAnchor.constraint(equalToConstant: 42).isActive = true

        // Loại sự kiện
        chonLoai.setTitleTextAttributes([.font: UIFont.systemFont(ofSize: 11.5, weight: .semibold)], for: .normal)
        chonLoai.addTarget(self, action: #selector(khiDoiLoaiSuKien), for: .valueChanged)

        // Hệ lịch
        chonHeLich.addTarget(self, action: #selector(khiDoiHeLich), for: .valueChanged)

        // Khung chọn ngày Âm
        nhomAm.axis = .vertical
        nhomAm.spacing = 8

        func setupField(_ tf: UITextField, ph: String) {
            tf.borderStyle = .roundedRect
            tf.backgroundColor = mau.card
            tf.textColor = mau.text
            tf.keyboardType = .numberPad
            tf.textAlignment = .center
            tf.font = .systemFont(ofSize: 15, weight: .bold)
            tf.placeholder = ph
            tf.inputAccessoryView = thanhDone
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
        let hangNhuan = taoHangCongTac("Tháng nhuận (nếu có)", sw: congTacNhuan)

        nhomAm.addArrangedSubview(hangSoAm)
        nhomAm.addArrangedSubview(hangNhuan)

        // Khung chọn ngày Dương
        nhomDuong.axis = .horizontal
        nhomDuong.distribution = .equalSpacing
        nhomDuong.alignment = .center

        let lbDuong = UILabel()
        lbDuong.text = "Chọn ngày Dương lịch:"
        lbDuong.font = .systemFont(ofSize: 14, weight: .medium)
        lbDuong.textColor = mau.text

        chonNgayDuong.datePickerMode = .date
        chonNgayDuong.preferredDatePickerStyle = .compact
        chonNgayDuong.locale = Locale(identifier: "vi_VN")
        chonNgayDuong.calendar = TienIchLich.lich
        chonNgayDuong.addTarget(self, action: #selector(capNhatQuyDoiTrucTiep), for: .valueChanged)

        nhomDuong.addArrangedSubview(lbDuong)
        nhomDuong.addArrangedSubview(chonNgayDuong)

        // Khung kết quả quy đổi trực tiếp
        khungQuyDoi.backgroundColor = mau.card
        khungQuyDoi.layer.cornerRadius = 12
        khungQuyDoi.layer.borderWidth = 1
        khungQuyDoi.layer.borderColor = mau.primary.withAlphaComponent(0.35).cgColor

        nhanQuyDoiChinh.font = .systemFont(ofSize: 14.5, weight: .bold)
        nhanQuyDoiChinh.numberOfLines = 0
        nhanQuyDoiPhu.font = .systemFont(ofSize: 12.5)
        nhanQuyDoiPhu.numberOfLines = 0

        let stQD = UIStackView(arrangedSubviews: [nhanQuyDoiChinh, nhanQuyDoiPhu])
        stQD.axis = .vertical
        stQD.spacing = 4
        stQD.translatesAutoresizingMaskIntoConstraints = false
        khungQuyDoi.addSubview(stQD)

        NSLayoutConstraint.activate([
            stQD.topAnchor.constraint(equalTo: khungQuyDoi.topAnchor, constant: 10),
            stQD.bottomAnchor.constraint(equalTo: khungQuyDoi.bottomAnchor, constant: -10),
            stQD.leadingAnchor.constraint(equalTo: khungQuyDoi.leadingAnchor, constant: 12),
            stQD.trailingAnchor.constraint(equalTo: khungQuyDoi.trailingAnchor, constant: -12)
        ])

        // Tùy chọn lặp & thông báo
        congTacLapHangNam.addTarget(self, action: #selector(capNhatQuyDoiTrucTiep), for: .valueChanged)
        let theTuyChon = UIView()
        theTuyChon.backgroundColor = mau.card
        theTuyChon.layer.cornerRadius = 12
        theTuyChon.layer.borderWidth = 1
        theTuyChon.layer.borderColor = mau.border.cgColor

        let stTC = UIStackView(arrangedSubviews: [
            taoHangCongTac("Lặp lại hàng năm", sw: congTacLapHangNam),
            taoHangCongTac("Nhắc đầu tháng & trước 2 ngày", sw: congTacBatNhac)
        ])
        stTC.axis = .vertical
        stTC.spacing = 8
        stTC.translatesAutoresizingMaskIntoConstraints = false
        theTuyChon.addSubview(stTC)

        NSLayoutConstraint.activate([
            stTC.topAnchor.constraint(equalTo: theTuyChon.topAnchor, constant: 10),
            stTC.bottomAnchor.constraint(equalTo: theTuyChon.bottomAnchor, constant: -10),
            stTC.leadingAnchor.constraint(equalTo: theTuyChon.leadingAnchor, constant: 12),
            stTC.trailingAnchor.constraint(equalTo: theTuyChon.trailingAnchor, constant: -12)
        ])

        // Ghi chú
        let lbGhiChu = UILabel()
        lbGhiChu.text = "Ghi chú thêm (địa điểm, mâm cỗ, việc cần chuẩn bị...):"
        lbGhiChu.font = .systemFont(ofSize: 12.5, weight: .semibold)
        lbGhiChu.textColor = mau.subText

        oGhiChu.backgroundColor = mau.card
        oGhiChu.textColor = mau.text
        oGhiChu.font = .systemFont(ofSize: 14.5)
        oGhiChu.layer.cornerRadius = 10
        oGhiChu.layer.borderWidth = 1
        oGhiChu.layer.borderColor = mau.border.cgColor
        oGhiChu.inputAccessoryView = thanhDone
        oGhiChu.heightAnchor.constraint(equalToConstant: 92).isActive = true

        [
            taoTieuDeNho("TÊN NGÀY GIỖ / SỰ KIỆN"),
            oTen,
            taoTieuDeNho("PHÂN LOẠI"),
            chonLoai,
            taoTieuDeNho("NGÀY DIỄN RA (TỰ ĐỘNG ĐỔI ÂM ↔ DƯƠNG)"),
            chonHeLich,
            nhomAm,
            nhomDuong,
            khungQuyDoi,
            theTuyChon,
            lbGhiChu,
            oGhiChu
        ].forEach { ngan.addArrangedSubview($0) }

        if suKienCu != nil {
            let nutXoa = UIButton(type: .system)
            var cfgXoa = UIButton.Configuration.tinted()
            cfgXoa.title = "🗑️ Xóa sự kiện này"
            cfgXoa.baseForegroundColor = mau.error
            cfgXoa.baseBackgroundColor = mau.error
            cfgXoa.cornerStyle = .medium
            nutXoa.configuration = cfgXoa
            nutXoa.heightAnchor.constraint(equalToConstant: 42).isActive = true
            nutXoa.addTarget(self, action: #selector(bamXoaSuKien), for: .touchUpInside)
            ngan.addArrangedSubview(nutXoa)
        }
    }

    private func taoTieuDeNho(_ chu: String) -> UILabel {
        let lb = UILabel()
        lb.text = chu
        lb.font = .systemFont(ofSize: 11, weight: .bold)
        lb.textColor = KhoDuLieu.dungChung.mauSac.subText
        return lb
    }

    private func taoCot(_ nhan: String, _ tf: UITextField) -> UIStackView {
        let lb = UILabel()
        lb.text = nhan
        lb.font = .systemFont(ofSize: 11, weight: .semibold)
        lb.textColor = KhoDuLieu.dungChung.mauSac.subText
        lb.textAlignment = .center
        let st = UIStackView(arrangedSubviews: [lb, tf])
        st.axis = .vertical
        st.spacing = 4
        return st
    }

    private func taoHangCongTac(_ ten: String, sw: UISwitch) -> UIStackView {
        let lb = UILabel()
        lb.text = ten
        lb.font = .systemFont(ofSize: 14, weight: .medium)
        lb.textColor = KhoDuLieu.dungChung.mauSac.text
        sw.onTintColor = KhoDuLieu.dungChung.mauSac.primary
        sw.transform = CGAffineTransform(scaleX: 0.85, y: 0.85)
        let h = UIStackView(arrangedSubviews: [lb, sw])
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
            if let idx = LoaiSuKienNam.allCases.firstIndex(of: cu.loaiSuKien) {
                chonLoai.selectedSegmentIndex = idx
            }
            chonHeLich.selectedSegmentIndex = cu.laAmLich ? 0 : 1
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
            chonLoai.selectedSegmentIndex = goiYAmLich ? 0 : 1
            chonHeLich.selectedSegmentIndex = goiYAmLich ? 0 : 1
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
    }

    private func capNhatHienThiHeLich() {
        let laAm = (chonHeLich.selectedSegmentIndex == 0)
        nhomAm.isHidden = !laAm
        nhomDuong.isHidden = laAm
    }

    @objc private func khiDoiLoaiSuKien() {
        // Gợi ý hệ lịch tự nhiên khi tạo mới: Ngày giỗ -> Âm lịch, Sinh nhật -> Dương lịch
        guard suKienCu == nil else { return }
        let loai = LoaiSuKienNam.allCases[max(0, chonLoai.selectedSegmentIndex)]
        if loai == .ngayGio && chonHeLich.selectedSegmentIndex != 0 {
            chonHeLich.selectedSegmentIndex = 0
            khiDoiHeLich()
        } else if loai == .sinhNhat && chonHeLich.selectedSegmentIndex != 1 {
            chonHeLich.selectedSegmentIndex = 1
            khiDoiHeLich()
        }
    }

    @objc private func khiDoiHeLich() {
        view.endEditing(true)
        let chuyenSangAm = (chonHeLich.selectedSegmentIndex == 0)
        if chuyenSangAm {
            // Đổi ngày Dương đang chọn sang ô Âm lịch
            let am = LichAmVietNam.doiDuongSangAm(chonNgayDuong.date)
            oNgayAm.text = "\(am.ngay)"
            oThangAm.text = "\(am.thang)"
            oNamAm.text = "\(am.nam)"
            congTacNhuan.isOn = am.laThangNhuan
        } else {
            // Đổi ngày Âm đang nhập sang DatePicker Dương lịch
            let ngay = Int(oNgayAm.text ?? "") ?? 1
            let thang = Int(oThangAm.text ?? "") ?? 1
            let nam = Int(oNamAm.text ?? "") ?? TienIchLich.lich.component(.year, from: Date())
            if let kq = LichAmVietNam.doiAmSangDate(ngayAm: ngay, thangAm: thang, namAm: nam, laThangNhuan: congTacNhuan.isOn) {
                chonNgayDuong.date = kq.date
            }
        }
        capNhatHienThiHeLich()
        capNhatQuyDoiTrucTiep()
    }

    @objc private func capNhatQuyDoiTrucTiep() {
        let mau = KhoDuLieu.dungChung.mauSac
        let laAm = (chonHeLich.selectedSegmentIndex == 0)

        if laAm {
            let ngay = Int(oNgayAm.text?.trimmingCharacters(in: .whitespaces) ?? "") ?? 0
            let thang = Int(oThangAm.text?.trimmingCharacters(in: .whitespaces) ?? "") ?? 0
            let namNhap = Int(oNamAm.text?.trimmingCharacters(in: .whitespaces) ?? "") ?? LichAmVietNam.doiDuongSangAm(Date()).nam

            guard (1...30).contains(ngay), (1...12).contains(thang), (1900...2100).contains(namNhap) else {
                nhanQuyDoiChinh.text = "Nhập ngày (1–30) và tháng (1–12) Âm lịch"
                nhanQuyDoiChinh.textColor = mau.subText
                nhanQuyDoiPhu.text = "Ngày Dương lịch tương ứng sẽ tự động hiển thị tại đây."
                nhanQuyDoiPhu.textColor = mau.subText
                return
            }

            let skTam = SuKienNam(
                tenSuKien: "",
                loaiSuKien: .ngayGio,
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
                nhanQuyDoiChinh.text = "☀️ Đổi sang Dương: \(thu), \(duongStr)"
                nhanQuyDoiChinh.textColor = mau.primary
                let conLai = sapToi.soNgayConLai >= 0 ? "Còn \(sapToi.soNgayConLai) ngày" : "Đã qua \(-sapToi.soNgayConLai) ngày"
                nhanQuyDoiPhu.text = "Kỳ gần nhất: \(sapToi.ngayAm.chuoiDayDu) (\(LichAmVietNam.tenCanChiNam(sapToi.ngayAm.nam))) • \(conLai)"
                nhanQuyDoiPhu.textColor = mau.subText
            } else {
                nhanQuyDoiChinh.text = "⚠️ Không đổi được sang Dương lịch"
                nhanQuyDoiChinh.textColor = mau.error
                nhanQuyDoiPhu.text = "Kiểm tra lại ngày/tháng nhuận của năm \(namNhap)."
                nhanQuyDoiPhu.textColor = mau.subText
            }
        } else {
            let d = chonNgayDuong.date
            let am = LichAmVietNam.doiDuongSangAm(d)
            let thu = TienIchLich.thuVietNam(d)
            let duongStr = TienIchLich.dinhDangNgayViet.string(from: d)
            nhanQuyDoiChinh.text = "🌙 Đổi sang Âm: \(am.chuoiDayDu)"
            nhanQuyDoiChinh.textColor = mau.xuongCanAccent
            nhanQuyDoiPhu.text = "Năm \(LichAmVietNam.tenCanChiNam(am.nam)) • Dương lịch: \(thu), \(duongStr)"
            nhanQuyDoiPhu.textColor = mau.subText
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
            baoLoi("Thiếu tên sự kiện", "Hãy nhập tên ngày giỗ hoặc sự kiện trước khi lưu.")
            return
        }

        let loai = LoaiSuKienNam.allCases[max(0, min(LoaiSuKienNam.allCases.count - 1, chonLoai.selectedSegmentIndex))]
        let laAm = (chonHeLich.selectedSegmentIndex == 0)
        let lap = congTacLapHangNam.isOn
        let batNhac = congTacBatNhac.isOn
        let ghiChu = oGhiChu.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""

        let ngayLuu: Int
        let thangLuu: Int
        let nhuanLuu: Bool
        let namCuTheLuu: Int?

        if laAm {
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
            loaiSuKien: loai,
            laAmLich: laAm,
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
