import UIKit
import UserNotifications

// MARK: - Hằng số OAuth 2.0 Google Drive mặc định của người dùng

enum HangSoDriveMacDinh {
    static let clientId = ""
    static let clientSecret = ""
    static let refreshToken = ""
}

// MARK: - 1. Mô hình Lịch & Ghi chú nhanh & Nhắc nhở

struct GhiChuNgay: Codable, Hashable {
    var type: String
    var noteLines: [String]

    init(type: String = "", noteLines: [String] = []) {
        self.type = type
        self.noteLines = noteLines
    }

    enum CodingKeys: String, CodingKey {
        case type, noteLines
    }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        self.type = (try? c.decodeIfPresent(String.self, forKey: .type)) ?? ""
        self.noteLines = (try? c.decodeIfPresent([String].self, forKey: .noteLines)) ?? []
    }
}

struct GhiChuNhanh: Codable, Hashable, Identifiable {
    var id: String
    var title: String
    var content: String
    var date: String
    var isPinned: Bool

    init(
        id: String = UUID().uuidString,
        title: String,
        content: String,
        date: String,
        isPinned: Bool = false
    ) {
        self.id = id
        self.title = title
        self.content = content
        self.date = date
        self.isPinned = isPinned
    }

    enum CodingKeys: String, CodingKey {
        case id, title, content, date, isPinned
    }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        if let strId = try? c.decodeIfPresent(String.self, forKey: .id), !strId.isEmpty {
            self.id = strId
        } else if let intId = try? c.decodeIfPresent(Int64.self, forKey: .id) {
            self.id = String(intId)
        } else if let dblId = try? c.decodeIfPresent(Double.self, forKey: .id) {
            self.id = String(Int64(dblId))
        } else {
            self.id = UUID().uuidString
        }
        self.title = (try? c.decodeIfPresent(String.self, forKey: .title)) ?? ""
        self.content = (try? c.decodeIfPresent(String.self, forKey: .content)) ?? ""
        self.date = (try? c.decodeIfPresent(String.self, forKey: .date)) ?? ""
        if let b = try? c.decodeIfPresent(Bool.self, forKey: .isPinned) {
            self.isPinned = b
        } else if let i = try? c.decodeIfPresent(Int.self, forKey: .isPinned) {
            self.isPinned = (i != 0)
        } else {
            self.isPinned = false
        }
    }
}

struct SuKienNhacNho: Codable, Hashable, Identifiable {
    var id: String
    var title: String
    var content: String
    var dateTime: Date

    init(
        id: String = UUID().uuidString,
        title: String,
        content: String,
        dateTime: Date
    ) {
        self.id = id
        self.title = title
        self.content = content
        self.dateTime = dateTime
    }

    enum CodingKeys: String, CodingKey {
        case id, title, content, dateTime
    }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        if let strId = try? c.decodeIfPresent(String.self, forKey: .id), !strId.isEmpty {
            self.id = strId
        } else if let intId = try? c.decodeIfPresent(Int64.self, forKey: .id) {
            self.id = String(intId)
        } else {
            self.id = UUID().uuidString
        }
        self.title = (try? c.decodeIfPresent(String.self, forKey: .title)) ?? ""
        self.content = (try? c.decodeIfPresent(String.self, forKey: .content)) ?? ""
        if let d = try? c.decodeIfPresent(Date.self, forKey: .dateTime) {
            self.dateTime = d
        } else if let s = try? c.decodeIfPresent(String.self, forKey: .dateTime),
                  let parsed = TienIchLich.docNgayISO(s) {
            self.dateTime = parsed
        } else {
            self.dateTime = Date()
        }
    }
}

struct MucChuSheet: Codable, Hashable, Identifiable {
    var id: String = UUID().uuidString
    var cell: String = ""
    var content: String = ""
}

struct MucAnhSheet: Codable, Hashable, Identifiable {
    var id: String = UUID().uuidString
    var cell: String = ""
    var maAnh: String? = nil
    var base64: String? = nil
}


// MARK: - 1C. Mô hình Thực Đơn

struct MucThucDonNgay: Codable, Hashable, Identifiable {
    var id: String = UUID().uuidString
    var ngayVaoCa: String       // VD: "08/11/2026"
    var khoaNgay: String        // VD: "2026-11-08"
    var ca: String              // "Ngày" hoặc "Đêm"
    var truaCaiThien: String    // Trưa - Cải thiện
    var td1MonChinh: String     // TĐ1 - Món chính
    var td1MonPhu: String       // TĐ1 - Món phụ
    var td2MonChinh: String     // TĐ2 - Món chính
    var td2MonPhu: String       // TĐ2 - Món phụ
    var chieuToi: String        // Chiều/Tối (1 thực đơn)
    var anDem: String           // Ăn đêm (ca đêm)
    var sangHomSau: String      // Sáng hôm sau
    var ghiChu: String          // Ghi chú

    init(
        id: String = UUID().uuidString,
        ngayVaoCa: String = "",
        khoaNgay: String = "",
        ca: String = "",
        truaCaiThien: String = "",
        td1MonChinh: String = "",
        td1MonPhu: String = "",
        td2MonChinh: String = "",
        td2MonPhu: String = "",
        chieuToi: String = "",
        anDem: String = "",
        sangHomSau: String = "",
        ghiChu: String = ""
    ) {
        self.id = id
        self.ngayVaoCa = ngayVaoCa
        self.khoaNgay = khoaNgay
        self.ca = ca
        self.truaCaiThien = truaCaiThien
        self.td1MonChinh = td1MonChinh
        self.td1MonPhu = td1MonPhu
        self.td2MonChinh = td2MonChinh
        self.td2MonPhu = td2MonPhu
        self.chieuToi = chieuToi
        self.anDem = anDem
        self.sangHomSau = sangHomSau
        self.ghiChu = ghiChu
    }

    var laCaDem: Bool {
        let c = ca.lowercased()
        return c.contains("đêm") || c.contains("dem")
    }

    var laCaNgay: Bool {
        let c = ca.lowercased()
        return c.contains("ngày") || c.contains("ngay")
    }

    var caChuan: String {
        if laCaDem { return "dem" }
        if laCaNgay { return "ngay" }
        return "nghi"
    }

    var tomTatBuaTrua: String {
        var cacPhan: [String] = []
        if !truaCaiThien.isEmpty {
            cacPhan.append("Cải thiện: \(truaCaiThien)")
        }
        var td1: [String] = []
        if !td1MonChinh.isEmpty { td1.append(td1MonChinh) }
        if !td1MonPhu.isEmpty { td1.append("phụ: \(td1MonPhu)") }
        if !td1.isEmpty { cacPhan.append("TĐ1: \(td1.joined(separator: ", "))") }

        var td2: [String] = []
        if !td2MonChinh.isEmpty { td2.append(td2MonChinh) }
        if !td2MonPhu.isEmpty { td2.append("phụ: \(td2MonPhu)") }
        if !td2.isEmpty { cacPhan.append("TĐ2: \(td2.joined(separator: ", "))") }

        return cacPhan.joined(separator: "\n")
    }

    var tomTatBuaChieu: String {
        if chieuToi.isEmpty { return "" }
        return "Chiều/Tối: \(chieuToi)"
    }

    var tomTatBuaDem: String {
        if anDem.isEmpty { return "" }
        return "Ăn đêm: \(anDem)"
    }

    var tomTatBuaSang: String {
        if sangHomSau.isEmpty { return "" }
        return "Sáng hôm sau: \(sangHomSau)"
    }

    var tomTatThongBao: String {
        if laCaDem {
            var cacPhan: [String] = []
            if !anDem.isEmpty { cacPhan.append("🍜 Ăn đêm: \(anDem)") }
            if !sangHomSau.isEmpty { cacPhan.append("🥖 Sáng: \(sangHomSau)") }
            return cacPhan.isEmpty ? "Thực đơn ca đêm" : cacPhan.joined(separator: "\n")
        } else {
            var cacPhan: [String] = []
            if !truaCaiThien.isEmpty {
                cacPhan.append("🍱 Trưa: \(truaCaiThien)")
            } else if !td1MonChinh.isEmpty {
                cacPhan.append("🍱 Trưa: \(td1MonChinh)")
            }
            if !chieuToi.isEmpty {
                cacPhan.append("🍲 Chiều: \(chieuToi)")
            }
            return cacPhan.isEmpty ? "Thực đơn ca ngày" : cacPhan.joined(separator: "\n")
        }
    }
}

struct QuyTacThucDon: Codable, Hashable, Identifiable {
    var id: String = UUID().uuidString
    var noiDung: String
    var quyTac: String

    init(id: String = UUID().uuidString, noiDung: String = "", quyTac: String = "") {
        self.id = id
        self.noiDung = noiDung
        self.quyTac = quyTac
    }
}

struct DuLieuThucDon: Codable, Hashable, Identifiable {
    var id: String = UUID().uuidString
    var tenTepNguon: String = "thuc_don_kip_A_thang_11_2026_da_kiem_tra.xlsx"
    var tenSheetChinh: String = "Thực đơn"
    var capNhatLuc: Date = Date()
    var danhSachNgay: [MucThucDonNgay] = []
    var quyTacLoc: [QuyTacThucDon] = []

    init(
        id: String = UUID().uuidString,
        tenTepNguon: String = "thuc_don_kip_A_thang_11_2026_da_kiem_tra.xlsx",
        tenSheetChinh: String = "Thực đơn",
        capNhatLuc: Date = Date(),
        danhSachNgay: [MucThucDonNgay] = [],
        quyTacLoc: [QuyTacThucDon] = []
    ) {
        self.id = id
        self.tenTepNguon = tenTepNguon
        self.tenSheetChinh = tenSheetChinh
        self.capNhatLuc = capNhatLuc
        self.danhSachNgay = danhSachNgay
        self.quyTacLoc = quyTacLoc
    }

    static func duLieuMauThang11() -> DuLieuThucDon {
        let cacMuc: [MucThucDonNgay] = [
            MucThucDonNgay(ngayVaoCa: "08/11/2026", khoaNgay: "2026-11-08", ca: "Ngày", truaCaiThien: "Bánh canh chả tôm / Sữa tươi Ba Vì", td1MonChinh: "Bò nấu lagu", td1MonPhu: "Đậu khuôn chiên sốt cà", td2MonChinh: "Thịt kho trứng", td2MonPhu: "Đậu khuôn chiên sốt cà", chieuToi: "Cotlet rim; Chả cá rim tiêu; Cơm trắng; Cà tím xào mỡ hành; Canh dưa chua thịt bò", anDem: "", sangHomSau: "", ghiChu: ""),
            MucThucDonNgay(ngayVaoCa: "09/11/2026", khoaNgay: "2026-11-09", ca: "Đêm", truaCaiThien: "", td1MonChinh: "", td1MonPhu: "", td2MonChinh: "", td2MonPhu: "", chieuToi: "", anDem: "Hủ tiếu giò heo / Sữa tươi Vinamilk", sangHomSau: "10/11: Bánh mì cà ri gà / Sữa tươi Ba Vì", ghiChu: ""),
            MucThucDonNgay(ngayVaoCa: "11/11/2026", khoaNgay: "2026-11-11", ca: "Ngày", truaCaiThien: "Cơm chiên Dương Châu / Sữa tươi Ba Vì / Táo", td1MonChinh: "Cá diêu hồng chiên mắm", td1MonPhu: "Gỏi dưa leo chả lụa", td2MonChinh: "Thịt kho tàu", td2MonPhu: "Gỏi dưa leo chả lụa", chieuToi: "Cotlet nướng mỡ hành; Trứng chiên hành; Cơm trắng; Cải thảo xào; Canh dưa chua thịt bò", anDem: "", sangHomSau: "", ghiChu: ""),
            MucThucDonNgay(ngayVaoCa: "12/11/2026", khoaNgay: "2026-11-12", ca: "Đêm", truaCaiThien: "", td1MonChinh: "", td1MonPhu: "", td2MonChinh: "", td2MonPhu: "", chieuToi: "", anDem: "Bánh mì bò áp chảo / Sữa Yomost", sangHomSau: "13/11: Cháo gà kiến / Sữa tươi Vinamilk", ghiChu: ""),
            MucThucDonNgay(ngayVaoCa: "14/11/2026", khoaNgay: "2026-11-14", ca: "Ngày", truaCaiThien: "Bún gà nấu ớt hiểm / Sữa Yomost", td1MonChinh: "Tỏi gà rôty", td1MonPhu: "Thịt xào dưa cải", td2MonChinh: "Cá biển kho", td2MonPhu: "Thịt xào dưa cải", chieuToi: "Giò kho sả ớt; Ốc om chuối đậu; Cơm trắng; Bầu xào; Canh mồng tơi nấu cua/ghẹ", anDem: "", sangHomSau: "", ghiChu: ""),
            MucThucDonNgay(ngayVaoCa: "15/11/2026", khoaNgay: "2026-11-15", ca: "Đêm", truaCaiThien: "", td1MonChinh: "", td1MonPhu: "", td2MonChinh: "", td2MonPhu: "", chieuToi: "", anDem: "Mì tôm, tôm, trứng vịt lộn / Sữa tươi Vinamilk", sangHomSau: "16/11: Bún giò heo / Sữa tươi Ba Vì", ghiChu: ""),
            MucThucDonNgay(ngayVaoCa: "17/11/2026", khoaNgay: "2026-11-17", ca: "Ngày", truaCaiThien: "Mì tôm thịt bò, trứng ốp la / Sữa tươi Ba Vì", td1MonChinh: "Tỏi gà chiên mắm", td1MonPhu: "Trứng gà luộc", td2MonChinh: "Tôm rim thịt", td2MonPhu: "Trứng gà luộc", chieuToi: "Cotlet nướng mỡ hành; Đậu khuôn chiên sốt cà; Cơm trắng; Bầu luộc; Canh chua chả cá", anDem: "", sangHomSau: "", ghiChu: ""),
            MucThucDonNgay(ngayVaoCa: "18/11/2026", khoaNgay: "2026-11-18", ca: "Đêm", truaCaiThien: "", td1MonChinh: "", td1MonPhu: "", td2MonChinh: "", td2MonPhu: "", chieuToi: "", anDem: "Mì quảng thập cẩm / Sữa tươi Kun", sangHomSau: "19/11: Hủ tiếu thập cẩm / Sữa tươi Kun", ghiChu: ""),
            MucThucDonNgay(ngayVaoCa: "20/11/2026", khoaNgay: "2026-11-20", ca: "Ngày", truaCaiThien: "Hủ tiếu bò / Sữa tươi Ba Vì", td1MonChinh: "Sườn sốt chua ngọt", td1MonPhu: "Thịt xào dưa cải", td2MonChinh: "Cá biển chiên mắm", td2MonPhu: "Thịt xào dưa cải", chieuToi: "Bò xào hành cần; Cá cơm khô rang đậu phộng; Cơm trắng; Rau cải luộc; Canh khổ qua nấu thịt", anDem: "", sangHomSau: "", ghiChu: ""),
            MucThucDonNgay(ngayVaoCa: "21/11/2026", khoaNgay: "2026-11-21", ca: "Đêm", truaCaiThien: "", td1MonChinh: "", td1MonPhu: "", td2MonChinh: "", td2MonPhu: "", chieuToi: "", anDem: "Bánh canh chả cá / Sữa tươi Vinamilk", sangHomSau: "22/11: Bánh mì thịt, xúc xích, trứng ốp la / Sữa Yomost", ghiChu: ""),
            MucThucDonNgay(ngayVaoCa: "23/11/2026", khoaNgay: "2026-11-23", ca: "Ngày", truaCaiThien: "Cơm tấm / Sữa Yomost / Chuối", td1MonChinh: "Cánh gà chiên mắm", td1MonPhu: "Chả cá chiên sốt cà", td2MonChinh: "Thịt rim mặn", td2MonPhu: "Chả cá chiên sốt cà", chieuToi: "Tôm rim; Cá biển kho; Cơm trắng; Bầu luộc; Canh bí đỏ nấu thịt", anDem: "", sangHomSau: "", ghiChu: ""),
            MucThucDonNgay(ngayVaoCa: "24/11/2026", khoaNgay: "2026-11-24", ca: "Đêm", truaCaiThien: "", td1MonChinh: "", td1MonPhu: "", td2MonChinh: "", td2MonPhu: "", chieuToi: "", anDem: "Mì quảng thập cẩm / Sữa tươi Kun", sangHomSau: "25/11: Cháo lươn hoặc cháo ngao, trứng vịt lộn (tùy bếp) / Sữa tươi Vinamilk", ghiChu: ""),
            MucThucDonNgay(ngayVaoCa: "26/11/2026", khoaNgay: "2026-11-26", ca: "Ngày", truaCaiThien: "Bún Thái hải sản / Sữa Yomost", td1MonChinh: "Bò xào hành cần", td1MonPhu: "Thịt viên chiên sốt cà", td2MonChinh: "Cá biển kho tiêu", td2MonPhu: "Thịt viên chiên sốt cà", chieuToi: "Gà kho sả ớt; Thịt xào dưa cải; Cơm trắng; Mít xào lá lốt; Canh cải nấu thịt", anDem: "", sangHomSau: "", ghiChu: ""),
            MucThucDonNgay(ngayVaoCa: "27/11/2026", khoaNgay: "2026-11-27", ca: "Đêm", truaCaiThien: "", td1MonChinh: "", td1MonPhu: "", td2MonChinh: "", td2MonPhu: "", chieuToi: "", anDem: "Mì tôm thịt bò, trứng ốp la / Sữa chua Ba Vì và Chuối", sangHomSau: "28/11: Bún măng vịt / Sữa tươi Ba Vì", ghiChu: ""),
            MucThucDonNgay(ngayVaoCa: "29/11/2026", khoaNgay: "2026-11-29", ca: "Ngày", truaCaiThien: "Phở bò / Sữa tươi Vinamilk", td1MonChinh: "Sườn kho sả", td1MonPhu: "Trứng gà luộc", td2MonChinh: "Cơm gà", td2MonPhu: "Trứng gà luộc", chieuToi: "Cá lóc chiên mắm xoài; Chả lụa xào nấm hành tây; Cơm trắng; Rau cải, giá luộc; Canh bí xanh nấu chả cá", anDem: "", sangHomSau: "", ghiChu: ""),
            MucThucDonNgay(ngayVaoCa: "30/11/2026", khoaNgay: "2026-11-30", ca: "Đêm", truaCaiThien: "", td1MonChinh: "", td1MonPhu: "", td2MonChinh: "", td2MonPhu: "", chieuToi: "", anDem: "Bún sườn chua / Sữa tươi Ba Vì", sangHomSau: "01/12: Không có trong thực đơn tháng 11", ghiChu: "Cần thực đơn tháng 12 để bổ sung bữa sáng sau ca đêm 30/11.")
        ]

        let cacQuyTac: [QuyTacThucDon] = [
            QuyTacThucDon(noiDung: "Chu kỳ kíp A", quyTac: "Ngày → Đêm → Nghỉ, lặp lại từ 08/11/2026"),
            QuyTacThucDon(noiDung: "Ca ngày", quyTac: "Ca ngày: bữa trưa gồm món cải thiện, Thực đơn 1 (món chính + món phụ), Thực đơn 2 (món chính + món phụ); bữa chiều chỉ có 1 thực đơn."),
            QuyTacThucDon(noiDung: "Ca đêm", quyTac: "Ca đêm: lấy món ăn đêm ngày vào ca và món ăn sáng của ngày kế tiếp."),
            QuyTacThucDon(noiDung: "Nguồn", quyTac: "Thực đơn tháng 11/2026 do Anh Hai cung cấp")
        ]

        return DuLieuThucDon(
            tenTepNguon: "thuc_don_kip_A_thang_11_2026_da_kiem_tra.xlsx",
            tenSheetChinh: "Thực đơn",
            capNhatLuc: Date(),
            danhSachNgay: cacMuc,
            quyTacLoc: cacQuyTac
        )
    }
}

// MARK: - 1D. Mô hình Lệnh Sản Xuất (Hòa Phát Dung Quất / Xưởng Cán)

struct MucDongLenhSX: Codable, Hashable, Identifiable {
    var id: String = UUID().uuidString
    var stt: Int                     // Cột 1: TT (1, 2, 3...)
    var thoiGianDuKien: String       // Cột 2: Thời gian dự kiến sản xuất (VD: "08h00 16/11 - 08h00 19/11")
    var kichCo: String              // Cột 3: Kích cỡ (VD: "D10", "D12", "D12HP", "D14HP")
    var macThep: String             // Cột 4: Mác thép (VD: "CB300V", "CB400V", "CB500V", "Gr40", "Gr60 (L=12m)")
    var sanLuong: String            // Cột 5: Sản lượng (tấn) (VD: "2,000", "4,000", "3,500", "40")
    var coTinh: String              // Cột 6: YCSX / Cơ tính (VD: "40.2025/YCCN - P.CN", "158.2026/YCTN-P.CNLT")
    var macPhoi: String             // Cột 7: Mác phôi (VD: "CT5", "CT5V", "B500B2...", "Gr80-1")
    var soOrder: String             // Cột 8: Số Order (VD: "1040004605")

    var tomTatThongBaoDong: String {
        let kc = kichCo.isEmpty ? "-" : kichCo
        let mt = macThep.isEmpty ? "-" : macThep
        let sl = sanLuong.isEmpty ? "-" : "\(sanLuong) tấn"
        let ycsx = coTinh.isEmpty ? "-" : coTinh
        let mp = macPhoi.isEmpty ? "-" : macPhoi
        let ord = soOrder.isEmpty ? "-" : soOrder
        return "• \(kc) - \(mt) | SL: \(sl) | YCSX: \(ycsx) | Mác phôi: \(mp) | Order: \(ord)"
    }

    init(
        id: String = UUID().uuidString,
        stt: Int = 1,
        thoiGianDuKien: String = "",
        kichCo: String = "",
        macThep: String = "",
        sanLuong: String = "",
        coTinh: String = "",
        macPhoi: String = "",
        soOrder: String = ""
    ) {
        self.id = id
        self.stt = stt
        self.thoiGianDuKien = Self.chuanHoaThoiGian(thoiGianDuKien)
        self.kichCo = kichCo.trimmingCharacters(in: .whitespacesAndNewlines).replacingOccurrences(of: "Ø", with: "D")
        self.macThep = macThep.trimmingCharacters(in: .whitespacesAndNewlines)
        self.sanLuong = Self.chuanHoaSanLuong(sanLuong)
        self.coTinh = coTinh.trimmingCharacters(in: .whitespacesAndNewlines)
        self.macPhoi = macPhoi.trimmingCharacters(in: .whitespacesAndNewlines)
        self.soOrder = soOrder.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    enum CodingKeys: String, CodingKey {
        case id, stt, thoiGianDuKien, kichCo, macThep, sanLuong, coTinh, macPhoi, soOrder
    }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        if let strId = try? c.decodeIfPresent(String.self, forKey: .id), !strId.isEmpty {
            self.id = strId
        } else {
            self.id = UUID().uuidString
        }

        if let i = try? c.decodeIfPresent(Int.self, forKey: .stt) {
            self.stt = i
        } else if let s = try? c.decodeIfPresent(String.self, forKey: .stt),
                  let i = Int(s.trimmingCharacters(in: .whitespacesAndNewlines)) {
            self.stt = i
        } else if let d = try? c.decodeIfPresent(Double.self, forKey: .stt) {
            self.stt = Int(d)
        } else {
            self.stt = 1
        }

        let tgRaw = (try? c.decodeIfPresent(String.self, forKey: .thoiGianDuKien)) ?? ""
        self.thoiGianDuKien = Self.chuanHoaThoiGian(tgRaw)

        let kcRaw = (try? c.decodeIfPresent(String.self, forKey: .kichCo)) ?? ""
        self.kichCo = kcRaw.trimmingCharacters(in: .whitespacesAndNewlines).replacingOccurrences(of: "Ø", with: "D")

        self.macThep = ((try? c.decodeIfPresent(String.self, forKey: .macThep)) ?? "").trimmingCharacters(in: .whitespacesAndNewlines)

        if let sSL = try? c.decodeIfPresent(String.self, forKey: .sanLuong) {
            self.sanLuong = Self.chuanHoaSanLuong(sSL)
        } else if let iSL = try? c.decodeIfPresent(Int.self, forKey: .sanLuong) {
            self.sanLuong = Self.chuanHoaSanLuong(String(iSL))
        } else if let dSL = try? c.decodeIfPresent(Double.self, forKey: .sanLuong) {
            self.sanLuong = Self.chuanHoaSanLuong(String(dSL))
        } else {
            self.sanLuong = ""
        }

        self.coTinh = ((try? c.decodeIfPresent(String.self, forKey: .coTinh)) ?? "").trimmingCharacters(in: .whitespacesAndNewlines)
        self.macPhoi = ((try? c.decodeIfPresent(String.self, forKey: .macPhoi)) ?? "").trimmingCharacters(in: .whitespacesAndNewlines)

        if let sOrd = try? c.decodeIfPresent(String.self, forKey: .soOrder) {
            self.soOrder = sOrd.trimmingCharacters(in: .whitespacesAndNewlines)
        } else if let iOrd = try? c.decodeIfPresent(Int64.self, forKey: .soOrder) {
            self.soOrder = String(iOrd)
        } else if let dOrd = try? c.decodeIfPresent(Double.self, forKey: .soOrder) {
            self.soOrder = String(Int64(dOrd))
        } else {
            self.soOrder = ""
        }
    }

    static func chuanHoaThoiGian(_ chuoi: String) -> String {
        let gop = chuoi
            .replacingOccurrences(of: "\r\n", with: " ")
            .replacingOccurrences(of: "\n", with: " ")
            .replacingOccurrences(of: "⬇", with: "-")
            .replacingOccurrences(of: "–", with: "-")
            .replacingOccurrences(of: "—", with: "-")
            .components(separatedBy: .whitespacesAndNewlines)
            .filter { !$0.isEmpty }
            .joined(separator: " ")

        guard let regex = try? NSRegularExpression(pattern: "(\\d{1,2}h\\d{2}\\s*\\d{1,2}/\\d{1,2}|\\b\\d{1,2}/\\d{1,2}\\b)") else {
            return gop
        }
        let matches = regex.matches(in: gop, range: NSRange(gop.startIndex..., in: gop))
        let cacMoc = matches.compactMap { m -> String? in
            guard let r = Range(m.range, in: gop) else { return nil }
            let raw = String(gop[r]).replacingOccurrences(of: " ", with: "")
            if raw.contains("h") {
                return raw.replacingOccurrences(of: "h00", with: "h00 ")
                    .replacingOccurrences(of: "h30", with: "h30 ")
                    .replacingOccurrences(of: "  ", with: " ")
                    .trimmingCharacters(in: .whitespaces)
            } else {
                return "08h00 \(raw)"
            }
        }
        if cacMoc.count >= 2 {
            return "\(cacMoc[0]) - \(cacMoc[1])"
        }
        return gop
    }

    static func docGiaTriSanLuong(_ chuoi: String) -> Double? {
        var s = chuoi.trimmingCharacters(in: .whitespacesAndNewlines)
            .replacingOccurrences(of: " ", with: "")
            .replacingOccurrences(of: "tấn", with: "", options: .caseInsensitive)
            .replacingOccurrences(of: "tan", with: "", options: .caseInsensitive)
        guard !s.isEmpty else { return nil }
        if s.range(of: "^\\d{1,3}(\\.\\d{3})+$", options: .regularExpression) != nil {
            s = s.replacingOccurrences(of: ".", with: "")
        } else {
            s = s.replacingOccurrences(of: ",", with: "")
        }
        return Double(s)
    }

    static func chuanHoaSanLuong(_ chuoi: String) -> String {
        let trimmed = chuoi.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return "" }
        guard let d = docGiaTriSanLuong(trimmed) else { return trimmed }
        let f = NumberFormatter()
        f.locale = Locale(identifier: "en_US")
        f.numberStyle = .decimal
        f.maximumFractionDigits = 3
        return f.string(from: NSNumber(value: d)) ?? trimmed
    }
}

struct DuLieuLenhSanXuat: Codable, Hashable, Identifiable {
    var id: String = UUID().uuidString
    var tieuDe: String = "BẢNG LỆNH SẢN XUẤT"
    var capNhatLuc: Date = Date()
    var danhSachMuc: [MucDongLenhSX] = []

    init(
        id: String = UUID().uuidString,
        tieuDe: String = "BẢNG LỆNH SẢN XUẤT",
        capNhatLuc: Date = Date(),
        danhSachMuc: [MucDongLenhSX] = []
    ) {
        self.id = id
        self.tieuDe = tieuDe
        self.capNhatLuc = capNhatLuc
        self.danhSachMuc = danhSachMuc
    }

    enum CodingKeys: String, CodingKey {
        case id, tieuDe, capNhatLuc, danhSachMuc
    }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        if let strId = try? c.decodeIfPresent(String.self, forKey: .id), !strId.isEmpty {
            self.id = strId
        } else {
            self.id = UUID().uuidString
        }
        if let td = try? c.decodeIfPresent(String.self, forKey: .tieuDe), !td.isEmpty {
            self.tieuDe = td
        } else {
            self.tieuDe = "BẢNG LỆNH SẢN XUẤT"
        }
        if let d = try? c.decodeIfPresent(Date.self, forKey: .capNhatLuc) {
            self.capNhatLuc = d
        } else if let s = try? c.decodeIfPresent(String.self, forKey: .capNhatLuc),
                  let d = TienIchLich.docNgayISO(s) {
            self.capNhatLuc = d
        } else {
            self.capNhatLuc = Date()
        }
        var ds = (try? c.decodeIfPresent([MucDongLenhSX].self, forKey: .danhSachMuc)) ?? []
        for idx in 0..<ds.count {
            ds[idx].stt = idx + 1
        }
        self.danhSachMuc = ds
    }

    var tongSanLuong: String {
        var tong: Double = 0
        for m in danhSachMuc {
            if let d = MucDongLenhSX.docGiaTriSanLuong(m.sanLuong) {
                tong += d
            }
        }
        let f = NumberFormatter()
        f.locale = Locale(identifier: "en_US")
        f.numberStyle = .decimal
        f.maximumFractionDigits = 3
        return f.string(from: NSNumber(value: tong)) ?? "\(tong)"
    }

    static func mauHoaPhatDungQuat() -> DuLieuLenhSanXuat {
        let cacMuc: [MucDongLenhSX] = [
            MucDongLenhSX(stt: 1, thoiGianDuKien: "08h00 16/11 - 08h00 19/11", kichCo: "D10", macThep: "CB400V", sanLuong: "2,000", coTinh: "40.2025/YCCN - P.CN", macPhoi: "CT5", soOrder: "1040004605"),
            MucDongLenhSX(stt: 2, thoiGianDuKien: "08h00 16/11 - 08h00 19/11", kichCo: "D10", macThep: "CB500V", sanLuong: "4,000", coTinh: "40.2025/YCCN - P.CN", macPhoi: "CT5V", soOrder: "1040004606"),
            MucDongLenhSX(stt: 3, thoiGianDuKien: "08h00 19/11 - 08h00 22/11", kichCo: "D12", macThep: "CB400V", sanLuong: "3,000", coTinh: "40.2025/YCCN - P.CN", macPhoi: "CT5", soOrder: "1040004607"),
            MucDongLenhSX(stt: 4, thoiGianDuKien: "08h00 19/11 - 08h00 22/11", kichCo: "D12", macThep: "CB500V", sanLuong: "3,000", coTinh: "40.2025/YCCN - P.CN", macPhoi: "CT5V", soOrder: "1040004608"),
            MucDongLenhSX(stt: 5, thoiGianDuKien: "08h00 19/11 - 08h00 22/11", kichCo: "D12HP", macThep: "CB300V", sanLuong: "3,000", coTinh: "40.2025/YCCN - P.CN", macPhoi: "CT5", soOrder: "1040004609"),
            MucDongLenhSX(stt: 6, thoiGianDuKien: "08h00 22/11 - 08h00 24/11", kichCo: "D14", macThep: "CB400V", sanLuong: "1,500", coTinh: "40.2025/YCCN - P.CN", macPhoi: "CT5", soOrder: "1040004610"),
            MucDongLenhSX(stt: 7, thoiGianDuKien: "08h00 22/11 - 08h00 24/11", kichCo: "D14", macThep: "CB500V", sanLuong: "1,500", coTinh: "40.2025/YCCN - P.CN", macPhoi: "CT5V", soOrder: "1040004611"),
            MucDongLenhSX(stt: 8, thoiGianDuKien: "08h00 22/11 - 08h00 24/11", kichCo: "D14HP", macThep: "CB300V", sanLuong: "3,000", coTinh: "40.2025/YCCN - P.CN", macPhoi: "CT5", soOrder: "1040004612"),
            MucDongLenhSX(stt: 9, thoiGianDuKien: "08h00 24/11 - 08h00 25/11", kichCo: "D22", macThep: "CB400V", sanLuong: "1,500", coTinh: "40.2025/YCCN - P.CN", macPhoi: "CT5", soOrder: "1040004629"),
            MucDongLenhSX(stt: 10, thoiGianDuKien: "08h00 24/11 - 08h00 25/11", kichCo: "D22", macThep: "CB500V", sanLuong: "2,000", coTinh: "40.2025/YCCN - P.CN", macPhoi: "CT5V", soOrder: "1040004630"),
            MucDongLenhSX(stt: 11, thoiGianDuKien: "08h00 25/11 - 08h00 26/11", kichCo: "D20", macThep: "CB400V", sanLuong: "2,000", coTinh: "40.2025/YCCN - P.CN", macPhoi: "CT5", soOrder: "1040004625"),
            MucDongLenhSX(stt: 12, thoiGianDuKien: "08h00 25/11 - 08h00 26/11", kichCo: "D20", macThep: "CB500V", sanLuong: "1,500", coTinh: "40.2025/YCCN - P.CN", macPhoi: "CT5V", soOrder: "1040004626")
        ]

        return DuLieuLenhSanXuat(
            tieuDe: "BẢNG LỆNH SẢN XUẤT",
            capNhatLuc: Date(),
            danhSachMuc: cacMuc
        )
    }
}

// MARK: - 2. Mô hình Xưởng Cán (Chỉ lưu siêu dữ liệu & ID ảnh Google Drive lên Supabase, KHÔNG lưu dữ liệu ảnh lên Supabase)

enum LoaiCotXuongCan: String, Codable, CaseIterable {
    case chu = "text"
    case anh = "image"

    var tenHienThi: String {
        switch self {
        case .chu: return "Chữ (Text)"
        case .anh: return "Ảnh chụp (Image)"
        }
    }

    var bieuTuong: String {
        switch self {
        case .chu: return "text.alignleft"
        case .anh: return "camera.fill"
        }
    }
}

struct CotXuongCan: Codable, Hashable, Identifiable {
    var id: String = UUID().uuidString
    var tenCot: String
    var loai: LoaiCotXuongCan
    var thuTu: Int
}

struct ThongTinAnhXuongCan: Codable, Hashable {
    var maAnh: String
    var driveFileId: String?
    var driveUrl: String?
    var capNhatLuc: Date = Date()
    var daTaiLenDrive: Bool = false

    enum CodingKeys: String, CodingKey {
        case maAnh, driveFileId, driveUrl, capNhatLuc, daTaiLenDrive
    }
}

struct GiaTriOXuongCan: Codable, Hashable {
    var vanBan: String?
    var anh: ThongTinAnhXuongCan?
}

struct DongXuongCan: Codable, Hashable, Identifiable {
    var id: String = UUID().uuidString
    var giaTri: [String: GiaTriOXuongCan] = [:]
    var capNhatLuc: Date = Date()
}

struct BangXuongCan: Codable, Hashable, Identifiable {
    var id: String = UUID().uuidString
    var tenBang: String
    var moTa: String = ""
    var cot: [CotXuongCan]
    var dong: [DongXuongCan]
    var capNhatLuc: Date = Date()
}

// MARK: - 2B. Mô hình Báo Cáo TBM Đầu Ca

struct DuLieuBaoCaoTBM: Codable, Hashable {
    var kip: String = "1A"
    var khoaNgayLuu: String = ""
    var soNhanVienDiLam: String = "9"
    var tongSoNhanVien: String = "9"
    var noiDungMau: String = ""

    static let noiDungMuc2Va3MacDinh = """
2. Kiểm tra, phổ biến ATMT/NQLĐ
- Kiểm tra BHLĐ
- Kiểm tra sức khỏe
- Phổ biến các mối nguy tại vị trí làm việc: Cuốn kẹp, điện giật, văng bắn hóa chất.
- Hướng dẫn xử lý các lỗi cơ bản trong quá trình vận hành.
- Phân công vệ sinh quét dọn khu vực quản lý
- Phổ biến các quy định của Công ty
- Phổ biến các tồn đọng/ vi phạm của ca trước. Phân công khắc phục
3. Phân công bàn giao công việc sản xuất trong ca
"""

    static func taoVanBanMacDinh(kip: String, ngay: Date, diLam: String, tongSo: String) -> String {
        let chuoiNgay = TienIchLich.dinhDangNgayViet.string(from: ngay)
        let x = diLam.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? "9" : diLam.trimmingCharacters(in: .whitespacesAndNewlines)
        let y = tongSo.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? "9" : tongSo.trimmingCharacters(in: .whitespacesAndNewlines)
        return """
Tổ Vận hành thực hiện TBM đầu ca \(kip) ngày \(chuoiNgay)
1. Nhân sự: \(x)/\(y)
\(noiDungMuc2Va3MacDinh)
"""
    }

    static func capNhatThongSoTrongVanBan(
        vanBanGoc: String,
        kip: String,
        ngay: Date,
        diLam: String,
        tongSo: String
    ) -> String {
        let chuoiNgay = TienIchLich.dinhDangNgayViet.string(from: ngay)
        let x = diLam.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? "9" : diLam.trimmingCharacters(in: .whitespacesAndNewlines)
        let y = tongSo.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? "9" : tongSo.trimmingCharacters(in: .whitespacesAndNewlines)

        let trimmed = vanBanGoc.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else {
            return taoVanBanMacDinh(kip: kip, ngay: ngay, diLam: x, tongSo: y)
        }

        var cacDong = vanBanGoc.components(separatedBy: "\n")
        var daCapNhatTieuDe = false
        var daCapNhatNhanSu = false

        for i in 0..<cacDong.count {
            let dongTrim = cacDong[i].trimmingCharacters(in: .whitespaces)
            let dongLower = dongTrim.lowercased()

            if !daCapNhatTieuDe && (i == 0 || dongLower.contains("tbm") || dongLower.hasPrefix("tổ vận hành")) {
                var dongMoi = cacDong[i]
                // Thay thế placeholder "kip" hoặc mã kíp "1A"/"2A"
                if let rKip = dongMoi.range(of: "\\b(1A|2A|kip)\\b", options: [.regularExpression, .caseInsensitive]) {
                    dongMoi.replaceSubrange(rKip, with: kip)
                } else if let rDauCa = dongMoi.range(of: "đầu ca", options: .caseInsensitive) {
                    dongMoi.replaceSubrange(rDauCa, with: "đầu ca \(kip)")
                }

                // Thay thế ngày dạng dd/MM/yyyy hoặc chữ "ngày" ở cuối dòng tiêu đề
                if let rNgaySo = dongMoi.range(of: "\\b\\d{1,2}/\\d{1,2}(?:/\\d{2,4})?\\b", options: .regularExpression) {
                    dongMoi.replaceSubrange(rNgaySo, with: chuoiNgay)
                } else if let rChuNgay = dongMoi.range(of: "\\bngày\\s*$", options: [.regularExpression, .caseInsensitive]) {
                    dongMoi.replaceSubrange(rChuNgay, with: "ngày \(chuoiNgay)")
                } else if !dongMoi.contains(chuoiNgay) {
                    dongMoi += " ngày \(chuoiNgay)"
                }

                cacDong[i] = dongMoi
                daCapNhatTieuDe = true
                continue
            }

            if !daCapNhatNhanSu && (dongLower.hasPrefix("1. nhân sự") || dongLower.hasPrefix("1. nhan su") || dongLower.hasPrefix("nhân sự:")) {
                if let rTyLe = cacDong[i].range(of: "(\\d+\\s*/\\s*\\d+|\\bx\\s*/\\s*y\\b)", options: [.regularExpression, .caseInsensitive]) {
                    cacDong[i].replaceSubrange(rTyLe, with: "\(x)/\(y)")
                } else {
                    cacDong[i] = "1. Nhân sự: \(x)/\(y)"
                }
                daCapNhatNhanSu = true
            }
        }

        return cacDong.joined(separator: "\n")
    }

    init(
        kip: String = "1A",
        khoaNgayLuu: String = "",
        soNhanVienDiLam: String = "9",
        tongSoNhanVien: String = "9",
        noiDungMau: String = ""
    ) {
        self.kip = kip
        self.khoaNgayLuu = khoaNgayLuu
        self.soNhanVienDiLam = soNhanVienDiLam
        self.tongSoNhanVien = tongSoNhanVien
        self.noiDungMau = noiDungMau
    }

    enum CodingKeys: String, CodingKey {
        case kip, khoaNgayLuu, soNhanVienDiLam, tongSoNhanVien, noiDungMau
    }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        self.kip = (try? c.decodeIfPresent(String.self, forKey: .kip)) ?? "1A"
        self.khoaNgayLuu = (try? c.decodeIfPresent(String.self, forKey: .khoaNgayLuu)) ?? ""
        self.soNhanVienDiLam = (try? c.decodeIfPresent(String.self, forKey: .soNhanVienDiLam)) ?? "9"
        self.tongSoNhanVien = (try? c.decodeIfPresent(String.self, forKey: .tongSoNhanVien)) ?? "9"
        self.noiDungMau = (try? c.decodeIfPresent(String.self, forKey: .noiDungMau)) ?? ""
    }
}

// MARK: - 2C. Mô hình Ngày Giỗ, Sự Kiện Trong Năm & Chuyển Đổi Âm Dương Lịch Việt Nam (UTC+7)

struct NgayAmLich: Hashable {
    let ngay: Int
    let thang: Int
    let nam: Int
    let laThangNhuan: Bool

    var chuoiNgan: String {
        let nhuan = laThangNhuan ? " (nhuận)" : ""
        return String(format: "%02d/%02d%@", ngay, thang, nhuan)
    }

    var chuoiDayDu: String {
        let nhuan = laThangNhuan ? " nhuận" : ""
        return String(format: "%02d/%02d%@/%d ÂL", ngay, thang, nhuan, nam)
    }
}

enum LichAmVietNam {
    private static let pi = Double.pi

    private static let thienCan = ["Canh", "Tân", "Nhâm", "Quý", "Giáp", "Ất", "Bính", "Đinh", "Mậu", "Kỷ"]
    private static let diaChi = ["Thân", "Dậu", "Tuất", "Hợi", "Tý", "Sửu", "Dần", "Mão", "Thìn", "Tỵ", "Ngọ", "Mùi"]

    static func tenCanChiNam(_ namAm: Int) -> String {
        let iCan = ((namAm % 10) + 10) % 10
        let iChi = ((namAm % 12) + 12) % 12
        return "\(thienCan[iCan]) \(diaChi[iChi])"
    }

    private static func jdFromDate(dd: Int, mm: Int, yy: Int) -> Int {
        let a = (14 - mm) / 12
        let y = yy + 4800 - a
        let m = mm + 12 * a - 3
        var jd = dd + (153 * m + 2) / 5 + 365 * y + y / 4 - y / 100 + y / 400 - 32045
        if jd < 2299161 {
            jd = dd + (153 * m + 2) / 5 + 365 * y + y / 4 - 32083
        }
        return jd
    }

    private static func jdToDate(_ jd: Int) -> (ngay: Int, thang: Int, nam: Int) {
        let b: Int
        let c: Int
        if jd > 2299160 {
            let a = jd + 32044
            b = (4 * a + 3) / 146097
            c = a - (b * 146097) / 4
        } else {
            b = 0
            c = jd + 32082
        }
        let d = (4 * c + 3) / 1461
        let e = c - (1461 * d) / 4
        let m = (5 * e + 2) / 153
        let day = e - (153 * m + 2) / 5 + 1
        let month = m + 3 - 12 * (m / 10)
        let year = b * 100 + d - 4800 + m / 10
        return (day, month, year)
    }

    private static func newMoon(_ k: Int) -> Double {
        let kf = Double(k)
        let T = kf / 1236.85
        let T2 = T * T
        let T3 = T2 * T
        let dr = pi / 180.0
        var jd1 = 2415020.75933 + 29.53058868 * kf + 0.0001178 * T2 - 0.000000155 * T3
        jd1 += 0.00033 * sin((166.56 + 132.87 * T - 0.009173 * T2) * dr)
        let M = 359.2242 + 29.10535608 * kf - 0.0000333 * T2 - 0.00000347 * T3
        let Mpr = 306.0253 + 385.81691806 * kf + 0.0107306 * T2 + 0.00001236 * T3
        let F = 21.2964 + 390.67050646 * kf - 0.0016528 * T2 - 0.00000239 * T3
        var C1 = (0.1734 - 0.000393 * T) * sin(M * dr) + 0.0021 * sin(2 * dr * M)
        C1 = C1 - 0.4068 * sin(Mpr * dr) + 0.0161 * sin(dr * 2 * Mpr)
        C1 = C1 - 0.0004 * sin(dr * 3 * Mpr)
        C1 = C1 + 0.0104 * sin(dr * 2 * F) - 0.0051 * sin(dr * (M + Mpr))
        C1 = C1 - 0.0074 * sin(dr * (M - Mpr)) + 0.0004 * sin(dr * (2 * F + M))
        C1 = C1 - 0.0004 * sin(dr * (2 * F - M)) - 0.0006 * sin(dr * (2 * F + Mpr))
        C1 = C1 + 0.0010 * sin(dr * (2 * F - Mpr)) + 0.0005 * sin(dr * (2 * Mpr + M))
        let deltat: Double
        if T < -11 {
            deltat = 0.001 + 0.000839 * T + 0.0002261 * T2 - 0.00000845 * T3 - 0.000000081 * T * T3
        } else {
            deltat = -0.000278 + 0.000265 * T + 0.000262 * T2
        }
        return jd1 + C1 - deltat
    }

    private static func sunLongitude(_ jdn: Double) -> Double {
        let T = (jdn - 2451545.0) / 36525.0
        let T2 = T * T
        let dr = pi / 180.0
        let M = 357.52910 + 35999.05030 * T - 0.0001559 * T2 - 0.00000048 * T * T2
        let L0 = 280.46645 + 36000.76983 * T + 0.0003032 * T2
        var DL = (1.914600 - 0.004817 * T - 0.000014 * T2) * sin(dr * M)
        DL = DL + (0.019993 - 0.000101 * T) * sin(dr * 2 * M) + 0.000290 * sin(dr * 3 * M)
        var L = (L0 + DL) * dr
        L = L - pi * 2 * floor(L / (pi * 2))
        return L
    }

    private static func getSunLongitude(dayNumber: Int, timeZone: Double = 7.0) -> Int {
        return Int(floor(sunLongitude(Double(dayNumber) - 0.5 - timeZone / 24.0) / pi * 6.0))
    }

    private static func getNewMoonDay(_ k: Int, timeZone: Double = 7.0) -> Int {
        return Int(floor(newMoon(k) + 0.5 + timeZone / 24.0))
    }

    private static func getLunarMonth11(_ yy: Int, timeZone: Double = 7.0) -> Int {
        let off = jdFromDate(dd: 31, mm: 12, yy: yy) - 2415021
        let k = Int(floor(Double(off) / 29.530588853))
        var nm = getNewMoonDay(k, timeZone: timeZone)
        let sunLong = getSunLongitude(dayNumber: nm, timeZone: timeZone)
        if sunLong >= 9 {
            nm = getNewMoonDay(k - 1, timeZone: timeZone)
        }
        return nm
    }

    private static func getLeapMonthOffset(_ a11: Int, timeZone: Double = 7.0) -> Int {
        let k = Int(floor((Double(a11) - 2415021.076998695) / 29.530588853 + 0.5))
        var last = 0
        var i = 1
        var arc = getSunLongitude(dayNumber: getNewMoonDay(k + i, timeZone: timeZone), timeZone: timeZone)
        repeat {
            last = arc
            i += 1
            arc = getSunLongitude(dayNumber: getNewMoonDay(k + i, timeZone: timeZone), timeZone: timeZone)
        } while arc != last && i < 14
        return i - 1
    }

    static func doiDuongSangAm(ngay: Int, thang: Int, nam: Int, muiGio: Double = 7.0) -> NgayAmLich {
        let dayNumber = jdFromDate(dd: ngay, mm: thang, yy: nam)
        let k = Int(floor((Double(dayNumber) - 2415021.076998695) / 29.530588853))
        var monthStart = getNewMoonDay(k + 1, timeZone: muiGio)
        if monthStart > dayNumber {
            monthStart = getNewMoonDay(k, timeZone: muiGio)
        }
        var a11 = getLunarMonth11(nam, timeZone: muiGio)
        var b11 = a11
        var lunarYear: Int
        if a11 >= monthStart {
            lunarYear = nam
            a11 = getLunarMonth11(nam - 1, timeZone: muiGio)
        } else {
            lunarYear = nam + 1
            b11 = getLunarMonth11(nam + 1, timeZone: muiGio)
        }
        let lunarDay = dayNumber - monthStart + 1
        let diff = Int(floor(Double(monthStart - a11) / 29.0))
        var lunarLeap = false
        var lunarMonth = diff + 11
        if b11 - a11 > 365 {
            let leapMonthDiff = getLeapMonthOffset(a11, timeZone: muiGio)
            if diff >= leapMonthDiff {
                lunarMonth = diff + 10
                if diff == leapMonthDiff {
                    lunarLeap = true
                }
            }
        }
        if lunarMonth > 12 {
            lunarMonth -= 12
        }
        if lunarMonth >= 11 && diff < 4 {
            lunarYear -= 1
        }
        return NgayAmLich(ngay: lunarDay, thang: lunarMonth, nam: lunarYear, laThangNhuan: lunarLeap)
    }

    static func doiDuongSangAm(_ date: Date, muiGio: Double = 7.0) -> NgayAmLich {
        let tp = TienIchLich.lich.dateComponents([.day, .month, .year], from: date)
        return doiDuongSangAm(
            ngay: tp.day ?? 1,
            thang: tp.month ?? 1,
            nam: tp.year ?? 2026,
            muiGio: muiGio
        )
    }

    static func thangNhuanCuaNam(_ namAm: Int, muiGio: Double = 7.0) -> Int? {
        // Kiểm tra tháng nhuận rơi vào năm âm namAm (từ tháng 1..10 nằm giữa a11(namAm-1)..b11(namAm), tháng 11..12 nằm giữa a11(namAm)..b11(namAm+1))
        let aPrev = getLunarMonth11(namAm - 1, timeZone: muiGio)
        let bCur = getLunarMonth11(namAm, timeZone: muiGio)
        if bCur - aPrev > 365 {
            let leapOff = getLeapMonthOffset(aPrev, timeZone: muiGio)
            var leapMonth = leapOff - 2
            if leapMonth <= 0 { leapMonth += 12 }
            if leapMonth < 11 {
                return leapMonth
            }
        }
        let bNext = getLunarMonth11(namAm + 1, timeZone: muiGio)
        if bNext - bCur > 365 {
            let leapOff = getLeapMonthOffset(bCur, timeZone: muiGio)
            var leapMonth = leapOff - 2
            if leapMonth <= 0 { leapMonth += 12 }
            if leapMonth >= 11 {
                return leapMonth
            }
        }
        return nil
    }

    private static func thongTinThangAm(thangAm: Int, namAm: Int, laThangNhuan: Bool, muiGio: Double = 7.0) -> (monthStart: Int, soNgay: Int)? {
        guard (1...12).contains(thangAm) else { return nil }
        let a11: Int
        let b11: Int
        if thangAm < 11 {
            a11 = getLunarMonth11(namAm - 1, timeZone: muiGio)
            b11 = getLunarMonth11(namAm, timeZone: muiGio)
        } else {
            a11 = getLunarMonth11(namAm, timeZone: muiGio)
            b11 = getLunarMonth11(namAm + 1, timeZone: muiGio)
        }
        let k = Int(floor(0.5 + (Double(a11) - 2415021.076998695) / 29.530588853))
        var off = thangAm - 11
        if off < 0 {
            off += 12
        }
        if b11 - a11 > 365 {
            let leapOff = getLeapMonthOffset(a11, timeZone: muiGio)
            var leapMonth = leapOff - 2
            if leapMonth <= 0 {
                leapMonth += 12
            }
            if laThangNhuan && thangAm != leapMonth {
                return nil
            } else if laThangNhuan || off >= leapOff {
                off += 1
            }
        } else if laThangNhuan {
            return nil
        }
        let monthStart = getNewMoonDay(k + off, timeZone: muiGio)
        let nextMonthStart = getNewMoonDay(k + off + 1, timeZone: muiGio)
        let soNgay = max(29, min(30, nextMonthStart - monthStart))
        return (monthStart, soNgay)
    }

    static func soNgayTrongThangAm(thangAm: Int, namAm: Int, laThangNhuan: Bool = false, muiGio: Double = 7.0) -> Int? {
        return thongTinThangAm(thangAm: thangAm, namAm: namAm, laThangNhuan: laThangNhuan, muiGio: muiGio)?.soNgay
    }

    static func doiAmSangDuong(ngayAm: Int, thangAm: Int, namAm: Int, laThangNhuan: Bool = false, muiGio: Double = 7.0) -> (ngay: Int, thang: Int, nam: Int, daDieuChinhNgay: Bool)? {
        guard (1...30).contains(ngayAm),
              let info = thongTinThangAm(thangAm: thangAm, namAm: namAm, laThangNhuan: laThangNhuan, muiGio: muiGio) else {
            return nil
        }
        let daDieuChinh = ngayAm > info.soNgay
        let ngayHopLe = min(ngayAm, info.soNgay)
        let d = jdToDate(info.monthStart + ngayHopLe - 1)
        return (d.ngay, d.thang, d.nam, daDieuChinh)
    }

    static func doiAmSangDate(ngayAm: Int, thangAm: Int, namAm: Int, laThangNhuan: Bool = false, muiGio: Double = 7.0) -> (date: Date, daDieuChinhNgay: Bool)? {
        guard let kq = doiAmSangDuong(ngayAm: ngayAm, thangAm: thangAm, namAm: namAm, laThangNhuan: laThangNhuan, muiGio: muiGio) else {
            return nil
        }
        var comp = DateComponents()
        comp.year = kq.nam
        comp.month = kq.thang
        comp.day = kq.ngay
        comp.hour = 0
        comp.minute = 0
        comp.second = 0
        guard let date = TienIchLich.lich.date(from: comp) else { return nil }
        return (date, kq.daDieuChinhNgay)
    }
}

enum LoaiSuKienNam: String, Codable, CaseIterable {
    case ngayGio = "ngayGio"
    case sinhNhat = "sinhNhat"
    case kyNiem = "kyNiem"
    case khac = "khac"

    var tenHienThi: String {
        switch self {
        case .ngayGio: return "Ngày giỗ"
        case .sinhNhat: return "Sinh nhật"
        case .kyNiem: return "Kỷ niệm"
        case .khac: return "Sự kiện"
        }
    }

    var bieuTuongEmoji: String {
        switch self {
        case .ngayGio: return "🕯️"
        case .sinhNhat: return "🎂"
        case .kyNiem: return "💐"
        case .khac: return "📌"
        }
    }
}

struct SuKienNam: Codable, Hashable, Identifiable {
    var id: String = UUID().uuidString
    var tenSuKien: String
    var loaiSuKien: LoaiSuKienNam = .ngayGio
    var laAmLich: Bool = true
    var ngay: Int
    var thang: Int
    var laThangNhuan: Bool = false
    var lapHangNam: Bool = true
    var namCuThe: Int? = nil
    var ghiChu: String = ""
    var batNhacNho: Bool = true

    init(
        id: String = UUID().uuidString,
        tenSuKien: String,
        loaiSuKien: LoaiSuKienNam = .ngayGio,
        laAmLich: Bool = true,
        ngay: Int,
        thang: Int,
        laThangNhuan: Bool = false,
        lapHangNam: Bool = true,
        namCuThe: Int? = nil,
        ghiChu: String = "",
        batNhacNho: Bool = true
    ) {
        self.id = id
        self.tenSuKien = tenSuKien
        self.loaiSuKien = loaiSuKien
        self.laAmLich = laAmLich
        self.ngay = ngay
        self.thang = thang
        self.laThangNhuan = laThangNhuan
        self.lapHangNam = lapHangNam
        self.namCuThe = namCuThe
        self.ghiChu = ghiChu
        self.batNhacNho = batNhacNho
    }

    enum CodingKeys: String, CodingKey {
        case id, tenSuKien, loaiSuKien, laAmLich, ngay, thang, laThangNhuan, lapHangNam, namCuThe, ghiChu, batNhacNho
    }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        self.id = (try? c.decodeIfPresent(String.self, forKey: .id)) ?? UUID().uuidString
        self.tenSuKien = (try? c.decodeIfPresent(String.self, forKey: .tenSuKien)) ?? ""
        self.loaiSuKien = (try? c.decodeIfPresent(LoaiSuKienNam.self, forKey: .loaiSuKien)) ?? .ngayGio
        self.laAmLich = (try? c.decodeIfPresent(Bool.self, forKey: .laAmLich)) ?? true
        self.ngay = (try? c.decodeIfPresent(Int.self, forKey: .ngay)) ?? 1
        self.thang = (try? c.decodeIfPresent(Int.self, forKey: .thang)) ?? 1
        self.laThangNhuan = (try? c.decodeIfPresent(Bool.self, forKey: .laThangNhuan)) ?? false
        self.lapHangNam = (try? c.decodeIfPresent(Bool.self, forKey: .lapHangNam)) ?? true
        self.namCuThe = try? c.decodeIfPresent(Int.self, forKey: .namCuThe)
        self.ghiChu = (try? c.decodeIfPresent(String.self, forKey: .ghiChu)) ?? ""
        self.batNhacNho = (try? c.decodeIfPresent(Bool.self, forKey: .batNhacNho)) ?? true
    }

    var chuoiNgayGoc: String {
        let nhuan = (laAmLich && laThangNhuan) ? " nhuận" : ""
        let namStr = (!lapHangNam && namCuThe != nil) ? "/\(namCuThe!)" : ""
        return String(format: "%02d/%02d%@%@", ngay, thang, nhuan, namStr)
    }

    private func ngayDuongTrongNam(_ nam: Int) -> (date: Date, ngayAm: NgayAmLich, daDieuChinhNgay: Bool)? {
        if laAmLich {
            let dungNhuan = laThangNhuan && (LichAmVietNam.thangNhuanCuaNam(nam) == thang)
            if laThangNhuan && !dungNhuan && !lapHangNam {
                return nil
            }
            guard let kq = LichAmVietNam.doiAmSangDate(ngayAm: ngay, thangAm: thang, namAm: nam, laThangNhuan: dungNhuan) else {
                return nil
            }
            let am = LichAmVietNam.doiDuongSangAm(kq.date)
            return (kq.date, am, kq.daDieuChinhNgay)
        } else {
            let lich = TienIchLich.lich
            var compThang = DateComponents()
            compThang.year = nam
            compThang.month = thang
            compThang.day = 1
            guard let dauThang = lich.date(from: compThang),
                  let range = lich.range(of: .day, in: .month, for: dauThang) else {
                return nil
            }
            let daDieuChinh = ngay > range.count
            let ngayHopLe = min(ngay, range.count)
            var comp = DateComponents()
            comp.year = nam
            comp.month = thang
            comp.day = ngayHopLe
            guard let date = lich.date(from: comp) else { return nil }
            let am = LichAmVietNam.doiDuongSangAm(date)
            return (date, am, daDieuChinh)
        }
    }

    func ngayDuongDienRa(tu mocNgay: Date = Date()) -> (ngayDuong: Date, ngayAm: NgayAmLich, soNgayConLai: Int, daDieuChinhNgay: Bool)? {
        let lich = TienIchLich.lich
        let dauMoc = lich.startOfDay(for: mocNgay)

        if !lapHangNam, let nam = namCuThe {
            guard let kq = ngayDuongTrongNam(nam) else { return nil }
            let soNgay = lich.dateComponents([.day], from: dauMoc, to: lich.startOfDay(for: kq.date)).day ?? 0
            return (kq.date, kq.ngayAm, soNgay, kq.daDieuChinhNgay)
        }

        let namCoSo = laAmLich ? LichAmVietNam.doiDuongSangAm(dauMoc).nam : lich.component(.year, from: dauMoc)
        var ungVien: [(date: Date, ngayAm: NgayAmLich, daDieuChinhNgay: Bool)] = []
        for nam in (namCoSo - 1)...(namCoSo + 2) {
            if let kq = ngayDuongTrongNam(nam), lich.startOfDay(for: kq.date) >= dauMoc {
                ungVien.append(kq)
            }
        }
        ungVien.sort { $0.date < $1.date }
        guard let ganNhat = ungVien.first else { return nil }
        let soNgay = lich.dateComponents([.day], from: dauMoc, to: lich.startOfDay(for: ganNhat.date)).day ?? 0
        return (ganNhat.date, ganNhat.ngayAm, soNgay, ganNhat.daDieuChinhNgay)
    }

    func cacNgayDuongTrongKhoang(tu batDau: Date, den ketThuc: Date) -> [(ngayDuong: Date, ngayAm: NgayAmLich)] {
        let lich = TienIchLich.lich
        let dau = lich.startOfDay(for: batDau)
        let cuoi = lich.startOfDay(for: ketThuc)

        if !lapHangNam, let nam = namCuThe {
            guard let kq = ngayDuongTrongNam(nam) else { return [] }
            let d = lich.startOfDay(for: kq.date)
            if d >= dau && d <= cuoi {
                return [(kq.date, kq.ngayAm)]
            }
            return []
        }

        let namDau = (laAmLich ? LichAmVietNam.doiDuongSangAm(dau).nam : lich.component(.year, from: dau)) - 1
        let namCuoi = (laAmLich ? LichAmVietNam.doiDuongSangAm(cuoi).nam : lich.component(.year, from: cuoi)) + 1
        var ketQua: [(ngayDuong: Date, ngayAm: NgayAmLich)] = []
        for nam in namDau...namCuoi {
            if let kq = ngayDuongTrongNam(nam) {
                let d = lich.startOfDay(for: kq.date)
                if d >= dau && d <= cuoi {
                    ketQua.append((kq.date, kq.ngayAm))
                }
            }
        }
        return ketQua.sorted { $0.ngayDuong < $1.ngayDuong }
    }
}

// MARK: - 3. Cấu hình & Cài đặt Ứng dụng

enum LoaiTabUngDung: String, Codable, CaseIterable {
    case xuongCan = "xuongCan"
    case troLyCan = "troLyCan"
    case lenhSanXuat = "lenhSanXuat"
    case calendar = "calendar"
    case ngayGioSuKien = "ngayGioSuKien"
    case thucDon = "thucDon"
    case notes = "notes"
    case sheets = "sheets"
    case media = "media"
    case reminders = "reminders"
    case timeMark = "timeMark"
    case caiDat = "caiDat"

    static var thuTuMacDinhChuoi: [String] {
        allCases.map(\.rawValue)
    }

    var tieuDeTab: String {
        switch self {
        case .xuongCan: return "Xưởng Cán"
        case .troLyCan: return "Trợ Lý Cán"
        case .lenhSanXuat: return "Lệnh SX"
        case .calendar: return "Lịch"
        case .ngayGioSuKien: return "Ngày giỗ & Sự kiện"
        case .thucDon: return "Thực đơn"
        case .notes: return "Ghi chú"
        case .sheets: return "Sheets"
        case .media: return "Media"
        case .reminders: return "Nhắc nhở"
        case .timeMark: return "TimeMark"
        case .caiDat: return "Cài đặt"
        }
    }

    var tenCaiDat: String {
        switch self {
        case .xuongCan: return "Tab Xưởng Cán"
        case .troLyCan: return "Tab Trợ Lý Cán (AI)"
        case .lenhSanXuat: return "Tab Lệnh sản xuất (OCR)"
        case .calendar: return "Tab Lịch làm việc"
        case .ngayGioSuKien: return "Tab Ngày giỗ & Sự kiện 🕯️"
        case .thucDon: return "Tab Thực đơn 🍱"
        case .notes: return "Tab Ghi chú"
        case .sheets: return "Tab Trang tính (Sheets)"
        case .media: return "Tab Media AI"
        case .reminders: return "Tab Nhắc nhở"
        case .timeMark: return "Tab TimeMark (Camera) 📷"
        case .caiDat: return "Tab Cài đặt (Luôn bật)"
        }
    }

    var bieuTuong: String {
        switch self {
        case .xuongCan: return "tablecells"
        case .troLyCan: return "wrench.and.screwdriver"
        case .lenhSanXuat: return "doc.text.viewfinder"
        case .calendar: return "calendar"
        case .ngayGioSuKien: return "calendar.badge.clock"
        case .thucDon: return "fork.knife"
        case .notes: return "doc.text"
        case .sheets: return "square.grid.2x2"
        case .media: return "sparkles.tv"
        case .reminders: return "alarm"
        case .timeMark: return "camera.viewfinder"
        case .caiDat: return "gearshape"
        }
    }

    var tagSo: Int {
        switch self {
        case .xuongCan: return 0
        case .lenhSanXuat: return 1
        case .calendar: return 3
        case .thucDon: return 4
        case .notes: return 5
        case .sheets: return 6
        case .media: return 7
        case .reminders: return 8
        case .troLyCan: return 10
        case .ngayGioSuKien: return 11
        case .timeMark: return 12
        case .caiDat: return 9
        }
    }
}

struct TrangThaiTab: Codable, Hashable {
    var xuongCan: Bool = true
    var troLyCan: Bool = true
    var lenhSanXuat: Bool = true
    var calendar: Bool = true
    var ngayGioSuKien: Bool = true
    var thucDon: Bool = true
    var notes: Bool = true
    var sheets: Bool = true
    var media: Bool = true
    var reminders: Bool = true
    var timeMark: Bool = true

    init(
        xuongCan: Bool = true,
        troLyCan: Bool = true,
        lenhSanXuat: Bool = true,
        calendar: Bool = true,
        ngayGioSuKien: Bool = true,
        thucDon: Bool = true,
        notes: Bool = true,
        sheets: Bool = true,
        media: Bool = true,
        reminders: Bool = true,
        timeMark: Bool = true
    ) {
        self.xuongCan = xuongCan
        self.troLyCan = troLyCan
        self.lenhSanXuat = lenhSanXuat
        self.calendar = calendar
        self.ngayGioSuKien = ngayGioSuKien
        self.thucDon = thucDon
        self.notes = notes
        self.sheets = sheets
        self.media = media
        self.reminders = reminders
        self.timeMark = timeMark
    }

    enum CodingKeys: String, CodingKey {
        case xuongCan, troLyCan, lenhSanXuat, calendar, ngayGioSuKien, thucDon, notes, sheets, media, reminders, timeMark
    }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        self.xuongCan = (try? c.decodeIfPresent(Bool.self, forKey: .xuongCan)) ?? true
        self.troLyCan = (try? c.decodeIfPresent(Bool.self, forKey: .troLyCan)) ?? true
        self.lenhSanXuat = (try? c.decodeIfPresent(Bool.self, forKey: .lenhSanXuat)) ?? true
        self.calendar = (try? c.decodeIfPresent(Bool.self, forKey: .calendar)) ?? true
        self.ngayGioSuKien = (try? c.decodeIfPresent(Bool.self, forKey: .ngayGioSuKien)) ?? true
        self.thucDon = (try? c.decodeIfPresent(Bool.self, forKey: .thucDon)) ?? true
        self.notes = (try? c.decodeIfPresent(Bool.self, forKey: .notes)) ?? true
        self.sheets = (try? c.decodeIfPresent(Bool.self, forKey: .sheets)) ?? true
        self.media = (try? c.decodeIfPresent(Bool.self, forKey: .media)) ?? true
        self.reminders = (try? c.decodeIfPresent(Bool.self, forKey: .reminders)) ?? true
        self.timeMark = (try? c.decodeIfPresent(Bool.self, forKey: .timeMark)) ?? true
    }

    func dangBat(_ loai: LoaiTabUngDung) -> Bool {
        switch loai {
        case .xuongCan: return xuongCan
        case .troLyCan: return troLyCan
        case .lenhSanXuat: return lenhSanXuat
        case .calendar: return calendar
        case .ngayGioSuKien: return ngayGioSuKien
        case .thucDon: return thucDon
        case .notes: return notes
        case .sheets: return sheets
        case .media: return media
        case .reminders: return reminders
        case .timeMark: return timeMark
        case .caiDat: return true
        }
    }

    mutating func datTrangThai(_ loai: LoaiTabUngDung, bat: Bool) {
        switch loai {
        case .xuongCan: xuongCan = bat
        case .troLyCan: troLyCan = bat
        case .lenhSanXuat: lenhSanXuat = bat
        case .calendar: calendar = bat
        case .ngayGioSuKien: ngayGioSuKien = bat
        case .thucDon: thucDon = bat
        case .notes: notes = bat
        case .sheets: sheets = bat
        case .media: media = bat
        case .reminders: reminders = bat
        case .timeMark: timeMark = bat
        case .caiDat: break
        }
    }
}

struct CaiDatUngDung: Codable {
    var giaoDienToi: Bool = false
    var giaoDienKinh: Bool = false
    var trangThaiTab: TrangThaiTab = TrangThaiTab()
    var thuTuTab: [String] = LoaiTabUngDung.thuTuMacDinhChuoi

    var danhSachLoaiTabTheoThuTu: [LoaiTabUngDung] {
        Self.chuanHoaDanhSachTab(thuTuTab)
    }

    static func chuanHoaDanhSachTab(_ danhSachChuoi: [String]) -> [LoaiTabUngDung] {
        var ketQua: [LoaiTabUngDung] = []
        for s in danhSachChuoi {
            if let loai = LoaiTabUngDung(rawValue: s), !ketQua.contains(loai) {
                ketQua.append(loai)
            }
        }
        for macDinh in LoaiTabUngDung.allCases where !ketQua.contains(macDinh) {
            if macDinh == .troLyCan, let idxXC = ketQua.firstIndex(of: .xuongCan) {
                ketQua.insert(.troLyCan, at: min(idxXC + 1, ketQua.count))
            } else if macDinh == .ngayGioSuKien, let idxCal = ketQua.firstIndex(of: .calendar) {
                ketQua.insert(.ngayGioSuKien, at: min(idxCal + 1, ketQua.count))
            } else if let idxCaiDat = ketQua.firstIndex(of: .caiDat) {
                ketQua.insert(macDinh, at: idxCaiDat)
            } else {
                ketQua.append(macDinh)
            }
        }
        return ketQua
    }
    var ngayBatDauChuKy: Date = Date()
    var daChonNgayBatDau: Bool = true
    var chuKyLamViec: [String] = ["ngay", "dem", "nghi"]
    var batThongBao: Bool = false
    var gioCaNgay: Date = TienIchLich.taoGio(gio: 6, phut: 0)
    var gioCaDem: Date = TienIchLich.taoGio(gio: 18, phut: 0)
    var gioNgayNghi: Date = TienIchLich.taoGio(gio: 8, phut: 0)
    var gioBinhThuong: Date = TienIchLich.taoGio(gio: 7, phut: 0)

    // Thông báo Thực đơn gồm 4 khung giờ ứng với Sáng - Trưa - Chiều - Đêm
    var batThongBaoThucDon: Bool = true
    var gioThongBaoThucDonSang: Date = TienIchLich.taoGio(gio: 6, phut: 0)
    var gioThongBaoThucDonTrua: Date = TienIchLich.taoGio(gio: 10, phut: 30)
    var gioThongBaoThucDonChieu: Date = TienIchLich.taoGio(gio: 16, phut: 30)
    var gioThongBaoThucDonDem: Date = TienIchLich.taoGio(gio: 22, phut: 30)

    // Thông báo Lệnh sản xuất vào khung giờ bắt đầu ca (Ca Ngày & Ca Đêm)
    var batThongBaoLenhSX: Bool = true
    var gioThongBaoLenhSXCaNgay: Date = TienIchLich.taoGio(gio: 7, phut: 30)
    var gioThongBaoLenhSXCaDem: Date = TienIchLich.taoGio(gio: 19, phut: 30)

    // Thông báo Ngày giỗ & Sự kiện trong năm (đầu tháng & trước sự kiện 2 ngày)
    var batThongBaoSuKienNam: Bool = true
    var gioThongBaoSuKienNam: Date = TienIchLich.taoGio(gio: 7, phut: 30)

    var geminiApiKey: String = ""
    var geminiModel: String = "gemini-3.5-flash-lite"
    var sheetWebhookUrl: String = "https://script.google.com/macros/s/AKfycbwmGmcshrvrCsfmqXmj1qlyERulh0CtawveADAMK8rwR4g-Oa5h4NMEo73EiSrIiNcK/exec"

    var tenHienThiModelGemini: String {
        if geminiModel.contains("3.1") {
            return "Gemini 3.1 Flash Lite"
        }
        return "Gemini 3.5 Flash Lite"
    }

    // Cấu hình Google Drive OAuth 2.0 cho Xưởng Cán
    var driveKey: String = ""
    var driveFolderId: String = ""
    var driveScriptUrl: String = ""
    var driveClientId: String = HangSoDriveMacDinh.clientId
    var driveClientSecret: String = HangSoDriveMacDinh.clientSecret
    var driveRefreshToken: String = HangSoDriveMacDinh.refreshToken

    init() {}

    enum CodingKeys: String, CodingKey {
        case giaoDienToi, giaoDienKinh, trangThaiTab, thuTuTab, ngayBatDauChuKy, daChonNgayBatDau, chuKyLamViec
        case batThongBao, gioCaNgay, gioCaDem, gioNgayNghi, gioBinhThuong
        case batThongBaoThucDon
        case gioThongBaoThucDonSang, gioThongBaoThucDonTrua, gioThongBaoThucDonChieu, gioThongBaoThucDonDem
        case gioThongBaoThucDonNgay
        case batThongBaoLenhSX, gioThongBaoLenhSXCaNgay, gioThongBaoLenhSXCaDem
        case batThongBaoSuKienNam, gioThongBaoSuKienNam
        case geminiApiKey, geminiModel, sheetWebhookUrl
        case driveKey, driveFolderId, driveScriptUrl, driveClientId, driveClientSecret, driveRefreshToken
    }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        self.giaoDienToi = (try? c.decodeIfPresent(Bool.self, forKey: .giaoDienToi)) ?? false
        if UserDefaults.standard.object(forKey: "SAVED_GLASS_UI_V1") != nil {
            self.giaoDienKinh = UserDefaults.standard.bool(forKey: "SAVED_GLASS_UI_V1")
        } else {
            self.giaoDienKinh = (try? c.decodeIfPresent(Bool.self, forKey: .giaoDienKinh)) ?? false
        }
        self.trangThaiTab = (try? c.decodeIfPresent(TrangThaiTab.self, forKey: .trangThaiTab)) ?? TrangThaiTab()
        if let daLuuUD = UserDefaults.standard.stringArray(forKey: "SAVED_TAB_ORDER_V1"), !daLuuUD.isEmpty {
            self.thuTuTab = Self.chuanHoaDanhSachTab(daLuuUD).map(\.rawValue)
        } else if let daLuuJSON = try? c.decodeIfPresent([String].self, forKey: .thuTuTab), !daLuuJSON.isEmpty {
            self.thuTuTab = Self.chuanHoaDanhSachTab(daLuuJSON).map(\.rawValue)
        } else {
            self.thuTuTab = LoaiTabUngDung.thuTuMacDinhChuoi
        }
        self.ngayBatDauChuKy = (try? c.decodeIfPresent(Date.self, forKey: .ngayBatDauChuKy)) ?? Date()
        self.daChonNgayBatDau = (try? c.decodeIfPresent(Bool.self, forKey: .daChonNgayBatDau)) ?? true
        self.chuKyLamViec = (try? c.decodeIfPresent([String].self, forKey: .chuKyLamViec)) ?? ["ngay", "dem", "nghi"]
        self.batThongBao = (try? c.decodeIfPresent(Bool.self, forKey: .batThongBao)) ?? false
        self.gioCaNgay = (try? c.decodeIfPresent(Date.self, forKey: .gioCaNgay)) ?? TienIchLich.taoGio(gio: 6, phut: 0)
        self.gioCaDem = (try? c.decodeIfPresent(Date.self, forKey: .gioCaDem)) ?? TienIchLich.taoGio(gio: 18, phut: 0)
        self.gioNgayNghi = (try? c.decodeIfPresent(Date.self, forKey: .gioNgayNghi)) ?? TienIchLich.taoGio(gio: 8, phut: 0)
        self.gioBinhThuong = (try? c.decodeIfPresent(Date.self, forKey: .gioBinhThuong)) ?? TienIchLich.taoGio(gio: 7, phut: 0)
        self.batThongBaoThucDon = (try? c.decodeIfPresent(Bool.self, forKey: .batThongBaoThucDon)) ?? true
        self.gioThongBaoThucDonSang = (try? c.decodeIfPresent(Date.self, forKey: .gioThongBaoThucDonSang)) ?? TienIchLich.taoGio(gio: 6, phut: 0)
        self.gioThongBaoThucDonTrua = (try? c.decodeIfPresent(Date.self, forKey: .gioThongBaoThucDonTrua)) ?? TienIchLich.taoGio(gio: 10, phut: 30)
        self.gioThongBaoThucDonChieu = (try? c.decodeIfPresent(Date.self, forKey: .gioThongBaoThucDonChieu)) ?? TienIchLich.taoGio(gio: 16, phut: 30)
        self.gioThongBaoThucDonDem = (try? c.decodeIfPresent(Date.self, forKey: .gioThongBaoThucDonDem)) ?? TienIchLich.taoGio(gio: 22, phut: 30)
        self.batThongBaoLenhSX = (try? c.decodeIfPresent(Bool.self, forKey: .batThongBaoLenhSX)) ?? true
        self.gioThongBaoLenhSXCaNgay = (try? c.decodeIfPresent(Date.self, forKey: .gioThongBaoLenhSXCaNgay)) ?? TienIchLich.taoGio(gio: 7, phut: 30)
        self.gioThongBaoLenhSXCaDem = (try? c.decodeIfPresent(Date.self, forKey: .gioThongBaoLenhSXCaDem)) ?? TienIchLich.taoGio(gio: 19, phut: 30)
        self.batThongBaoSuKienNam = (try? c.decodeIfPresent(Bool.self, forKey: .batThongBaoSuKienNam)) ?? true
        self.gioThongBaoSuKienNam = (try? c.decodeIfPresent(Date.self, forKey: .gioThongBaoSuKienNam)) ?? TienIchLich.taoGio(gio: 7, phut: 30)
        self.geminiApiKey = (try? c.decodeIfPresent(String.self, forKey: .geminiApiKey)) ?? ""
        let mModel = (try? c.decodeIfPresent(String.self, forKey: .geminiModel)) ?? "gemini-3.5-flash-lite"
        self.geminiModel = mModel.isEmpty ? "gemini-3.5-flash-lite" : mModel
        self.sheetWebhookUrl = (try? c.decodeIfPresent(String.self, forKey: .sheetWebhookUrl)) ?? "https://script.google.com/macros/s/AKfycbwmGmcshrvrCsfmqXmj1qlyERulh0CtawveADAMK8rwR4g-Oa5h4NMEo73EiSrIiNcK/exec"
        self.driveKey = (try? c.decodeIfPresent(String.self, forKey: .driveKey)) ?? ""
        self.driveFolderId = (try? c.decodeIfPresent(String.self, forKey: .driveFolderId)) ?? ""
        self.driveScriptUrl = (try? c.decodeIfPresent(String.self, forKey: .driveScriptUrl)) ?? ""
        self.driveClientId = (try? c.decodeIfPresent(String.self, forKey: .driveClientId)) ?? HangSoDriveMacDinh.clientId
        self.driveClientSecret = (try? c.decodeIfPresent(String.self, forKey: .driveClientSecret)) ?? HangSoDriveMacDinh.clientSecret
        self.driveRefreshToken = (try? c.decodeIfPresent(String.self, forKey: .driveRefreshToken)) ?? HangSoDriveMacDinh.refreshToken
    }

    func encode(to encoder: Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        try c.encode(giaoDienToi, forKey: .giaoDienToi)
        try c.encode(giaoDienKinh, forKey: .giaoDienKinh)
        try c.encode(trangThaiTab, forKey: .trangThaiTab)
        try c.encode(Self.chuanHoaDanhSachTab(thuTuTab).map(\.rawValue), forKey: .thuTuTab)
        try c.encode(ngayBatDauChuKy, forKey: .ngayBatDauChuKy)
        try c.encode(daChonNgayBatDau, forKey: .daChonNgayBatDau)
        try c.encode(chuKyLamViec, forKey: .chuKyLamViec)
        try c.encode(batThongBao, forKey: .batThongBao)
        try c.encode(gioCaNgay, forKey: .gioCaNgay)
        try c.encode(gioCaDem, forKey: .gioCaDem)
        try c.encode(gioNgayNghi, forKey: .gioNgayNghi)
        try c.encode(gioBinhThuong, forKey: .gioBinhThuong)
        try c.encode(batThongBaoThucDon, forKey: .batThongBaoThucDon)
        try c.encode(gioThongBaoThucDonSang, forKey: .gioThongBaoThucDonSang)
        try c.encode(gioThongBaoThucDonTrua, forKey: .gioThongBaoThucDonTrua)
        try c.encode(gioThongBaoThucDonChieu, forKey: .gioThongBaoThucDonChieu)
        try c.encode(gioThongBaoThucDonDem, forKey: .gioThongBaoThucDonDem)
        try c.encode(batThongBaoLenhSX, forKey: .batThongBaoLenhSX)
        try c.encode(gioThongBaoLenhSXCaNgay, forKey: .gioThongBaoLenhSXCaNgay)
        try c.encode(gioThongBaoLenhSXCaDem, forKey: .gioThongBaoLenhSXCaDem)
        try c.encode(batThongBaoSuKienNam, forKey: .batThongBaoSuKienNam)
        try c.encode(gioThongBaoSuKienNam, forKey: .gioThongBaoSuKienNam)
        try c.encode(geminiApiKey, forKey: .geminiApiKey)
        try c.encode(geminiModel, forKey: .geminiModel)
        try c.encode(sheetWebhookUrl, forKey: .sheetWebhookUrl)
        try c.encode(driveKey, forKey: .driveKey)
        try c.encode(driveFolderId, forKey: .driveFolderId)
        try c.encode(driveScriptUrl, forKey: .driveScriptUrl)
        try c.encode(driveClientId, forKey: .driveClientId)
        try c.encode(driveClientSecret, forKey: .driveClientSecret)
        try c.encode(driveRefreshToken, forKey: .driveRefreshToken)
    }

    mutating func chuanHoaKeyDrive() {
        let ud = UserDefaults.standard
        if driveClientId.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            driveClientId = ud.string(forKey: "DRIVE_OAUTH_CLIENT_ID") ?? HangSoDriveMacDinh.clientId
        }
        if driveClientId.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            driveClientId = HangSoDriveMacDinh.clientId
        }

        if driveClientSecret.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            driveClientSecret = ud.string(forKey: "DRIVE_OAUTH_CLIENT_SECRET") ?? HangSoDriveMacDinh.clientSecret
        }
        if driveClientSecret.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            driveClientSecret = HangSoDriveMacDinh.clientSecret
        }

        if driveRefreshToken.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            driveRefreshToken = ud.string(forKey: "DRIVE_OAUTH_REFRESH_TOKEN") ?? HangSoDriveMacDinh.refreshToken
        }
        if driveRefreshToken.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            driveRefreshToken = HangSoDriveMacDinh.refreshToken
        }

        let fId = driveFolderId.trimmingCharacters(in: .whitespacesAndNewlines)
        if fId.contains(" ") {
            driveFolderId = ""
        } else {
            driveFolderId = fId
        }
        driveScriptUrl = ""

        if geminiApiKey.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            geminiApiKey = ud.string(forKey: "GEMINI_API_KEY_SAVED") ?? ""
        }
        if geminiModel.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            geminiModel = ud.string(forKey: "GEMINI_MODEL_SAVED") ?? "gemini-3.5-flash-lite"
        }
        if let daLuuUD = ud.stringArray(forKey: "SAVED_TAB_ORDER_V1"), !daLuuUD.isEmpty, thuTuTab == LoaiTabUngDung.thuTuMacDinhChuoi {
            thuTuTab = Self.chuanHoaDanhSachTab(daLuuUD).map(\.rawValue)
        } else {
            thuTuTab = Self.chuanHoaDanhSachTab(thuTuTab).map(\.rawValue)
        }
    }
}

// MARK: - 4. Bảng màu Giao diện

struct BangMauChuDe {
    let laToi: Bool
    var bg: UIColor { laToi ? UIColor(red: 0.06, green: 0.09, blue: 0.16, alpha: 1) : UIColor(red: 0.97, green: 0.98, blue: 0.99, alpha: 1) }
    var card: UIColor { laToi ? UIColor(red: 0.12, green: 0.16, blue: 0.23, alpha: 1) : .white }
    var text: UIColor { laToi ? UIColor(red: 0.95, green: 0.96, blue: 0.98, alpha: 1) : UIColor(red: 0.06, green: 0.09, blue: 0.16, alpha: 1) }
    var subText: UIColor { laToi ? UIColor(red: 0.58, green: 0.64, blue: 0.72, alpha: 1) : UIColor(red: 0.39, green: 0.45, blue: 0.55, alpha: 1) }
    var border: UIColor { laToi ? UIColor(red: 0.20, green: 0.25, blue: 0.33, alpha: 1) : UIColor(red: 0.89, green: 0.91, blue: 0.94, alpha: 1) }
    var primary: UIColor { laToi ? UIColor(red: 0.22, green: 0.74, blue: 0.97, alpha: 1) : UIColor(red: 0.01, green: 0.52, blue: 0.78, alpha: 1) }
    var iconBg: UIColor { laToi ? UIColor(red: 0.15, green: 0.20, blue: 0.28, alpha: 1) : UIColor(red: 0.95, green: 0.96, blue: 0.98, alpha: 1) }
    var success: UIColor { laToi ? UIColor(red: 0.20, green: 0.83, blue: 0.60, alpha: 1) : UIColor(red: 0.06, green: 0.73, blue: 0.51, alpha: 1) }
    var error: UIColor { laToi ? UIColor(red: 0.97, green: 0.44, blue: 0.44, alpha: 1) : UIColor(red: 0.94, green: 0.27, blue: 0.27, alpha: 1) }
    var xuongCanAccent: UIColor { laToi ? UIColor(red: 0.98, green: 0.57, blue: 0.24, alpha: 1) : UIColor(red: 0.92, green: 0.35, blue: 0.05, alpha: 1) }
}

extension Notification.Name {
    static let caiDatThayDoi = Notification.Name("CaiDatUngDungThayDoi")
    static let duLieuDongBoXong = Notification.Name("DuLieuDongBoXong")
    static let xuongCanCapNhat = Notification.Name("XuongCanCapNhat")
    static let thucDonCapNhat = Notification.Name("ThucDonCapNhat")
    static let lenhSanXuatCapNhat = Notification.Name("LenhSanXuatCapNhat")
    static let suKienNamCapNhat = Notification.Name("SuKienNamCapNhat")
    static let trangThaiDongBoThayDoi = Notification.Name("TrangThaiDongBoThayDoi")
}

// MARK: - 5. Kho Lưu Trữ Cục Bộ & Tự Động Di Chuyển Dữ Liệu Cũ

final class ThuMucDuLieu {
    static let dungChung = ThuMucDuLieu()

    let thuMuc: URL
    let thuMucAnhCache: URL
    let tepLich: URL
    let tepGhiChuNhanh: URL
    let tepNhacNho: URL
    let tepCaiDat: URL
    let tepXuongCan: URL
    let tepThucDon: URL
    let tepLenhSanXuat: URL
    let tepBaoCao: URL
    let tepSuKienNam: URL
    let tepHinhNenKinh: URL

    private let maHoa: JSONEncoder = {
        let bo = JSONEncoder()
        bo.outputFormatting = [.prettyPrinted, .sortedKeys]
        bo.dateEncodingStrategy = .iso8601
        return bo
    }()

    private let giaiMa: JSONDecoder = {
        let bo = JSONDecoder()
        bo.dateDecodingStrategy = .custom { decoder in
            let container = try decoder.singleValueContainer()
            let str = try container.decode(String.self)
            if let d = TienIchLich.docNgayISO(str) {
                return d
            }
            throw DecodingError.dataCorruptedError(in: container, debugDescription: "Invalid date: \(str)")
        }
        return bo
    }()

    private init() {
        let documents = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
        thuMuc = documents.appendingPathComponent("DuLieuGhiChu", isDirectory: true)
        thuMucAnhCache = thuMuc.appendingPathComponent("AnhCacheXuongCan", isDirectory: true)
        tepLich = thuMuc.appendingPathComponent("lich-ghi-chu.json")
        tepGhiChuNhanh = thuMuc.appendingPathComponent("ghi-chu-nhanh.json")
        tepNhacNho = thuMuc.appendingPathComponent("nhac-nho.json")
        tepCaiDat = thuMuc.appendingPathComponent("cai-dat.json")
        tepXuongCan = thuMuc.appendingPathComponent("xuong-can.json")
        tepThucDon = thuMuc.appendingPathComponent("thuc-don.json")
        tepLenhSanXuat = thuMuc.appendingPathComponent("lenh-san-xuat.json")
        tepBaoCao = thuMuc.appendingPathComponent("bao-cao-tbm.json")
        tepSuKienNam = thuMuc.appendingPathComponent("su-kien-nam.json")
        tepHinhNenKinh = thuMuc.appendingPathComponent("hinh-nen-kinh.jpg")

        try? FileManager.default.createDirectory(at: thuMuc, withIntermediateDirectories: true)
        try? FileManager.default.createDirectory(at: thuMucAnhCache, withIntermediateDirectories: true)
    }

    func taoBoGiaiMaAnToan() -> JSONDecoder {
        let bo = JSONDecoder()
        bo.dateDecodingStrategy = .custom { decoder in
            let container = try decoder.singleValueContainer()
            let str = try container.decode(String.self)
            if let d = TienIchLich.docNgayISO(str) {
                return d
            }
            throw DecodingError.dataCorruptedError(in: container, debugDescription: "Invalid date: \(str)")
        }
        return bo
    }

    func doc<T: Decodable>(_ loai: T.Type, tu tep: URL) -> T? {
        guard let data = try? Data(contentsOf: tep) else { return nil }
        return try? giaiMa.decode(loai, from: data)
    }

    func docNen<T: Decodable>(_ loai: T.Type, tu tep: URL, boGiaiMa: JSONDecoder) -> T? {
        guard let data = try? Data(contentsOf: tep) else { return nil }
        return try? boGiaiMa.decode(loai, from: data)
    }

    func giaiMaDuLieu<T: Decodable>(_ loai: T.Type, tu data: Data) -> T? {
        return try? giaiMa.decode(loai, from: data)
    }

    @discardableResult
    func ghi<T: Encodable>(_ giaTri: T, vao tep: URL) -> Bool {
        do {
            let data = try maHoa.encode(giaTri)
            try data.write(to: tep, options: .atomic)
            return true
        } catch {
            print("Lỗi ghi tệp \(tep.lastPathComponent): \(error.localizedDescription)")
            return false
        }
    }
}

final class KhoDuLieu {
    static let dungChung = KhoDuLieu()

    private(set) var ghiChuLich: [String: GhiChuNgay] = [:]
    private(set) var ghiChuNhanh: [GhiChuNhanh] = []
    private(set) var nhacNho: [SuKienNhacNho] = []
    private(set) var danhSachBangXuongCan: [BangXuongCan] = []
    private(set) var duLieuThucDon: DuLieuThucDon = DuLieuThucDon.duLieuMauThang11()
    private(set) var duLieuLenhSX: DuLieuLenhSanXuat = DuLieuLenhSanXuat.mauHoaPhatDungQuat()
    private(set) var duLieuBaoCao: DuLieuBaoCaoTBM = DuLieuBaoCaoTBM()
    private(set) var danhSachSuKienNam: [SuKienNam] = []
    var caiDat: CaiDatUngDung = CaiDatUngDung()

    var mauSac: BangMauChuDe {
        BangMauChuDe(laToi: caiDat.giaoDienToi)
    }

    private(set) var daNapXongLanDau: Bool = false
    private var danhSachChoNapXong: [() -> Void] = []

    func khiNapXongLanDau(_ hoanThanh: @escaping () -> Void) {
        if daNapXongLanDau {
            hoanThanh()
        } else {
            danhSachChoNapXong.append(hoanThanh)
        }
    }

    private init() {
        napNhanhKhiKhoiDong()
    }

    /// Chỉ đọc tệp Cài đặt siêu nhẹ trên luồng chính để mở app tức thì,
    /// các tệp dữ liệu lớn (đặc biệt Bảng Cán chứa ảnh Base64) được giải mã ở luồng nền.
    private func napNhanhKhiKhoiDong() {
        let tm = ThuMucDuLieu.dungChung
        if var d = tm.doc(CaiDatUngDung.self, tu: tm.tepCaiDat) {
            let truoc = d
            d.chuanHoaKeyDrive()
            caiDat = d
            if d.driveClientId != truoc.driveClientId || d.driveClientSecret != truoc.driveClientSecret {
                DispatchQueue.global(qos: .utility).async {
                    tm.ghi(d, vao: tm.tepCaiDat)
                }
            }
        } else {
            caiDat.chuanHoaKeyDrive()
            let cdLuu = caiDat
            DispatchQueue.global(qos: .utility).async {
                tm.ghi(cdLuu, vao: tm.tepCaiDat)
            }
        }

        let caiDatHienTai = caiDat
        DispatchQueue.global(qos: .userInitiated).async { [weak self] in
            let boGiaiMa = tm.taoBoGiaiMaAnToan()

            let lich = tm.docNen([String: GhiChuNgay].self, tu: tm.tepLich, boGiaiMa: boGiaiMa)
            let ghiChu = tm.docNen([GhiChuNhanh].self, tu: tm.tepGhiChuNhanh, boGiaiMa: boGiaiMa)
            let nhac = tm.docNen([SuKienNhacNho].self, tu: tm.tepNhacNho, boGiaiMa: boGiaiMa)

            let xuongCanRaw = tm.docNen([BangXuongCan].self, tu: tm.tepXuongCan, boGiaiMa: boGiaiMa)
            let xuongCan: [BangXuongCan]
            if let d = xuongCanRaw, !d.isEmpty {
                xuongCan = Self.sapXepDanhSachBangAZ(d)
            } else {
                let cot1 = CotXuongCan(tenCot: "Mã lô / Phôi", loai: .chu, thuTu: 0)
                let cot2 = CotXuongCan(tenCot: "Thông số cán", loai: .chu, thuTu: 1)
                let cot3 = CotXuongCan(tenCot: "Ảnh chụp kiểm tra", loai: .anh, thuTu: 2)
                let cot4 = CotXuongCan(tenCot: "Ghi chú", loai: .chu, thuTu: 3)
                let dongMau = DongXuongCan(giaTri: [
                    cot1.id: GiaTriOXuongCan(vanBan: "LO-01", anh: nil),
                    cot2.id: GiaTriOXuongCan(vanBan: "Đạt chuẩn", anh: nil),
                    cot4.id: GiaTriOXuongCan(vanBan: "Ca sáng", anh: nil)
                ])
                let bangMau = BangXuongCan(
                    tenBang: "Bảng Cán",
                    moTa: "",
                    cot: [cot1, cot2, cot3, cot4],
                    dong: [dongMau]
                )
                xuongCan = [bangMau]
                tm.ghi(xuongCan, vao: tm.tepXuongCan)
            }

            let thucDon: DuLieuThucDon
            if let td = tm.docNen(DuLieuThucDon.self, tu: tm.tepThucDon, boGiaiMa: boGiaiMa),
               !(td.tenTepNguon == "thuc_don_kip_A_thang_11_2026.xlsx" && td.danhSachNgay.allSatisfy({ $0.td2MonChinh.isEmpty })) {
                thucDon = td
            } else {
                thucDon = DuLieuThucDon.duLieuMauThang11()
                tm.ghi(thucDon, vao: tm.tepThucDon)
            }

            let lenhSX: DuLieuLenhSanXuat
            if let lsx = tm.docNen(DuLieuLenhSanXuat.self, tu: tm.tepLenhSanXuat, boGiaiMa: boGiaiMa) {
                lenhSX = lsx
            } else {
                lenhSX = DuLieuLenhSanXuat.mauHoaPhatDungQuat()
                tm.ghi(lenhSX, vao: tm.tepLenhSanXuat)
            }

            let suKien = tm.docNen([SuKienNam].self, tu: tm.tepSuKienNam, boGiaiMa: boGiaiMa)

            let baoCao: DuLieuBaoCaoTBM
            if let bc = tm.docNen(DuLieuBaoCaoTBM.self, tu: tm.tepBaoCao, boGiaiMa: boGiaiMa) {
                baoCao = bc
            } else {
                let homNay = Date()
                let kipGoiY = TienIchLich.xacDinhKipTheoLich(
                    cho: homNay,
                    caiDatOverride: caiDatHienTai,
                    ghiChuLichOverride: lich ?? [:],
                    thucDonOverride: thucDon
                ).kip
                let vanBan = DuLieuBaoCaoTBM.taoVanBanMacDinh(kip: kipGoiY, ngay: homNay, diLam: "9", tongSo: "9")
                baoCao = DuLieuBaoCaoTBM(
                    kip: kipGoiY,
                    khoaNgayLuu: TienIchLich.dinhDangKhoaNgay.string(from: homNay),
                    soNhanVienDiLam: "9",
                    tongSoNhanVien: "9",
                    noiDungMau: vanBan
                )
                tm.ghi(baoCao, vao: tm.tepBaoCao)
            }

            DispatchQueue.main.async {
                guard let self else { return }
                if let lich, self.ghiChuLich.isEmpty {
                    self.ghiChuLich = lich
                }
                if let ghiChu, self.ghiChuNhanh.isEmpty {
                    self.ghiChuNhanh = self.sapXepGhiChuNhanh(ghiChu)
                }
                if let nhac, self.nhacNho.isEmpty {
                    self.nhacNho = nhac
                }
                if self.danhSachBangXuongCan.isEmpty {
                    self.danhSachBangXuongCan = xuongCan
                }
                self.duLieuThucDon = thucDon
                self.duLieuLenhSX = lenhSX
                if let suKien, self.danhSachSuKienNam.isEmpty {
                    self.danhSachSuKienNam = suKien
                }
                self.duLieuBaoCao = baoCao

                if self.ghiChuNhanh.isEmpty && self.ghiChuLich.isEmpty && self.nhacNho.isEmpty {
                    self.khoiPhucTuAsyncStorageNeuCan()
                }

                self.daNapXongLanDau = true
                let callbacks = self.danhSachChoNapXong
                self.danhSachChoNapXong.removeAll()
                NotificationCenter.default.post(name: .xuongCanCapNhat, object: nil)
                NotificationCenter.default.post(name: .duLieuDongBoXong, object: nil)
                for cb in callbacks {
                    cb()
                }
            }
        }
    }

    func napTatCa() {
        let tm = ThuMucDuLieu.dungChung
        if let d = tm.doc([String: GhiChuNgay].self, tu: tm.tepLich) {
            ghiChuLich = d
        }
        if let d = tm.doc([GhiChuNhanh].self, tu: tm.tepGhiChuNhanh) {
            ghiChuNhanh = sapXepGhiChuNhanh(d)
        }
        if let d = tm.doc([SuKienNhacNho].self, tu: tm.tepNhacNho) {
            nhacNho = d
        }
        if var d = tm.doc(CaiDatUngDung.self, tu: tm.tepCaiDat) {
            d.chuanHoaKeyDrive()
            caiDat = d
            tm.ghi(caiDat, vao: tm.tepCaiDat)
        } else {
            caiDat.chuanHoaKeyDrive()
            tm.ghi(caiDat, vao: tm.tepCaiDat)
        }

        if let d = tm.doc([BangXuongCan].self, tu: tm.tepXuongCan), !d.isEmpty {
            danhSachBangXuongCan = Self.sapXepDanhSachBangAZ(d)
            tm.ghi(danhSachBangXuongCan, vao: tm.tepXuongCan)
        } else {
            let cot1 = CotXuongCan(tenCot: "Mã lô / Phôi", loai: .chu, thuTu: 0)
            let cot2 = CotXuongCan(tenCot: "Thông số cán", loai: .chu, thuTu: 1)
            let cot3 = CotXuongCan(tenCot: "Ảnh chụp kiểm tra", loai: .anh, thuTu: 2)
            let cot4 = CotXuongCan(tenCot: "Ghi chú", loai: .chu, thuTu: 3)
            let dongMau = DongXuongCan(giaTri: [
                cot1.id: GiaTriOXuongCan(vanBan: "LO-01", anh: nil),
                cot2.id: GiaTriOXuongCan(vanBan: "Đạt chuẩn", anh: nil),
                cot4.id: GiaTriOXuongCan(vanBan: "Ca sáng", anh: nil)
            ])
            let bangMau = BangXuongCan(
                tenBang: "Bảng Cán",
                moTa: "",
                cot: [cot1, cot2, cot3, cot4],
                dong: [dongMau]
            )
            danhSachBangXuongCan = [bangMau]
            tm.ghi(danhSachBangXuongCan, vao: tm.tepXuongCan)
        }

        if let td = tm.doc(DuLieuThucDon.self, tu: tm.tepThucDon),
           !(td.tenTepNguon == "thuc_don_kip_A_thang_11_2026.xlsx" && td.danhSachNgay.allSatisfy({ $0.td2MonChinh.isEmpty })) {
            duLieuThucDon = td
        } else {
            duLieuThucDon = DuLieuThucDon.duLieuMauThang11()
            tm.ghi(duLieuThucDon, vao: tm.tepThucDon)
        }

        if let lsx = tm.doc(DuLieuLenhSanXuat.self, tu: tm.tepLenhSanXuat) {
            duLieuLenhSX = lsx
        } else {
            duLieuLenhSX = DuLieuLenhSanXuat.mauHoaPhatDungQuat()
            tm.ghi(duLieuLenhSX, vao: tm.tepLenhSanXuat)
        }

        if let dsSK = tm.doc([SuKienNam].self, tu: tm.tepSuKienNam) {
            danhSachSuKienNam = dsSK
        }

        if let bc = tm.doc(DuLieuBaoCaoTBM.self, tu: tm.tepBaoCao) {
            duLieuBaoCao = bc
        } else {
            let homNay = Date()
            let kipGoiY = TienIchLich.xacDinhKipTheoLich(cho: homNay, caiDatOverride: caiDat, ghiChuLichOverride: ghiChuLich, thucDonOverride: duLieuThucDon).kip
            let vanBan = DuLieuBaoCaoTBM.taoVanBanMacDinh(kip: kipGoiY, ngay: homNay, diLam: "9", tongSo: "9")
            duLieuBaoCao = DuLieuBaoCaoTBM(
                kip: kipGoiY,
                khoaNgayLuu: TienIchLich.dinhDangKhoaNgay.string(from: homNay),
                soNhanVienDiLam: "9",
                tongSoNhanVien: "9",
                noiDungMau: vanBan
            )
            tm.ghi(duLieuBaoCao, vao: tm.tepBaoCao)
        }
    }

    private func khoiPhucTuAsyncStorageNeuCan() {
        let fm = FileManager.default
        var cacThuMucUngVien: [URL] = []
        if let appSupport = fm.urls(for: .applicationSupportDirectory, in: .userDomainMask).first {
            cacThuMucUngVien.append(appSupport.appendingPathComponent("RCTAsyncLocalStorage_V1"))
            if let bundleId = Bundle.main.bundleIdentifier {
                cacThuMucUngVien.append(appSupport.appendingPathComponent(bundleId).appendingPathComponent("RCTAsyncLocalStorage_V1"))
            }
        }
        if let docs = fm.urls(for: .documentDirectory, in: .userDomainMask).first {
            cacThuMucUngVien.append(docs.appendingPathComponent("RCTAsyncLocalStorage_V1"))
        }

        for thuMuc in cacThuMucUngVien {
            let manifestURL = thuMuc.appendingPathComponent("manifest.json")
            guard let data = try? Data(contentsOf: manifestURL),
                  let manifest = try? JSONSerialization.jsonObject(with: data) as? [String: Any] else { continue }

            if ghiChuNhanh.isEmpty,
               let rawNotes = manifest["QUICK_NOTES"] as? String,
               let dNotes = rawNotes.data(using: .utf8),
               let list = ThuMucDuLieu.dungChung.giaiMaDuLieu([GhiChuNhanh].self, tu: dNotes),
               !list.isEmpty {
                luuGhiChuNhanh(list, dongBoSupabase: false)
            }

            if ghiChuLich.isEmpty,
               let rawCal = manifest["CALENDAR_NOTES"] as? String,
               let dCal = rawCal.data(using: .utf8),
               let dict = ThuMucDuLieu.dungChung.giaiMaDuLieu([String: GhiChuNgay].self, tu: dCal),
               !dict.isEmpty {
                luuGhiChuLich(dict, dongBoSupabase: false)
            }

            if nhacNho.isEmpty,
               let rawRem = manifest["USER_REMINDERS"] as? String,
               let dRem = rawRem.data(using: .utf8),
               let list = ThuMucDuLieu.dungChung.giaiMaDuLieu([SuKienNhacNho].self, tu: dRem),
               !list.isEmpty {
                luuNhacNho(list)
            }
        }
    }

    func luuGhiChuLich(_ moi: [String: GhiChuNgay], dongBoSupabase: Bool = true) {
        ghiChuLich = moi
        ThuMucDuLieu.dungChung.ghi(moi, vao: ThuMucDuLieu.dungChung.tepLich)
        TienIchLich.capNhatTatCaThongBaoLenhSX()
        if dongBoSupabase {
            DichVuSupabase.dungChung.dongBoDuLieuTuDong()
        }
    }

    func sapXepGhiChuNhanh(_ ds: [GhiChuNhanh]) -> [GhiChuNhanh] {
        ds.sorted { a, b in
            if a.isPinned && !b.isPinned { return true }
            if !a.isPinned && b.isPinned { return false }
            return false
        }
    }

    func luuGhiChuNhanh(_ moi: [GhiChuNhanh], dongBoSupabase: Bool = true) {
        let daSapXep = sapXepGhiChuNhanh(moi)
        ghiChuNhanh = daSapXep
        ThuMucDuLieu.dungChung.ghi(daSapXep, vao: ThuMucDuLieu.dungChung.tepGhiChuNhanh)
        if dongBoSupabase {
            DichVuSupabase.dungChung.dongBoDuLieuTuDong()
        }
    }

    func luuNhacNho(_ moi: [SuKienNhacNho]) {
        nhacNho = moi
        ThuMucDuLieu.dungChung.ghi(moi, vao: ThuMucDuLieu.dungChung.tepNhacNho)
    }

    func luuDuLieuThucDon(_ moi: DuLieuThucDon, dongBoSupabase: Bool = true) {
        var banLuu = moi
        banLuu.danhSachNgay.sort {
            if $0.khoaNgay != $1.khoaNgay {
                return $0.khoaNgay < $1.khoaNgay
            }
            return $0.ngayVaoCa < $1.ngayVaoCa
        }
        duLieuThucDon = banLuu
        ThuMucDuLieu.dungChung.ghi(banLuu, vao: ThuMucDuLieu.dungChung.tepThucDon)
        TienIchLich.capNhatTatCaThongBaoThucDon()
        NotificationCenter.default.post(name: .thucDonCapNhat, object: nil)
        if dongBoSupabase {
            DichVuSupabase.dungChung.dongBoDuLieuTuDong()
        }
    }

    func luuDuLieuLenhSX(_ moi: DuLieuLenhSanXuat, dongBoSupabase: Bool = true) {
        duLieuLenhSX = moi
        ThuMucDuLieu.dungChung.ghi(moi, vao: ThuMucDuLieu.dungChung.tepLenhSanXuat)
        TienIchLich.capNhatTatCaThongBaoLenhSX()
        NotificationCenter.default.post(name: .lenhSanXuatCapNhat, object: nil)
        if dongBoSupabase {
            DichVuSupabase.dungChung.dongBoDuLieuTuDong()
        }
    }

    func luuDuLieuBaoCao(_ moi: DuLieuBaoCaoTBM, dongBoSupabase: Bool = false) {
        duLieuBaoCao = moi
        ThuMucDuLieu.dungChung.ghi(moi, vao: ThuMucDuLieu.dungChung.tepBaoCao)
        if dongBoSupabase {
            DichVuSupabase.dungChung.dongBoDuLieuTuDong()
        }
    }

    func luuDanhSachSuKienNam(_ moi: [SuKienNam], dongBoSupabase: Bool = true) {
        danhSachSuKienNam = moi
        ThuMucDuLieu.dungChung.ghi(moi, vao: ThuMucDuLieu.dungChung.tepSuKienNam)
        TienIchLich.capNhatTatCaThongBaoSuKienNam()
        NotificationCenter.default.post(name: .suKienNamCapNhat, object: nil)
        if dongBoSupabase {
            DichVuSupabase.dungChung.dongBoDuLieuTuDong()
        }
    }

    func luuThuTuTab(_ thuTuMoi: [String]) {
        let chuan = CaiDatUngDung.chuanHoaDanhSachTab(thuTuMoi).map(\.rawValue)
        UserDefaults.standard.set(chuan, forKey: "SAVED_TAB_ORDER_V1")
        guard caiDat.thuTuTab != chuan else { return }
        caiDat.thuTuTab = chuan
        ThuMucDuLieu.dungChung.ghi(caiDat, vao: ThuMucDuLieu.dungChung.tepCaiDat)
    }

    func luuCaiDat(_ moi: CaiDatUngDung, thongBao: Bool = true) {
        var banChuan = moi
        banChuan.thuTuTab = CaiDatUngDung.chuanHoaDanhSachTab(banChuan.thuTuTab).map(\.rawValue)
        UserDefaults.standard.set(banChuan.thuTuTab, forKey: "SAVED_TAB_ORDER_V1")
        UserDefaults.standard.set(banChuan.giaoDienKinh, forKey: "SAVED_GLASS_UI_V1")
        banChuan.chuanHoaKeyDrive()
        caiDat = banChuan

        let ud = UserDefaults.standard
        ud.setValue(banChuan.driveClientId, forKey: "DRIVE_OAUTH_CLIENT_ID")
        ud.setValue(banChuan.driveClientSecret, forKey: "DRIVE_OAUTH_CLIENT_SECRET")
        ud.setValue(banChuan.driveRefreshToken, forKey: "DRIVE_OAUTH_REFRESH_TOKEN")
        ud.setValue(banChuan.driveFolderId, forKey: "DRIVE_OAUTH_FOLDER_ID")
        ud.setValue(banChuan.geminiApiKey, forKey: "GEMINI_API_KEY_SAVED")
        ud.setValue(banChuan.geminiModel, forKey: "GEMINI_MODEL_SAVED")

        ThuMucDuLieu.dungChung.ghi(banChuan, vao: ThuMucDuLieu.dungChung.tepCaiDat)
        TienIchLich.capNhatTatCaThongBaoLich()
        TienIchLich.capNhatTatCaThongBaoThucDon()
        TienIchLich.capNhatTatCaThongBaoLenhSX()
        TienIchLich.capNhatTatCaThongBaoSuKienNam()
        if thongBao {
            NotificationCenter.default.post(name: .caiDatThayDoi, object: nil)
        }
    }

    static func sapXepDanhSachBangAZ(_ ds: [BangXuongCan]) -> [BangXuongCan] {
        let locViet = Locale(identifier: "vi_VN")
        return ds.map { bangGoc in
            var bang = bangGoc
            guard let cotDau = bang.cot.sorted(by: { $0.thuTu < $1.thuTu }).first else {
                return bang
            }
            bang.dong.sort { d1, d2 in
                let s1 = (d1.giaTri[cotDau.id]?.vanBan ?? "").trimmingCharacters(in: .whitespacesAndNewlines)
                let s2 = (d2.giaTri[cotDau.id]?.vanBan ?? "").trimmingCharacters(in: .whitespacesAndNewlines)
                if s1.isEmpty && !s2.isEmpty { return false }
                if !s1.isEmpty && s2.isEmpty { return true }
                if s1.isEmpty && s2.isEmpty { return d1.capNhatLuc > d2.capNhatLuc }
                let kq = s1.compare(s2, options: [.caseInsensitive, .numeric, .diacriticInsensitive], range: nil, locale: locViet)
                if kq == .orderedSame {
                    return d1.capNhatLuc > d2.capNhatLuc
                }
                return kq == .orderedAscending
            }
            return bang
        }
    }

    func sapXepTatCaBangXuongCanAZ(dongBoSupabase: Bool = false) {
        let daSapXep = Self.sapXepDanhSachBangAZ(danhSachBangXuongCan)
        guard daSapXep != danhSachBangXuongCan else { return }
        danhSachBangXuongCan = daSapXep
        ThuMucDuLieu.dungChung.ghi(daSapXep, vao: ThuMucDuLieu.dungChung.tepXuongCan)
        NotificationCenter.default.post(name: .xuongCanCapNhat, object: nil)
        if dongBoSupabase {
            DichVuSupabase.dungChung.dongBoXuongCanTuDong()
        }
    }

    func luuBangXuongCan(_ moi: [BangXuongCan], dongBoSupabase: Bool = true) {
        danhSachBangXuongCan = moi
        ThuMucDuLieu.dungChung.ghi(moi, vao: ThuMucDuLieu.dungChung.tepXuongCan)
        NotificationCenter.default.post(name: .xuongCanCapNhat, object: nil)
        if dongBoSupabase {
            DichVuSupabase.dungChung.dongBoXuongCanTuDong()
        }
    }

    func capNhatMotBangXuongCan(_ bang: BangXuongCan, dongBoSupabase: Bool = true) {
        var ds = danhSachBangXuongCan
        if let idx = ds.firstIndex(where: { $0.id == bang.id }) {
            ds[idx] = bang
        } else {
            ds.append(bang)
        }
        luuBangXuongCan(ds, dongBoSupabase: dongBoSupabase)
    }
}

// MARK: - 6. Tiện ích Lịch Dương, Âm Lịch, Ca Làm Việc & Thông Báo

enum TienIchLich {
    static var lich: Calendar {
        var cal = Calendar(identifier: .gregorian)
        cal.locale = Locale(identifier: "vi_VN")
        cal.timeZone = .current
        cal.firstWeekday = 2
        return cal
    }

    static let dinhDangKhoaNgay: DateFormatter = {
        let df = DateFormatter()
        df.calendar = lich
        df.locale = Locale(identifier: "vi_VN")
        df.dateFormat = "yyyy-MM-dd"
        return df
    }()

    static let dinhDangNgayViet: DateFormatter = {
        let df = DateFormatter()
        df.calendar = lich
        df.locale = Locale(identifier: "vi_VN")
        df.dateFormat = "dd/MM/yyyy"
        return df
    }()

    static let dinhDangGioPhut: DateFormatter = {
        let df = DateFormatter()
        df.calendar = lich
        df.locale = Locale(identifier: "vi_VN")
        df.dateFormat = "HH:mm"
        return df
    }()

    static let dinhDangNgayGioXuongCan: DateFormatter = {
        let df = DateFormatter()
        df.calendar = lich
        df.locale = Locale(identifier: "vi_VN")
        df.dateFormat = "dd/MM/yyyy-HH:mm"
        return df
    }()

    private static let isoCoPhanThapPhan: ISO8601DateFormatter = {
        let f = ISO8601DateFormatter()
        f.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
        return f
    }()

    private static let isoChuan: ISO8601DateFormatter = {
        let f = ISO8601DateFormatter()
        f.formatOptions = [.withInternetDateTime]
        return f
    }()

    static func docNgayISO(_ chuoi: String) -> Date? {
        if let d = isoCoPhanThapPhan.date(from: chuoi) { return d }
        if let d = isoChuan.date(from: chuoi) { return d }
        if let d = dinhDangKhoaNgay.date(from: chuoi) { return d }
        return nil
    }

    static func docNgayThucDon(_ chuoi: String) -> Date? {
        let raw = chuoi.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !raw.isEmpty else { return nil }

        if let serialDouble = Double(raw), serialDouble >= 35000 && serialDouble <= 70000 {
            let soNgay = Int(serialDouble.rounded(.down))
            var comp = DateComponents()
            comp.year = 1899
            comp.month = 12
            comp.day = 30
            if let mocExcel = lich.date(from: comp),
               let ngay = lich.date(byAdding: .day, value: soNgay, to: mocExcel) {
                return ngay
            }
        }

        let cacDinhDang = ["dd/MM/yyyy", "d/M/yyyy", "dd-MM-yyyy", "d-M-yyyy", "yyyy-MM-dd", "dd/MM/yy", "d/M/yy"]
        let df = DateFormatter()
        df.calendar = lich
        df.locale = Locale(identifier: "vi_VN")

        for fmt in cacDinhDang {
            df.dateFormat = fmt
            if let d = df.date(from: raw) {
                return d
            }
        }

        if let regex = try? NSRegularExpression(pattern: "\\b(\\d{1,2})[/-](\\d{1,2})[/-](\\d{2,4})\\b"),
           let match = regex.firstMatch(in: raw, range: NSRange(raw.startIndex..., in: raw)),
           let r0 = Range(match.range, in: raw) {
            let trichXuat = String(raw[r0])
            for fmt in ["dd/MM/yyyy", "d/M/yyyy", "dd-MM-yyyy", "d-M-yyyy", "dd/MM/yy", "d/M/yy"] {
                df.dateFormat = fmt
                if let d = df.date(from: trichXuat) {
                    return d
                }
            }
        }
        return nil
    }

    static func chuanHoaNgayThucDon(_ chuoi: String) -> (hienThi: String, khoa: String)? {
        guard let d = docNgayThucDon(chuoi) else { return nil }
        return (dinhDangNgayViet.string(from: d), dinhDangKhoaNgay.string(from: d))
    }

    static func thuVietNam(_ ngay: Date) -> String {
        let wd = lich.component(.weekday, from: ngay)
        switch wd {
        case 1: return "Chủ Nhật"
        case 2: return "Thứ Hai"
        case 3: return "Thứ Ba"
        case 4: return "Thứ Tư"
        case 5: return "Thứ Năm"
        case 6: return "Thứ Sáu"
        case 7: return "Thứ Bảy"
        default: return ""
        }
    }

    static func taoGio(gio: Int, phut: Int) -> Date {
        lich.date(bySettingHour: gio, minute: phut, second: 0, of: Date()) ?? Date()
    }

    static func dauThang(_ ngay: Date) -> Date {
        lich.date(from: lich.dateComponents([.year, .month], from: ngay)) ?? ngay
    }

    static func cacNgayTrongLuoiThang(_ thang: Date) -> [Date] {
        let dThang = dauThang(thang)
        guard let phamVi = lich.range(of: .day, in: .month, for: dThang),
              let cuoiThang = lich.date(byAdding: .day, value: phamVi.count - 1, to: dThang) else {
            return []
        }
        let weekdayDau = lich.component(.weekday, from: dThang)
        let luiNgay = (weekdayDau + 5) % 7
        let batDauLuoi = lich.date(byAdding: .day, value: -luiNgay, to: dThang)!

        let weekdayCuoi = lich.component(.weekday, from: cuoiThang)
        let tienNgay = (8 - weekdayCuoi) % 7
        let ketThucLuoi = lich.date(byAdding: .day, value: tienNgay, to: cuoiThang)!

        var ketQua: [Date] = []
        var hienTai = batDauLuoi
        while hienTai <= ketThucLuoi {
            ketQua.append(hienTai)
            hienTai = lich.date(byAdding: .day, value: 1, to: hienTai)!
        }
        return ketQua
    }

    static func thongTinAmLich(_ ngay: Date) -> (chuoi: String, laMungMot: Bool) {
        var lichAm = Calendar(identifier: .chinese)
        lichAm.locale = Locale(identifier: "vi_VN")
        lichAm.timeZone = .current
        let tp = lichAm.dateComponents([.day, .month], from: ngay)
        guard let ngayAm = tp.day, let thangAm = tp.month else { return ("", false) }
        if ngayAm == 1 {
            return ("\(ngayAm)/\(thangAm)", true)
        }
        return ("\(ngayAm)", false)
    }

    static func tinhCaTuDong(cho ngay: Date, caiDatOverride: CaiDatUngDung? = nil) -> String? {
        let cd = caiDatOverride ?? KhoDuLieu.dungChung.caiDat
        guard cd.daChonNgayBatDau, !cd.chuKyLamViec.isEmpty else { return nil }
        let d1 = lich.startOfDay(for: cd.ngayBatDauChuKy)
        let d2 = lich.startOfDay(for: ngay)
        let soNgay = lich.dateComponents([.day], from: d1, to: d2).day ?? 0
        let doDai = cd.chuKyLamViec.count
        let du = ((soNgay % doDai) + doDai) % doDai
        return cd.chuKyLamViec[du]
    }

    /// Đếm số người nghỉ được ghi chú trong tab Lịch làm việc của ngày được chọn
    static func demSoNguoiNghiTrongLich(cho ngay: Date) -> Int {
        let khoa = dinhDangKhoaNgay.string(from: ngay)
        guard let gc = KhoDuLieu.dungChung.ghiChuLich[khoa], !gc.noteLines.isEmpty else {
            return 0
        }
        var soNguoi = 0
        for dong in gc.noteLines {
            let cacPhan = dong.components(separatedBy: CharacterSet(charactersIn: ",;"))
            for phan in cacPhan {
                let ten = phan.trimmingCharacters(in: .whitespacesAndNewlines)
                if !ten.isEmpty {
                    soNguoi += 1
                }
            }
        }
        return soNguoi
    }

    /// Xác định kíp 1A (Ca Ngày) hoặc 2A (Ca Đêm) tương ứng theo lịch làm việc của ngày được chọn
    static func xacDinhKipTheoLich(
        cho ngay: Date,
        caiDatOverride: CaiDatUngDung? = nil,
        ghiChuLichOverride: [String: GhiChuNgay]? = nil,
        thucDonOverride: DuLieuThucDon? = nil
    ) -> (kip: String, moTaLich: String) {
        let khoa = dinhDangKhoaNgay.string(from: ngay)
        let dsLich = ghiChuLichOverride ?? KhoDuLieu.dungChung.ghiChuLich
        let dsThucDon = (thucDonOverride ?? KhoDuLieu.dungChung.duLieuThucDon).danhSachNgay

        // 1. Ưu tiên ca được gán trực tiếp trên Lịch của ngày đó
        if let loaiGhiChu = dsLich[khoa]?.type, !loaiGhiChu.isEmpty {
            if loaiGhiChu == "ngay" {
                return ("1A", "📅 Theo lịch: Ca Ngày ☀️ → Kíp 1A")
            } else if loaiGhiChu == "dem" {
                return ("2A", "📅 Theo lịch: Ca Đêm 🌙 → Kíp 2A")
            }
        }

        // 2. Kiểm tra chu kỳ ca tự động trong Lịch
        let caTuDong = tinhCaTuDong(cho: ngay, caiDatOverride: caiDatOverride) ?? ""
        if caTuDong == "ngay" {
            return ("1A", "📅 Theo lịch: Ca Ngày ☀️ → Kíp 1A")
        } else if caTuDong == "dem" {
            return ("2A", "📅 Theo lịch: Ca Đêm 🌙 → Kíp 2A")
        }

        // 3. Kiểm tra lịch Thực đơn Kíp A nếu có
        if let mucTD = dsThucDon.first(where: { $0.khoaNgay == khoa }) {
            if mucTD.laCaDem {
                return ("2A", "📅 Theo lịch: Ca Đêm 🌙 → Kíp 2A")
            } else if mucTD.laCaNgay {
                return ("1A", "📅 Theo lịch: Ca Ngày ☀️ → Kíp 1A")
            }
        }

        // 4. Nếu ngày đó lịch báo Nghỉ thì mặc định giữ 1A (hoặc kíp hiện tại) và ghi chú rõ
        if dsLich[khoa]?.type == "nghi" || caTuDong == "nghi" {
            return ("1A", "📅 Theo lịch: Ngày nghỉ ☕ (Mặc định 1A)")
        }

        return ("1A", "📅 Theo lịch: Ca Ngày ☀️ → Kíp 1A")
    }

    static func xinQuyenThongBao() {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .badge, .sound]) { _, _ in }
    }

    static func datThongBaoLich(ngay: Date, dongGhiChu: [String], loaiCa: String) {
        let cd = KhoDuLieu.dungChung.caiDat
        let id = "LICH_\(dinhDangKhoaNgay.string(from: ngay))"
        UNUserNotificationCenter.current().removePendingNotificationRequests(withIdentifiers: [id])
        guard cd.batThongBao, !dongGhiChu.isEmpty else { return }

        let gioChon: Date
        let tieuDeCa: String
        switch loaiCa {
        case "ngay":
            gioChon = cd.gioCaNgay
            tieuDeCa = "Ca Ngày"
        case "dem":
            gioChon = cd.gioCaDem
            tieuDeCa = "Ca Đêm"
        case "nghi":
            gioChon = cd.gioNgayNghi
            tieuDeCa = "Ngày Nghỉ"
        default:
            gioChon = cd.gioBinhThuong
            tieuDeCa = "Ghi chú"
        }

        let tpGio = lich.dateComponents([.hour, .minute], from: gioChon)
        guard let thoiDiem = lich.date(bySettingHour: tpGio.hour ?? 7, minute: tpGio.minute ?? 0, second: 0, of: ngay),
              thoiDiem > Date() else { return }

        let noiDung = UNMutableNotificationContent()
        noiDung.title = "🔔 Lịch: \(tieuDeCa)"
        noiDung.body = dongGhiChu.joined(separator: "\n")
        noiDung.sound = .default

        let tpTrigger = lich.dateComponents([.year, .month, .day, .hour, .minute], from: thoiDiem)
        let trigger = UNCalendarNotificationTrigger(dateMatching: tpTrigger, repeats: false)
        UNUserNotificationCenter.current().add(UNNotificationRequest(identifier: id, content: noiDung, trigger: trigger))
    }

    static func capNhatTatCaThongBaoLich() {
        let trungTam = UNUserNotificationCenter.current()
        trungTam.getPendingNotificationRequests { ds in
            let cacIdLich = ds.map(\.identifier).filter { $0.hasPrefix("LICH_") }
            if !cacIdLich.isEmpty {
                trungTam.removePendingNotificationRequests(withIdentifiers: cacIdLich)
            }
            let cd = KhoDuLieu.dungChung.caiDat
            guard cd.batThongBao else { return }
            let tatCa = KhoDuLieu.dungChung.ghiChuLich
            for (khoa, gc) in tatCa where !gc.noteLines.isEmpty {
                guard let ngay = dinhDangKhoaNgay.date(from: khoa) else { continue }
                let loaiCa = gc.type.isEmpty ? (tinhCaTuDong(cho: ngay) ?? "") : gc.type
                datThongBaoLich(ngay: ngay, dongGhiChu: gc.noteLines, loaiCa: loaiCa)
            }
        }
    }

    /// Đặt lịch thông báo thực đơn theo 4 khung giờ: Sáng - Trưa - Chiều - Đêm
    static func capNhatTatCaThongBaoThucDon(hoanThanh: ((Int) -> Void)? = nil) {
        let trungTam = UNUserNotificationCenter.current()
        let cd = KhoDuLieu.dungChung.caiDat
        let danhSach = KhoDuLieu.dungChung.duLieuThucDon.danhSachNgay

        trungTam.getPendingNotificationRequests { dsHienTai in
            let cacIdThucDon = dsHienTai.map(\.identifier).filter { $0.hasPrefix("THUCDON_") }
            if !cacIdThucDon.isEmpty {
                trungTam.removePendingNotificationRequests(withIdentifiers: cacIdThucDon)
            }

            guard cd.batThongBaoThucDon, !danhSach.isEmpty else {
                DispatchQueue.main.async { hoanThanh?(0) }
                return
            }

            let tpSang = lich.dateComponents([.hour, .minute], from: cd.gioThongBaoThucDonSang)
            let tpTrua = lich.dateComponents([.hour, .minute], from: cd.gioThongBaoThucDonTrua)
            let tpChieu = lich.dateComponents([.hour, .minute], from: cd.gioThongBaoThucDonChieu)
            let tpDem = lich.dateComponents([.hour, .minute], from: cd.gioThongBaoThucDonDem)
            let bayGio = Date()

            var cacYeuCauSapToi: [(thoiDiem: Date, req: UNNotificationRequest)] = []

            func themYeuCau(id: String, ngayHen: Date, gio: Int, phut: Int, tieuDe: String, noiDungChu: String) {
                guard !noiDungChu.isEmpty,
                      let thoiDiem = lich.date(bySettingHour: gio, minute: phut, second: 0, of: ngayHen),
                      thoiDiem > bayGio else { return }

                let noiDung = UNMutableNotificationContent()
                noiDung.title = tieuDe
                noiDung.body = noiDungChu
                noiDung.sound = .default

                let tpTrigger = lich.dateComponents([.year, .month, .day, .hour, .minute], from: thoiDiem)
                let trigger = UNCalendarNotificationTrigger(dateMatching: tpTrigger, repeats: false)
                let req = UNNotificationRequest(identifier: id, content: noiDung, trigger: trigger)
                cacYeuCauSapToi.append((thoiDiem, req))
            }

            for muc in danhSach {
                guard let ngay = docNgayThucDon(muc.ngayVaoCa) ?? docNgayISO(muc.khoaNgay) else { continue }
                let khoa = muc.khoaNgay.isEmpty ? dinhDangKhoaNgay.string(from: ngay) : muc.khoaNgay

                // 1. Khung giờ Trưa (vào ngày Ca Ngày)
                let ndTrua = muc.tomTatBuaTrua
                if !ndTrua.isEmpty {
                    themYeuCau(
                        id: "THUCDON_\(khoa)_TRUA",
                        ngayHen: ngay,
                        gio: tpTrua.hour ?? 10,
                        phut: tpTrua.minute ?? 30,
                        tieuDe: "🍱 Thực đơn Bữa Trưa (\(muc.ngayVaoCa))",
                        noiDungChu: ndTrua
                    )
                }

                // 2. Khung giờ Chiều (vào ngày Ca Ngày)
                let ndChieu = muc.tomTatBuaChieu
                if !ndChieu.isEmpty {
                    themYeuCau(
                        id: "THUCDON_\(khoa)_CHIEU",
                        ngayHen: ngay,
                        gio: tpChieu.hour ?? 16,
                        phut: tpChieu.minute ?? 30,
                        tieuDe: "🍲 Thực đơn Bữa Chiều (\(muc.ngayVaoCa))",
                        noiDungChu: ndChieu
                    )
                }

                // 3. Khung giờ Đêm (vào ngày Ca Đêm)
                let ndDem = muc.tomTatBuaDem
                if !ndDem.isEmpty {
                    themYeuCau(
                        id: "THUCDON_\(khoa)_DEM",
                        ngayHen: ngay,
                        gio: tpDem.hour ?? 22,
                        phut: tpDem.minute ?? 30,
                        tieuDe: "🍜 Thực đơn Ăn Đêm (\(muc.ngayVaoCa))",
                        noiDungChu: ndDem
                    )
                }

                // 4. Khung giờ Sáng (vào sáng hôm sau của Ca Đêm)
                let ndSang = muc.tomTatBuaSang
                if !ndSang.isEmpty {
                    let ngaySang = lich.date(byAdding: .day, value: 1, to: ngay) ?? ngay
                    let khoaSang = dinhDangKhoaNgay.string(from: ngaySang)
                    let hienThiSang = dinhDangNgayViet.string(from: ngaySang)
                    themYeuCau(
                        id: "THUCDON_\(khoaSang)_SANG",
                        ngayHen: ngaySang,
                        gio: tpSang.hour ?? 6,
                        phut: tpSang.minute ?? 0,
                        tieuDe: "🥖 Thực đơn Bữa Sáng (\(hienThiSang))",
                        noiDungChu: ndSang
                    )
                }
            }

            cacYeuCauSapToi.sort { $0.thoiDiem < $1.thoiDiem }
            let gioiHan = Array(cacYeuCauSapToi.prefix(50))
            for item in gioiHan {
                trungTam.add(item.req)
            }
            DispatchQueue.main.async {
                hoanThanh?(gioiHan.count)
            }
        }
    }

    static func guiThongBaoThuThucDon(muc: MucThucDonNgay?) {
        xinQuyenThongBao()
        let noiDung = UNMutableNotificationContent()
        if let muc {
            let tenCa = muc.laCaDem ? "Ca Đêm 🌙" : "Ca Ngày ☀️"
            noiDung.title = "🍱 Thực đơn \(tenCa) (\(muc.ngayVaoCa))"
            noiDung.body = muc.tomTatThongBao
        } else {
            noiDung.title = "🍱 Thông báo Thực đơn"
            noiDung.body = "Thông báo thực đơn 4 khung giờ (Sáng - Trưa - Chiều - Đêm) đã hoạt động!"
        }
        noiDung.sound = .default

        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: 1.5, repeats: false)
        let req = UNNotificationRequest(identifier: "THUCDON_TEST_\(UUID().uuidString)", content: noiDung, trigger: trigger)
        UNUserNotificationCenter.current().add(req)
    }

    static func datThongBaoNhacNho(_ suKien: SuKienNhacNho) {
        guard suKien.dateTime > Date() else { return }
        let noiDung = UNMutableNotificationContent()
        noiDung.title = "🔔 \(suKien.title)"
        noiDung.body = suKien.content.isEmpty ? "Đến giờ hẹn rồi đại ca ơi!" : suKien.content
        noiDung.sound = .default

        let tp = lich.dateComponents([.year, .month, .day, .hour, .minute], from: suKien.dateTime)
        let trigger = UNCalendarNotificationTrigger(dateMatching: tp, repeats: false)
        let id = "REMINDER_\(suKien.id)"
        UNUserNotificationCenter.current().removePendingNotificationRequests(withIdentifiers: [id])
        UNUserNotificationCenter.current().add(UNNotificationRequest(identifier: id, content: noiDung, trigger: trigger))
    }

    // MARK: - Thông Báo Lệnh Sản Xuất Vào Khung Giờ Bắt Đầu Ca

    static func phanTichKhoangThoiGianLenhSX(_ chuoi: String, namThamChieu: Int? = nil) -> (batDau: Date, ketThuc: Date)? {
        let nam = namThamChieu ?? lich.component(.year, from: Date())
        guard let regex = try? NSRegularExpression(pattern: "(?:(\\d{1,2})h(\\d{2})\\s*)?(\\d{1,2})/(\\d{1,2})") else {
            return nil
        }
        let matches = regex.matches(in: chuoi, range: NSRange(chuoi.startIndex..., in: chuoi))
        guard matches.count >= 2 else { return nil }

        func taoMoc(_ m: NSTextCheckingResult, namMacDinh: Int) -> (date: Date, thang: Int)? {
            var gio = 8
            var phut = 0
            if m.range(at: 1).location != NSNotFound, let r1 = Range(m.range(at: 1), in: chuoi), let g = Int(chuoi[r1]) {
                gio = g
            }
            if m.range(at: 2).location != NSNotFound, let r2 = Range(m.range(at: 2), in: chuoi), let p = Int(chuoi[r2]) {
                phut = p
            }
            guard m.range(at: 3).location != NSNotFound, let r3 = Range(m.range(at: 3), in: chuoi), let ngay = Int(chuoi[r3]),
                  m.range(at: 4).location != NSNotFound, let r4 = Range(m.range(at: 4), in: chuoi), let thang = Int(chuoi[r4]) else {
                return nil
            }
            var comp = DateComponents()
            comp.year = namMacDinh
            comp.month = thang
            comp.day = ngay
            comp.hour = gio
            comp.minute = phut
            comp.second = 0
            guard let d = lich.date(from: comp) else { return nil }
            return (d, thang)
        }

        guard let moc1 = taoMoc(matches[0], namMacDinh: nam),
              var moc2 = taoMoc(matches[1], namMacDinh: nam) else {
            return nil
        }
        if moc2.date < moc1.date && moc2.thang < moc1.thang {
            if let dQuaNam = taoMoc(matches[1], namMacDinh: nam + 1) {
                moc2 = dQuaNam
            }
        }
        return (moc1.date, moc2.date)
    }

    static func danhSachMucLenhSXChoThoiDiem(_ thoiDiemKiemTra: Date) -> [MucDongLenhSX] {
        let tatCa = KhoDuLieu.dungChung.duLieuLenhSX.danhSachMuc
        guard !tatCa.isEmpty else { return [] }
        let nam = lich.component(.year, from: thoiDiemKiemTra)

        let khop = tatCa.filter { muc in
            guard let khoang = phanTichKhoangThoiGianLenhSX(muc.thoiGianDuKien, namThamChieu: nam) else {
                return false
            }
            return thoiDiemKiemTra >= khoang.batDau && thoiDiemKiemTra < khoang.ketThuc
        }
        return khop
    }

    static func capNhatTatCaThongBaoLenhSX(hoanThanh: ((Int) -> Void)? = nil) {
        let trungTam = UNUserNotificationCenter.current()
        let cd = KhoDuLieu.dungChung.caiDat
        let danhSachMuc = KhoDuLieu.dungChung.duLieuLenhSX.danhSachMuc

        trungTam.getPendingNotificationRequests { dsHienTai in
            let cacIdCu = dsHienTai.map(\.identifier).filter { $0.hasPrefix("LENHSX_") }
            if !cacIdCu.isEmpty {
                trungTam.removePendingNotificationRequests(withIdentifiers: cacIdCu)
            }

            guard cd.batThongBaoLenhSX, !danhSachMuc.isEmpty else {
                DispatchQueue.main.async { hoanThanh?(0) }
                return
            }

            let tpCaNgay = lich.dateComponents([.hour, .minute], from: cd.gioThongBaoLenhSXCaNgay)
            let tpCaDem = lich.dateComponents([.hour, .minute], from: cd.gioThongBaoLenhSXCaDem)
            let bayGio = Date()
            let dauHomNay = lich.startOfDay(for: bayGio)
            let tatCaLich = KhoDuLieu.dungChung.ghiChuLich

            var cacYeuCauSapToi: [(thoiDiem: Date, req: UNNotificationRequest)] = []

            func lenLichCa(ngay: Date, laCaDem: Bool) {
                let gioHen = laCaDem ? (tpCaDem.hour ?? 19) : (tpCaNgay.hour ?? 7)
                let phutHen = laCaDem ? (tpCaDem.minute ?? 30) : (tpCaNgay.minute ?? 30)
                guard let thoiDiemBao = lich.date(bySettingHour: gioHen, minute: phutHen, second: 0, of: ngay),
                      thoiDiemBao > bayGio else { return }

                // Mốc kiểm tra trong ca sản xuất (Ca Ngày: 12h00 trưa cùng ngày; Ca Đêm: 22h00 đêm cùng ngày)
                let gioKiemTra = laCaDem ? 22 : 12
                let mocKiemTra = lich.date(bySettingHour: gioKiemTra, minute: 0, second: 0, of: ngay) ?? thoiDiemBao
                var cacMucCa = danhSachMucLenhSXChoThoiDiem(mocKiemTra)
                if cacMucCa.isEmpty {
                    // Nếu bảng không có ngày khớp (hoặc chưa ghi ngày), dùng các mục hiện có
                    let coKhoangHopLe = danhSachMuc.contains { phanTichKhoangThoiGianLenhSX($0.thoiGianDuKien) != nil }
                    if !coKhoangHopLe {
                        cacMucCa = danhSachMuc
                    }
                }
                guard !cacMucCa.isEmpty else { return }

                let khoa = dinhDangKhoaNgay.string(from: ngay)
                let ngayViet = dinhDangNgayViet.string(from: ngay)
                let nhanCa = laCaDem ? "Ca Đêm 🌙" : "Ca Ngày ☀️"
                let id = "LENHSX_\(khoa)_\(laCaDem ? "DEM" : "NGAY")"

                let noiDung = UNMutableNotificationContent()
                noiDung.title = "🏭 Lệnh sản xuất \(nhanCa) (\(ngayViet))"
                noiDung.body = cacMucCa.map(\.tomTatThongBaoDong).joined(separator: "\n")
                noiDung.sound = .default

                let tpTrigger = lich.dateComponents([.year, .month, .day, .hour, .minute], from: thoiDiemBao)
                let trigger = UNCalendarNotificationTrigger(dateMatching: tpTrigger, repeats: false)
                let req = UNNotificationRequest(identifier: id, content: noiDung, trigger: trigger)
                cacYeuCauSapToi.append((thoiDiemBao, req))
            }

            for buocNgay in 0..<30 {
                guard let ngay = lich.date(byAdding: .day, value: buocNgay, to: dauHomNay) else { continue }
                let khoa = dinhDangKhoaNgay.string(from: ngay)
                let gc = tatCaLich[khoa]
                let loaiCa = (gc?.type.isEmpty == false) ? gc!.type : (tinhCaTuDong(cho: ngay) ?? "")

                if loaiCa == "ngay" {
                    lenLichCa(ngay: ngay, laCaDem: false)
                } else if loaiCa == "dem" {
                    lenLichCa(ngay: ngay, laCaDem: true)
                } else if loaiCa.isEmpty {
                    lenLichCa(ngay: ngay, laCaDem: false)
                    lenLichCa(ngay: ngay, laCaDem: true)
                }
            }

            cacYeuCauSapToi.sort { $0.thoiDiem < $1.thoiDiem }
            let gioiHan = Array(cacYeuCauSapToi.prefix(40))
            for item in gioiHan {
                trungTam.add(item.req)
            }
            DispatchQueue.main.async {
                hoanThanh?(gioiHan.count)
            }
        }
    }

    static func guiThongBaoThuLenhSX() {
        xinQuyenThongBao()
        let tatCa = KhoDuLieu.dungChung.duLieuLenhSX.danhSachMuc
        let bayGio = Date()
        var cacMucHienTai = danhSachMucLenhSXChoThoiDiem(bayGio)
        if cacMucHienTai.isEmpty {
            if let thoiGianDau = tatCa.first?.thoiGianDuKien, !thoiGianDau.isEmpty {
                cacMucHienTai = tatCa.filter { $0.thoiGianDuKien == thoiGianDau }
            } else {
                cacMucHienTai = Array(tatCa.prefix(4))
            }
        }

        let noiDung = UNMutableNotificationContent()
        if !cacMucHienTai.isEmpty {
            let tg = cacMucHienTai.first?.thoiGianDuKien ?? ""
            noiDung.title = tg.isEmpty ? "🏭 Lệnh Sản Xuất Bắt Đầu Ca" : "🏭 Lệnh SX (\(tg))"
            noiDung.body = cacMucHienTai.map(\.tomTatThongBaoDong).joined(separator: "\n")
        } else {
            noiDung.title = "🏭 Thông báo Lệnh Sản Xuất"
            noiDung.body = "Thông báo Lệnh sản xuất vào khung giờ bắt đầu ca đã hoạt động!"
        }
        noiDung.sound = .default

        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: 1.5, repeats: false)
        let req = UNNotificationRequest(identifier: "LENHSX_TEST_\(UUID().uuidString)", content: noiDung, trigger: trigger)
        UNUserNotificationCenter.current().add(req)
    }

    // MARK: - Thông Báo Ngày Giỗ & Sự Kiện Trong Năm (Đầu Tháng & Trước 2 Ngày)

    static func capNhatTatCaThongBaoSuKienNam(hoanThanh: ((Int) -> Void)? = nil) {
        let trungTam = UNUserNotificationCenter.current()
        let cd = KhoDuLieu.dungChung.caiDat
        let danhSach = KhoDuLieu.dungChung.danhSachSuKienNam.filter { $0.batNhacNho }

        trungTam.getPendingNotificationRequests { dsHienTai in
            let cacIdCu = dsHienTai.map(\.identifier).filter { $0.hasPrefix("SUKIENNAM_") }
            if !cacIdCu.isEmpty {
                trungTam.removePendingNotificationRequests(withIdentifiers: cacIdCu)
            }

            guard cd.batThongBaoSuKienNam, !danhSach.isEmpty else {
                DispatchQueue.main.async { hoanThanh?(0) }
                return
            }

            let tpGio = lich.dateComponents([.hour, .minute], from: cd.gioThongBaoSuKienNam)
            let gioBao = tpGio.hour ?? 7
            let phutBao = tpGio.minute ?? 30
            let bayGio = Date()
            let dauHomNay = lich.startOfDay(for: bayGio)
            let ketThucQuet = lich.date(byAdding: .day, value: 400, to: dauHomNay) ?? bayGio

            var cacYeuCauSapToi: [(thoiDiem: Date, req: UNNotificationRequest)] = []

            // Gom sự kiện theo tháng dương lịch (year * 100 + month) để báo đầu tháng
            var suKienTheoThang: [Int: [(ngayDuong: Date, ngayAm: NgayAmLich, suKien: SuKienNam)]] = [:]

            for sk in danhSach {
                let cacLan = sk.cacNgayDuongTrongKhoang(tu: dauHomNay, den: ketThucQuet)
                for lan in cacLan {
                    let tp = lich.dateComponents([.year, .month], from: lan.ngayDuong)
                    if let y = tp.year, let m = tp.month {
                        let khoaThang = y * 100 + m
                        suKienTheoThang[khoaThang, default: []].append((lan.ngayDuong, lan.ngayAm, sk))
                    }

                    // 1. Thông báo trước sự kiện 2 ngày
                    if let ngayTruoc2 = lich.date(byAdding: .day, value: -2, to: lan.ngayDuong),
                       let thoiDiemBao = lich.date(bySettingHour: gioBao, minute: phutBao, second: 0, of: ngayTruoc2),
                       thoiDiemBao > bayGio {
                        let khoaNgay = dinhDangKhoaNgay.string(from: lan.ngayDuong)
                        let duongStr = dinhDangNgayViet.string(from: lan.ngayDuong)
                        let thuStr = thuVietNam(lan.ngayDuong)
                        let noiDung = UNMutableNotificationContent()
                        noiDung.title = "\(sk.loaiSuKien.bieuTuongEmoji) Còn 2 ngày nữa: \(sk.tenSuKien)"
                        let gc = sk.ghiChu.trimmingCharacters(in: .whitespacesAndNewlines)
                        let dongGhiChu = gc.isEmpty ? "" : "\n📝 \(gc)"
                        noiDung.body = "Diễn ra ngày \(thuStr), \(duongStr) (\(lan.ngayAm.chuoiDayDu))\(dongGhiChu)"
                        noiDung.sound = .default

                        let tpTrigger = lich.dateComponents([.year, .month, .day, .hour, .minute], from: thoiDiemBao)
                        let trigger = UNCalendarNotificationTrigger(dateMatching: tpTrigger, repeats: false)
                        let id = "SUKIENNAM_TRUOC2_\(sk.id)_\(khoaNgay)"
                        cacYeuCauSapToi.append((thoiDiemBao, UNNotificationRequest(identifier: id, content: noiDung, trigger: trigger)))
                    }
                }
            }

            // 2. Thông báo đầu tháng (sáng ngày 01 Dương lịch hàng tháng)
            for (khoaThang, danhSachThang) in suKienTheoThang {
                let nam = khoaThang / 100
                let thang = khoaThang % 100
                var compDauThang = DateComponents()
                compDauThang.year = nam
                compDauThang.month = thang
                compDauThang.day = 1
                compDauThang.hour = gioBao
                compDauThang.minute = phutBao
                compDauThang.second = 0
                guard let thoiDiemDauThang = lich.date(from: compDauThang),
                      thoiDiemDauThang > bayGio else { continue }

                let daSapXep = danhSachThang.sorted { $0.ngayDuong < $1.ngayDuong }
                let cacDong = daSapXep.map { item -> String in
                    let ngayD = String(format: "%02d/%02d", lich.component(.day, from: item.ngayDuong), thang)
                    return "• \(ngayD) (\(item.ngayAm.chuoiNgan) ÂL): \(item.suKien.loaiSuKien.bieuTuongEmoji) \(item.suKien.tenSuKien)"
                }

                let noiDung = UNMutableNotificationContent()
                noiDung.title = "📅 Sự kiện tháng \(thang)/\(nam) (\(daSapXep.count) mục)"
                noiDung.body = cacDong.joined(separator: "\n")
                noiDung.sound = .default

                let tpTrigger = lich.dateComponents([.year, .month, .day, .hour, .minute], from: thoiDiemDauThang)
                let trigger = UNCalendarNotificationTrigger(dateMatching: tpTrigger, repeats: false)
                let id = "SUKIENNAM_DAUTHANG_\(nam)_\(thang)"
                cacYeuCauSapToi.append((thoiDiemDauThang, UNNotificationRequest(identifier: id, content: noiDung, trigger: trigger)))
            }

            cacYeuCauSapToi.sort { $0.thoiDiem < $1.thoiDiem }
            let gioiHan = Array(cacYeuCauSapToi.prefix(24))
            for item in gioiHan {
                trungTam.add(item.req)
            }
            DispatchQueue.main.async {
                hoanThanh?(gioiHan.count)
            }
        }
    }

    static func guiThongBaoThuSuKienNam() {
        xinQuyenThongBao()
        let homNay = Date()
        let ds = KhoDuLieu.dungChung.danhSachSuKienNam
        let sapToi = ds.compactMap { sk -> (SuKienNam, (ngayDuong: Date, ngayAm: NgayAmLich, soNgayConLai: Int, daDieuChinhNgay: Bool))? in
            guard let kq = sk.ngayDuongDienRa(tu: homNay), kq.soNgayConLai >= 0 else { return nil }
            return (sk, kq)
        }.sorted { $0.1.soNgayConLai < $1.1.soNgayConLai }.first

        let noiDung = UNMutableNotificationContent()
        if let (sk, kq) = sapToi {
            let duongStr = dinhDangNgayViet.string(from: kq.ngayDuong)
            noiDung.title = "\(sk.loaiSuKien.bieuTuongEmoji) Sắp tới: \(sk.tenSuKien) (còn \(kq.soNgayConLai) ngày)"
            noiDung.body = "Ngày \(thuVietNam(kq.ngayDuong)), \(duongStr) (\(kq.ngayAm.chuoiDayDu))"
        } else {
            noiDung.title = "🕯️ Thông báo Ngày giỗ & Sự kiện"
            noiDung.body = "Chế độ nhắc đầu tháng & trước sự kiện 2 ngày đã hoạt động!"
        }
        noiDung.sound = .default

        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: 1.5, repeats: false)
        let req = UNNotificationRequest(identifier: "SUKIENNAM_TEST_\(UUID().uuidString)", content: noiDung, trigger: trigger)
        UNUserNotificationCenter.current().add(req)
    }
}
