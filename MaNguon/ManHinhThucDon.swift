import UIKit
import UniformTypeIdentifiers
import Compression
import PDFKit

// MARK: - 1. Bộ Giải Nén ZIP & Đọc File Excel (.xlsx) / CSV / TSV / TXT Thuần Swift

enum LoiDocThucDon: LocalizedError {
    case khongDocDuocDuLieu
    case dinhDangKhongHopLe(String)
    case khongTimThayDongThucDon

    var errorDescription: String? {
        switch self {
        case .khongDocDuocDuLieu:
            return "Không thể đọc dữ liệu từ file đã chọn. Hãy kiểm tra quyền truy cập file."
        case .dinhDangKhongHopLe(let chiTiet):
            return "Định dạng file không hợp lệ: \(chiTiet)"
        case .khongTimThayDongThucDon:
            return "Không tìm thấy dữ liệu thực đơn hợp lệ trong file (cần có cột Ngày vào ca, Ca, các món ăn...)."
        }
    }
}

final class BoDocTapTinThucDon {

    static func docTuURL(_ url: URL, locTheoChuKyCaiDat: Bool = false) throws -> DuLieuThucDon {
        let coQuyen = url.startAccessingSecurityScopedResource()
        defer {
            if coQuyen { url.stopAccessingSecurityScopedResource() }
        }

        guard let data = try? Data(contentsOf: url), !data.isEmpty else {
            throw LoiDocThucDon.khongDocDuocDuLieu
        }

        let tenTep = url.lastPathComponent
        let duoi = url.pathExtension.lowercased()

        // Kiểm tra chữ ký ZIP (PK\x03\x04) cho file .xlsx
        let laZip = data.count >= 4 &&
            data[data.startIndex] == 0x50 &&
            data[data.startIndex + 1] == 0x4B &&
            data[data.startIndex + 2] == 0x03 &&
            data[data.startIndex + 3] == 0x04

        if laZip || duoi == "xlsx" {
            return try docTuDataXLSX(data, tenTep: tenTep, locTheoChuKyCaiDat: locTheoChuKyCaiDat)
        } else if duoi == "pdf", let pdf = PDFDocument(data: data) {
            if let duLieuBangPDF = BoDocPDFThucDonHoaPhat.doc(
                tu: pdf,
                tenTep: tenTep,
                locTheoChuKyCaiDat: locTheoChuKyCaiDat
            ) {
                return duLieuBangPDF
            }
            var vanBan = ""
            for i in 0..<pdf.pageCount {
                if let trang = pdf.page(at: i)?.string {
                    vanBan += trang + "\n"
                }
            }
            return try docTuChuoiCSV(vanBan, tenTep: tenTep, locTheoChuKyCaiDat: locTheoChuKyCaiDat)
        } else {
            if let td = ThuMucDuLieu.dungChung.giaiMaDuLieu(DuLieuThucDon.self, tu: data),
               !td.danhSachNgay.isEmpty {
                return td
            }
            let chuoi = String(data: data, encoding: .utf8)
                ?? String(data: data, encoding: .utf16)
                ?? String(data: data, encoding: .windowsCP1252)
                ?? String(decoding: data, as: UTF8.self)
            return try docTuChuoiCSV(chuoi, tenTep: tenTep, locTheoChuKyCaiDat: locTheoChuKyCaiDat)
        }
    }

    // MARK: - Đọc Bảng Thực Đơn PDF Hòa Phát Dung Quất (PDFKit + CGPDFScanner)

    private enum BoDocPDFThucDonHoaPhat {

        private struct ThucDonNgayTho {
            let ngay: Int
            let thang: Int
            let nam: Int
            let ngayThang: String     // dd/MM
            let ngayVaoCa: String     // dd/MM/yyyy
            let khoaNgay: String      // yyyy-MM-dd
            let buaSang: String
            let truaCaiThien: String
            let td1MonChinh: String
            let td1MonPhu: String
            let td2MonChinh: String
            let td2MonPhu: String
            let chieuToi: String
            let anDem: String
        }

        private final class TrangThaiQuetKhungPDF {
            let pageWidth: CGFloat
            let pageHeight: CGFloat
            var ctm: CGAffineTransform = .identity
            var stack: [CGAffineTransform] = []
            var curPt: CGPoint = .zero
            var startPt: CGPoint = .zero
            var pendingSegments: [(CGPoint, CGPoint)] = []
            var vLines: [CGFloat] = []
            var hLines: [CGFloat] = []

            init(pageWidth: CGFloat, pageHeight: CGFloat) {
                self.pageWidth = pageWidth
                self.pageHeight = pageHeight
            }

            func themDoanCho(tu p1: CGPoint, den p2: CGPoint) {
                pendingSegments.append((p1, p2))
            }

            func xacNhanVe(dongKhep: Bool = false) {
                if dongKhep {
                    pendingSegments.append((curPt, startPt))
                    curPt = startPt
                }
                for (p1, p2) in pendingSegments {
                    let dx = abs(p1.x - p2.x)
                    let dy = abs(p1.y - p2.y)
                    let mx = (p1.x + p2.x) * 0.5
                    let my = (p1.y + p2.y) * 0.5
                    if dx < 1.0 && dy > 100.0 && mx > 10.0 && mx < pageWidth - 10.0 {
                        vLines.append(mx)
                    } else if dy < 1.0 && dx > 200.0 && my > 40.0 && my < pageHeight - 40.0 {
                        hLines.append(my)
                    }
                }
                pendingSegments.removeAll(keepingCapacity: true)
            }

            func huyDuongDanCho() {
                pendingSegments.removeAll(keepingCapacity: true)
            }
        }

        static func doc(
            tu pdf: PDFDocument,
            tenTep: String,
            locTheoChuKyCaiDat: Bool
        ) -> DuLieuThucDon? {
            guard pdf.pageCount > 0 else { return nil }

            let namMacDinh = Calendar.current.component(.year, from: Date())
            var namPhatHien = namMacDinh
            var thangPhatHien: Int?

            for i in 0..<pdf.pageCount {
                if let vanBan = pdf.page(at: i)?.string,
                   let ketQua = timThangNamTieuDe(trong: vanBan) {
                    thangPhatHien = ketQua.thang
                    namPhatHien = ketQua.nam
                    break
                }
            }

            var cacNgayTho: [ThucDonNgayTho] = []

            for pageIdx in 0..<pdf.pageCount {
                guard let page = pdf.page(at: pageIdx) else { continue }
                let cacNgayTrang = docMotTrang(page: page, namMacDinh: namPhatHien)
                cacNgayTho.append(contentsOf: cacNgayTrang)
            }

            guard !cacNgayTho.isEmpty else { return nil }

            // Khử trùng và sắp xếp tăng dần theo ngày
            var theoKhoa: [String: ThucDonNgayTho] = [:]
            for item in cacNgayTho {
                theoKhoa[item.khoaNgay] = item
            }
            let danhSachSapXep = theoKhoa.values.sorted { $0.khoaNgay < $1.khoaNgay }

            var danhSachNgay: [MucThucDonNgay] = []
            for (idx, item) in danhSachSapXep.enumerated() {
                // Sáng hôm sau = Bữa sáng của ngày kế tiếp trong thực đơn
                var sangHomSau = ""
                if idx + 1 < danhSachSapXep.count {
                    let ngayKe = danhSachSapXep[idx + 1]
                    if !ngayKe.buaSang.isEmpty {
                        sangHomSau = "\(ngayKe.ngayThang): \(ngayKe.buaSang)"
                    }
                }

                var caMacDinh = "Ngày"
                if let d = TienIchLich.docNgayThucDon(item.ngayVaoCa),
                   let caTuDong = TienIchLich.tinhCaTuDong(cho: d) {
                    if caTuDong == "dem" {
                        caMacDinh = "Đêm"
                    } else if caTuDong == "nghi" {
                        caMacDinh = "Nghỉ"
                    } else {
                        caMacDinh = "Ngày"
                    }
                }

                let muc = MucThucDonNgay(
                    ngayVaoCa: item.ngayVaoCa,
                    khoaNgay: item.khoaNgay,
                    ca: caMacDinh,
                    truaCaiThien: item.truaCaiThien,
                    td1MonChinh: item.td1MonChinh,
                    td1MonPhu: item.td1MonPhu,
                    td2MonChinh: item.td2MonChinh,
                    td2MonPhu: item.td2MonPhu,
                    chieuToi: item.chieuToi,
                    anDem: item.anDem,
                    sangHomSau: sangHomSau,
                    ghiChu: ""
                )
                danhSachNgay.append(muc)
            }

            if locTheoChuKyCaiDat {
                danhSachNgay = BoDocTapTinThucDon.apDungLocTheoChuKyCa(danhSachNgay)
            }

            let tenThang = thangPhatHien.map { String(format: "Tháng %02d/%04d", $0, namPhatHien) } ?? "Thực đơn PDF"
            let quyTac: [QuyTacThucDon] = [
                QuyTacThucDon(
                    noiDung: "Nguồn dữ liệu",
                    quyTac: "Quét tự động bảng Thực đơn PDF Hòa Phát (\(tenThang), \(pdf.pageCount) trang, \(danhSachSapXep.count) ngày)."
                ),
                QuyTacThucDon(
                    noiDung: "Ca ngày",
                    quyTac: "Lấy Bữa trưa (Món cải thiện/chay, Thực đơn 1, Thực đơn 2) và Bữa chiều (gộp món chính, món phụ, cơm, rau, canh)."
                ),
                QuyTacThucDon(
                    noiDung: "Ca đêm",
                    quyTac: "Lấy Bữa đêm của ngày vào ca và Bữa sáng của ngày kế tiếp."
                )
            ]

            return DuLieuThucDon(
                tenTepNguon: tenTep,
                tenSheetChinh: tenThang,
                capNhatLuc: Date(),
                danhSachNgay: danhSachNgay,
                quyTacLoc: quyTac
            )
        }

        private static func timThangNamTieuDe(trong vanBan: String) -> (thang: Int, nam: Int)? {
            let khongDau = BoDocTapTinThucDon.boDau(vanBan).uppercased()
            guard let regex = try? NSRegularExpression(pattern: #"THANG\s+(\d{1,2})\s*/\s*(\d{4})"#) else {
                return nil
            }
            let ns = khongDau as NSString
            guard let match = regex.firstMatch(in: khongDau, range: NSRange(location: 0, length: ns.length)),
                  match.numberOfRanges >= 3,
                  let thang = Int(ns.substring(with: match.range(at: 1))),
                  let nam = Int(ns.substring(with: match.range(at: 2))),
                  (1...12).contains(thang), (2000...2100).contains(nam) else {
                return nil
            }
            return (thang, nam)
        }

        private static func docMotTrang(page: PDFPage, namMacDinh: Int) -> [ThucDonNgayTho] {
            guard let cgPage = page.pageRef else { return [] }
            let (vLines, hLinesDesc) = trichXuatLuoiBang(tu: cgPage)

            // Bảng chuẩn Hòa Phát có 21 đường ngang (20 hàng: 2 hàng tiêu đề + 18 hàng món)
            // và 4 + 4*N đường dọc (3 cột nhãn trái + N ngày * 4 cột con)
            guard hLinesDesc.count >= 21, vLines.count >= 8 else { return [] }

            func docO(x0: CGFloat, x1: CGFloat, yTop: CGFloat, yBottom: CGFloat) -> String {
                let loX = min(x0, x1)
                let hiX = max(x0, x1)
                let loY = min(yTop, yBottom)
                let hiY = max(yTop, yBottom)
                let w = hiX - loX
                let h = hiY - loY
                guard w > 2, h > 2 else { return "" }

                let insetX = min(1.2, w * 0.08)
                let insetY = min(1.0, h * 0.12)
                let rect = CGRect(
                    x: loX + insetX,
                    y: loY + insetY,
                    width: max(1, w - insetX * 2),
                    height: max(1, h - insetY * 2)
                )

                guard let selection = page.selection(for: rect) else { return "" }

                let dongSelections = selection.selectionsByLine()
                let rawText: String
                if !dongSelections.isEmpty {
                    let hopLe = dongSelections.filter { lineSel in
                        let b = lineSel.bounds(for: page)
                        guard !b.isNull, !b.isEmpty else { return true }
                        return b.midX >= loX - 2.0 && b.midX <= hiX + 2.0 &&
                               b.midY >= loY - 2.0 && b.midY <= hiY + 2.0
                    }
                    let nguon = hopLe.isEmpty ? dongSelections : hopLe
                    let daSap = nguon.sorted { a, b in
                        let ba = a.bounds(for: page)
                        let bb = b.bounds(for: page)
                        if abs(ba.midY - bb.midY) > 2.0 {
                            return ba.midY > bb.midY
                        }
                        return ba.minX < bb.minX
                    }
                    rawText = daSap
                        .compactMap { $0.string?.trimmingCharacters(in: .whitespacesAndNewlines) }
                        .filter { !$0.isEmpty }
                        .joined(separator: " ")
                } else {
                    rawText = selection.string ?? ""
                }

                return rawText
                    .precomposedStringWithCanonicalMapping
                    .replacingOccurrences(of: "\r\n", with: " ")
                    .replacingOccurrences(of: "\n", with: " ")
                    .replacingOccurrences(of: "\r", with: " ")
                    .replacingOccurrences(of: #"\s+"#, with: " ", options: .regularExpression)
                    .trimmingCharacters(in: .whitespacesAndNewlines)
            }

            // Tự định vị đúng hàng bắt đầu của bảng (trường hợp có thêm đường kẻ tiêu đề)
            var startH = 0
            if hLinesDesc.count > 21 {
                let testX0 = vLines[min(3, vLines.count - 1)]
                let testX1 = vLines[min(7, vLines.count - 1)]
                for idx in 0...(hLinesDesc.count - 21) {
                    let mau = docO(x0: testX0, x1: testX1, yTop: hLinesDesc[idx], yBottom: hLinesDesc[idx + 1])
                    if tachNgayThang(tu: mau) != nil {
                        startH = idx
                        break
                    }
                }
            }
            let hRows = Array(hLinesDesc[startH..<(startH + 21)])

            // Tự định vị cột bắt đầu của ngày đầu tiên ("Tên món")
            var startV = 3
            for idx in 0..<min(6, vLines.count - 4) {
                let mau = BoDocTapTinThucDon.boDau(
                    docO(x0: vLines[idx], x1: vLines[idx + 1], yTop: hRows[1], yBottom: hRows[2])
                ).lowercased()
                if mau.contains("ten") && mau.contains("mon") {
                    startV = idx
                    break
                }
            }

            let soNgay = (vLines.count - 1 - startV) / 4
            guard soNgay >= 1 else { return [] }

            var ketQua: [ThucDonNgayTho] = []

            for d in 0..<soNgay {
                let colStart = startV + d * 4
                guard colStart + 4 < vLines.count else { break }

                let tmX0 = vLines[colStart]
                let tmX1 = vLines[colStart + 1]
                let wideX1 = vLines[colStart + 3]
                let dayX1 = vLines[colStart + 4]

                let tieuDeNgay = docO(x0: tmX0, x1: dayX1, yTop: hRows[0], yBottom: hRows[1])
                guard let (ngay, thang) = tachNgayThang(tu: tieuDeNgay) else { continue }

                var hangMon: [String] = []
                hangMon.reserveCapacity(18)
                for r in 2..<20 {
                    var giaTri = docO(x0: tmX0, x1: tmX1, yTop: hRows[r], yBottom: hRows[r + 1])
                    // Hàng r == 12 là Thực đơn cải thiện/chay (có thể gộp ô ghi "THỰC ĐƠN CHAY")
                    if r == 12 && (giaTri.isEmpty || giaTri.count <= 3) {
                        let giaTriRong = docO(x0: tmX0, x1: wideX1, yTop: hRows[r], yBottom: hRows[r + 1])
                        if BoDocTapTinThucDon.boDau(giaTriRong).uppercased().contains("CHAY") {
                            giaTri = "Thực đơn chay"
                        }
                    }
                    hangMon.append(giaTri)
                }

                guard hangMon.count == 18 else { continue }

                let sangMon = hangMon[0]
                let sangSua = hangMon[1]
                let buaSang = [sangMon, sangSua].filter { !$0.isEmpty }.joined(separator: " / ")

                let dungChungTrua = Array(hangMon[6...9])
                let td1Chinh = ([hangMon[2], hangMon[3]] + dungChungTrua)
                    .filter { !$0.isEmpty }
                    .joined(separator: "; ")
                let td1Phu = ""
                let td2Chinh = ([hangMon[4], hangMon[5]] + dungChungTrua)
                    .filter { !$0.isEmpty }
                    .joined(separator: "; ")
                let td2Phu = ""
                let truaCT = hangMon[10]

                let chieuToi = hangMon[11...15]
                    .filter { !$0.isEmpty }
                    .joined(separator: "; ")

                let demMon = hangMon[16]
                let demSua = hangMon[17]
                let anDem = [demMon, demSua].filter { !$0.isEmpty }.joined(separator: " / ")

                let ngayThang = String(format: "%02d/%02d", ngay, thang)
                let ngayVaoCa = String(format: "%02d/%02d/%04d", ngay, thang, namMacDinh)
                let khoaNgay = String(format: "%04d-%02d-%02d", namMacDinh, thang, ngay)

                ketQua.append(ThucDonNgayTho(
                    ngay: ngay,
                    thang: thang,
                    nam: namMacDinh,
                    ngayThang: ngayThang,
                    ngayVaoCa: ngayVaoCa,
                    khoaNgay: khoaNgay,
                    buaSang: buaSang,
                    truaCaiThien: truaCT,
                    td1MonChinh: td1Chinh,
                    td1MonPhu: td1Phu,
                    td2MonChinh: td2Chinh,
                    td2MonPhu: td2Phu,
                    chieuToi: chieuToi,
                    anDem: anDem
                ))
            }

            return ketQua
        }

        private static func tachNgayThang(tu chuoi: String) -> (Int, Int)? {
            guard let regex = try? NSRegularExpression(pattern: #"(\d{1,2})\s*/\s*(\d{1,2})"#) else {
                return nil
            }
            let ns = chuoi as NSString
            guard let match = regex.firstMatch(in: chuoi, range: NSRange(location: 0, length: ns.length)),
                  match.numberOfRanges >= 3,
                  let d = Int(ns.substring(with: match.range(at: 1))),
                  let m = Int(ns.substring(with: match.range(at: 2))),
                  (1...31).contains(d), (1...12).contains(m) else {
                return nil
            }
            return (d, m)
        }

        private static func trichXuatLuoiBang(tu cgPage: CGPDFPage) -> (vLines: [CGFloat], hLinesDesc: [CGFloat]) {
            let mediaBox = cgPage.getBoxRect(.mediaBox)
            let state = TrangThaiQuetKhungPDF(pageWidth: mediaBox.width, pageHeight: mediaBox.height)
            guard let table = CGPDFOperatorTableCreate() else { return ([], []) }

            CGPDFOperatorTableSetCallback(table, "q") { _, info in
                guard let info else { return }
                let st = Unmanaged<TrangThaiQuetKhungPDF>.fromOpaque(info).takeUnretainedValue()
                st.stack.append(st.ctm)
            }

            CGPDFOperatorTableSetCallback(table, "Q") { _, info in
                guard let info else { return }
                let st = Unmanaged<TrangThaiQuetKhungPDF>.fromOpaque(info).takeUnretainedValue()
                if let last = st.stack.popLast() {
                    st.ctm = last
                }
            }

            CGPDFOperatorTableSetCallback(table, "cm") { scanner, info in
                guard let info else { return }
                var a: CGPDFReal = 0, b: CGPDFReal = 0, c: CGPDFReal = 0
                var d: CGPDFReal = 0, tx: CGPDFReal = 0, ty: CGPDFReal = 0
                guard CGPDFScannerPopNumber(scanner, &ty),
                      CGPDFScannerPopNumber(scanner, &tx),
                      CGPDFScannerPopNumber(scanner, &d),
                      CGPDFScannerPopNumber(scanner, &c),
                      CGPDFScannerPopNumber(scanner, &b),
                      CGPDFScannerPopNumber(scanner, &a) else { return }
                let st = Unmanaged<TrangThaiQuetKhungPDF>.fromOpaque(info).takeUnretainedValue()
                let m = CGAffineTransform(a: a, b: b, c: c, d: d, tx: tx, ty: ty)
                st.ctm = m.concatenating(st.ctm)
            }

            CGPDFOperatorTableSetCallback(table, "m") { scanner, info in
                guard let info else { return }
                var x: CGPDFReal = 0, y: CGPDFReal = 0
                guard CGPDFScannerPopNumber(scanner, &y),
                      CGPDFScannerPopNumber(scanner, &x) else { return }
                let st = Unmanaged<TrangThaiQuetKhungPDF>.fromOpaque(info).takeUnretainedValue()
                let pt = CGPoint(x: x, y: y).applying(st.ctm)
                st.curPt = pt
                st.startPt = pt
            }

            CGPDFOperatorTableSetCallback(table, "l") { scanner, info in
                guard let info else { return }
                var x: CGPDFReal = 0, y: CGPDFReal = 0
                guard CGPDFScannerPopNumber(scanner, &y),
                      CGPDFScannerPopNumber(scanner, &x) else { return }
                let st = Unmanaged<TrangThaiQuetKhungPDF>.fromOpaque(info).takeUnretainedValue()
                let nextPt = CGPoint(x: x, y: y).applying(st.ctm)
                st.themDoanCho(tu: st.curPt, den: nextPt)
                st.curPt = nextPt
            }

            CGPDFOperatorTableSetCallback(table, "h") { _, info in
                guard let info else { return }
                let st = Unmanaged<TrangThaiQuetKhungPDF>.fromOpaque(info).takeUnretainedValue()
                st.themDoanCho(tu: st.curPt, den: st.startPt)
                st.curPt = st.startPt
            }

            CGPDFOperatorTableSetCallback(table, "re") { scanner, info in
                guard let info else { return }
                var x: CGPDFReal = 0, y: CGPDFReal = 0, w: CGPDFReal = 0, h: CGPDFReal = 0
                guard CGPDFScannerPopNumber(scanner, &h),
                      CGPDFScannerPopNumber(scanner, &w),
                      CGPDFScannerPopNumber(scanner, &y),
                      CGPDFScannerPopNumber(scanner, &x) else { return }
                let st = Unmanaged<TrangThaiQuetKhungPDF>.fromOpaque(info).takeUnretainedValue()
                let p1 = CGPoint(x: x, y: y).applying(st.ctm)
                let p2 = CGPoint(x: x + w, y: y).applying(st.ctm)
                let p3 = CGPoint(x: x + w, y: y + h).applying(st.ctm)
                let p4 = CGPoint(x: x, y: y + h).applying(st.ctm)
                st.themDoanCho(tu: p1, den: p2)
                st.themDoanCho(tu: p2, den: p3)
                st.themDoanCho(tu: p3, den: p4)
                st.themDoanCho(tu: p4, den: p1)
            }

            for op in ["S", "f", "F", "f*", "B", "B*"] {
                CGPDFOperatorTableSetCallback(table, op) { _, info in
                    guard let info else { return }
                    let st = Unmanaged<TrangThaiQuetKhungPDF>.fromOpaque(info).takeUnretainedValue()
                    st.xacNhanVe(dongKhep: false)
                }
            }

            for op in ["s", "b", "b*"] {
                CGPDFOperatorTableSetCallback(table, op) { _, info in
                    guard let info else { return }
                    let st = Unmanaged<TrangThaiQuetKhungPDF>.fromOpaque(info).takeUnretainedValue()
                    st.xacNhanVe(dongKhep: true)
                }
            }

            CGPDFOperatorTableSetCallback(table, "n") { _, info in
                guard let info else { return }
                let st = Unmanaged<TrangThaiQuetKhungPDF>.fromOpaque(info).takeUnretainedValue()
                st.huyDuongDanCho()
            }

            let stream = CGPDFContentStreamCreateWithPage(cgPage)
            let info = Unmanaged.passUnretained(state).toOpaque()
            let scanner = CGPDFScannerCreate(stream, table, info)
            CGPDFScannerScan(scanner)
            CGPDFScannerRelease(scanner)
            CGPDFContentStreamRelease(stream)
            CGPDFOperatorTableRelease(table)

            let vMerged = gopToaDoGanNhau(state.vLines, saiSo: 1.5).sorted()
            let hMergedDesc = gopToaDoGanNhau(state.hLines, saiSo: 1.5).sorted(by: >)
            return (vMerged, hMergedDesc)
        }

        private static func gopToaDoGanNhau(_ giaTri: [CGFloat], saiSo: CGFloat) -> [CGFloat] {
            guard !giaTri.isEmpty else { return [] }
            let daSap = giaTri.sorted()
            var nhom: [[CGFloat]] = [[daSap[0]]]
            for v in daSap.dropFirst() {
                if let cuoi = nhom.last?.last, v - cuoi <= saiSo {
                    nhom[nhom.count - 1].append(v)
                } else {
                    nhom.append([v])
                }
            }
            return nhom.map { g in
                g.reduce(0, +) / CGFloat(g.count)
            }
        }
    }

    // MARK: - Đọc XLSX (ZIP + XML)

    private static func docTuDataXLSX(_ data: Data, tenTep: String, locTheoChuKyCaiDat: Bool) throws -> DuLieuThucDon {
        let cacTepZip = giaiNenZip(data)
        guard !cacTepZip.isEmpty else {
            throw LoiDocThucDon.dinhDangKhongHopLe("Không thể giải nén cấu trúc Excel (.xlsx).")
        }

        var sharedStrings: [String] = []
        if let sstData = cacTepZip["xl/sharedStrings.xml"] {
            sharedStrings = BoPhanTichSharedStrings().phanTich(data: sstData)
        }

        let danhSachSheet = BoPhanTichWorkbook().phanTich(
            workbookData: cacTepZip["xl/workbook.xml"],
            relsData: cacTepZip["xl/_rels/workbook.xml.rels"],
            tatCaKhoa: Array(cacTepZip.keys)
        )

        var cacBangTheoSheet: [(tenSheet: String, bang: [[String]])] = []
        for thongTin in danhSachSheet {
            if let xmlData = cacTepZip[thongTin.duongDan] {
                let bang = BoPhanTichWorksheet(sharedStrings: sharedStrings).phanTich(data: xmlData)
                if !bang.isEmpty {
                    cacBangTheoSheet.append((thongTin.ten, bang))
                }
            }
        }

        if cacBangTheoSheet.isEmpty {
            let cacKhoaSheet = cacTepZip.keys.filter { $0.hasPrefix("xl/worksheets/sheet") && $0.hasSuffix(".xml") }.sorted()
            for (idx, khoa) in cacKhoaSheet.enumerated() {
                if let xmlData = cacTepZip[khoa] {
                    let bang = BoPhanTichWorksheet(sharedStrings: sharedStrings).phanTich(data: xmlData)
                    if !bang.isEmpty {
                        cacBangTheoSheet.append(("Sheet \(idx + 1)", bang))
                    }
                }
            }
        }

        guard !cacBangTheoSheet.isEmpty else {
            throw LoiDocThucDon.khongTimThayDongThucDon
        }

        return try trichXuatDuLieuThucDon(tu: cacBangTheoSheet, tenTep: tenTep, locTheoChuKyCaiDat: locTheoChuKyCaiDat)
    }

    // MARK: - Đọc CSV / TSV / Văn bản

    private static func docTuChuoiCSV(_ chuoi: String, tenTep: String, locTheoChuKyCaiDat: Bool) throws -> DuLieuThucDon {
        let bang = phanTichCSV(chuoi)
        guard !bang.isEmpty else {
            throw LoiDocThucDon.khongTimThayDongThucDon
        }
        return try trichXuatDuLieuThucDon(tu: [("Thực đơn", bang)], tenTep: tenTep, locTheoChuKyCaiDat: locTheoChuKyCaiDat)
    }

    // MARK: - Trích xuất & Lọc Thực Đơn từ các Bảng (Chuẩn 11 cột)

    static func trichXuatDuLieuThucDon(
        tu cacSheet: [(tenSheet: String, bang: [[String]])],
        tenTep: String,
        locTheoChuKyCaiDat: Bool
    ) throws -> DuLieuThucDon {
        var danhSachNgay: [MucThucDonNgay] = []
        var quyTacLoc: [QuyTacThucDon] = []
        var tenSheetChinh = cacSheet.first?.tenSheet.trimmingCharacters(in: .whitespacesAndNewlines) ?? "Thực đơn"

        for (tenSheet, bang) in cacSheet {
            let tenSheetThuong = boDau(tenSheet).lowercased()

            if tenSheetThuong.contains("quy tac") || (bang.first?.count == 2 && boDau(bang.first?.first ?? "").lowercased().contains("noi dung")) {
                for dong in bang.dropFirst() {
                    let c0 = dong.indices.contains(0) ? dong[0].trimmingCharacters(in: .whitespacesAndNewlines) : ""
                    let c1 = dong.indices.contains(1) ? dong[1].trimmingCharacters(in: .whitespacesAndNewlines) : ""
                    if !c0.isEmpty && !c1.isEmpty {
                        quyTacLoc.append(QuyTacThucDon(noiDung: c0, quyTac: c1))
                    }
                }
                continue
            }

            var chiSoTieuDe = 0
            var anhXaCot = AnhXaCotThucDon()
            for (idx, dong) in bang.prefix(10).enumerated() {
                let ghep = boDau(dong.joined(separator: " ")).lowercased()
                if ghep.contains("ngay vao ca") || (ghep.contains("ngay") && (ghep.contains("trua") || ghep.contains("td1") || ghep.contains("chieu") || ghep.contains("an dem") || ghep.contains("cai thien"))) {
                    chiSoTieuDe = idx
                    anhXaCot = AnhXaCotThucDon(dongTieuDe: dong)
                    tenSheetChinh = tenSheet.trimmingCharacters(in: .whitespacesAndNewlines)
                    break
                }
            }

            var dangDocQuyTacCuoiBang = false
            for idx in (chiSoTieuDe + 1)..<bang.count {
                let dong = bang[idx]
                let c0 = dong.indices.contains(0) ? dong[0].trimmingCharacters(in: .whitespacesAndNewlines) : ""
                let c1 = dong.indices.contains(1) ? dong[1].trimmingCharacters(in: .whitespacesAndNewlines) : ""

                if boDau(c0).lowercased() == "noi dung" && boDau(c1).lowercased().contains("quy tac") {
                    dangDocQuyTacCuoiBang = true
                    continue
                }

                if dangDocQuyTacCuoiBang {
                    if !c0.isEmpty && !c1.isEmpty {
                        quyTacLoc.append(QuyTacThucDon(noiDung: c0, quyTac: c1))
                    }
                    continue
                }

                let chuoiNgay = layGiaTri(dong, anhXaCot.ngayVaoCa)
                guard !chuoiNgay.isEmpty else { continue }

                guard let ngayChuan = TienIchLich.chuanHoaNgayThucDon(chuoiNgay) else {
                    let cacO = dong.map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }.filter { !$0.isEmpty }
                    if cacO.count == 2 && !c0.isEmpty && !c1.isEmpty {
                        quyTacLoc.append(QuyTacThucDon(noiDung: c0, quyTac: c1))
                    }
                    continue
                }

                let caGoc = layGiaTri(dong, anhXaCot.ca)
                let truaCT = layGiaTri(dong, anhXaCot.truaCaiThien)
                let td1Chinh = layGiaTri(dong, anhXaCot.td1MonChinh)
                let td1Phu = layGiaTri(dong, anhXaCot.td1MonPhu)
                let td2Chinh = layGiaTri(dong, anhXaCot.td2MonChinh)
                let td2Phu = layGiaTri(dong, anhXaCot.td2MonPhu)
                let chieu = layGiaTri(dong, anhXaCot.chieuToi)
                let dem = layGiaTri(dong, anhXaCot.anDem)
                let sang = layGiaTri(dong, anhXaCot.sangHomSau)
                let ghiChu = layGiaTri(dong, anhXaCot.ghiChu)

                let tatCaRong = [truaCT, td1Chinh, td1Phu, td2Chinh, td2Phu, chieu, dem, sang, ghiChu].allSatisfy { $0.isEmpty }
                if tatCaRong && caGoc.isEmpty { continue }

                let caHienThi: String
                let caKhongDau = boDau(caGoc).lowercased()
                if caKhongDau.contains("dem") || caKhongDau.contains("toi") {
                    caHienThi = "Đêm"
                } else if caKhongDau.contains("ngay") || caKhongDau.contains("sang") {
                    caHienThi = "Ngày"
                } else if caKhongDau.contains("nghi") {
                    caHienThi = "Nghỉ"
                } else if (!dem.isEmpty || !sang.isEmpty) && truaCT.isEmpty && td1Chinh.isEmpty && td2Chinh.isEmpty && chieu.isEmpty {
                    caHienThi = "Đêm"
                } else {
                    caHienThi = caGoc.isEmpty ? "Ngày" : caGoc
                }

                let muc = MucThucDonNgay(
                    ngayVaoCa: ngayChuan.hienThi,
                    khoaNgay: ngayChuan.khoa,
                    ca: caHienThi,
                    truaCaiThien: truaCT,
                    td1MonChinh: td1Chinh,
                    td1MonPhu: td1Phu,
                    td2MonChinh: td2Chinh,
                    td2MonPhu: td2Phu,
                    chieuToi: chieu,
                    anDem: dem,
                    sangHomSau: sang,
                    ghiChu: ghiChu
                )
                danhSachNgay.append(muc)
            }
        }

        guard !danhSachNgay.isEmpty else {
            throw LoiDocThucDon.khongTimThayDongThucDon
        }

        if locTheoChuKyCaiDat {
            danhSachNgay = apDungLocTheoChuKyCa(danhSachNgay)
        }

        return DuLieuThucDon(
            tenTepNguon: tenTep,
            tenSheetChinh: tenSheetChinh,
            capNhatLuc: Date(),
            danhSachNgay: danhSachNgay,
            quyTacLoc: quyTacLoc
        )
    }

    static func apDungLocTheoChuKyCa(_ danhSachGoc: [MucThucDonNgay]) -> [MucThucDonNgay] {
        var ketQua: [MucThucDonNgay] = []
        for (idx, muc) in danhSachGoc.enumerated() {
            guard let ngay = TienIchLich.docNgayThucDon(muc.ngayVaoCa) else {
                ketQua.append(muc)
                continue
            }
            let caTuDong = TienIchLich.tinhCaTuDong(cho: ngay) ?? muc.caChuan
            if caTuDong == "nghi" {
                continue
            } else if caTuDong == "ngay" {
                var banSao = muc
                banSao.ca = "Ngày"
                if !banSao.truaCaiThien.isEmpty || !banSao.td1MonChinh.isEmpty || !banSao.td2MonChinh.isEmpty || !banSao.chieuToi.isEmpty {
                    banSao.anDem = ""
                    banSao.sangHomSau = ""
                }
                ketQua.append(banSao)
            } else if caTuDong == "dem" {
                var banSao = muc
                banSao.ca = "Đêm"
                if !banSao.anDem.isEmpty || !banSao.sangHomSau.isEmpty {
                    banSao.truaCaiThien = ""
                    banSao.td1MonChinh = ""
                    banSao.td1MonPhu = ""
                    banSao.td2MonChinh = ""
                    banSao.td2MonPhu = ""
                    banSao.chieuToi = ""
                }
                if banSao.sangHomSau.isEmpty && idx + 1 < danhSachGoc.count {
                    let keTiep = danhSachGoc[idx + 1]
                    if !keTiep.sangHomSau.isEmpty {
                        banSao.sangHomSau = keTiep.sangHomSau
                    }
                }
                ketQua.append(banSao)
            } else {
                ketQua.append(muc)
            }
        }
        return ketQua.isEmpty ? danhSachGoc : ketQua
    }

    private static func layGiaTri(_ dong: [String], _ chiSo: Int?) -> String {
        guard let idx = chiSo, idx >= 0, idx < dong.count else { return "" }
        return dong[idx].trimmingCharacters(in: .whitespacesAndNewlines)
    }

    static func boDau(_ chuoi: String) -> String {
        chuoi.folding(options: .diacriticInsensitive, locale: Locale(identifier: "vi_VN"))
            .replacingOccurrences(of: "đ", with: "d")
            .replacingOccurrences(of: "Đ", with: "D")
    }

    // MARK: - Bộ Ánh Xạ Cột 11 Cột Chuẩn

    private struct AnhXaCotThucDon {
        var ngayVaoCa: Int? = 0
        var ca: Int? = 1
        var truaCaiThien: Int? = 2
        var td1MonChinh: Int? = 3
        var td1MonPhu: Int? = 4
        var td2MonChinh: Int? = 5
        var td2MonPhu: Int? = 6
        var chieuToi: Int? = 7
        var anDem: Int? = 8
        var sangHomSau: Int? = 9
        var ghiChu: Int? = 10

        init() {}

        init(dongTieuDe: [String]) {
            if dongTieuDe.count == 9 {
                let ghep = BoDocTapTinThucDon.boDau(dongTieuDe.joined(separator: " ")).lowercased()
                if !ghep.contains("td2") && !ghep.contains("thuc don 2") {
                    self.ngayVaoCa = 0
                    self.ca = 1
                    self.truaCaiThien = 2
                    self.td1MonChinh = 3
                    self.td1MonPhu = 4
                    self.td2MonChinh = nil
                    self.td2MonPhu = nil
                    self.chieuToi = 5
                    self.anDem = 6
                    self.sangHomSau = 7
                    self.ghiChu = 8
                }
            }

            var timThay = false
            var tNgay: Int?
            var tCa: Int?
            var tCaiThien: Int?
            var tTD1Chinh: Int?
            var tTD1Phu: Int?
            var tTD2Chinh: Int?
            var tTD2Phu: Int?
            var tChieu: Int?
            var tDem: Int?
            var tSang: Int?
            var tGhiChu: Int?

            for (idx, tenGoc) in dongTieuDe.enumerated() {
                let ten = BoDocTapTinThucDon.boDau(tenGoc).lowercased().trimmingCharacters(in: .whitespacesAndNewlines)
                guard !ten.isEmpty else { continue }

                if ten.contains("ngay") && tNgay == nil {
                    tNgay = idx
                    timThay = true
                } else if (ten == "ca" || ten.hasPrefix("ca ") || ten.contains("kip")) && !ten.contains("ca ngay") && !ten.contains("ca dem") && tCa == nil {
                    tCa = idx
                    timThay = true
                } else if ten.contains("cai thien") && tCaiThien == nil {
                    tCaiThien = idx
                    timThay = true
                } else if (ten.contains("td1") || ten.contains("thuc don 1")) && ten.contains("chinh") {
                    tTD1Chinh = idx
                    timThay = true
                } else if (ten.contains("td1") || ten.contains("thuc don 1")) && (ten.contains("phu") || ten.contains("thu 2")) {
                    tTD1Phu = idx
                    timThay = true
                } else if (ten.contains("td2") || ten.contains("thuc don 2")) && ten.contains("chinh") {
                    tTD2Chinh = idx
                    timThay = true
                } else if (ten.contains("td2") || ten.contains("thuc don 2")) && (ten.contains("phu") || ten.contains("thu 2")) {
                    tTD2Phu = idx
                    timThay = true
                } else if ten.contains("mon chinh") && tTD1Chinh == nil {
                    tTD1Chinh = idx
                    timThay = true
                } else if (ten.contains("mon phu") || ten.contains("mon thu 2") || ten.contains("thu 2")) && tTD1Phu == nil {
                    tTD1Phu = idx
                    timThay = true
                } else if (ten.contains("chieu") || ten.contains("toi")) && tChieu == nil {
                    tChieu = idx
                    timThay = true
                } else if (ten.contains("an dem") || (ten.contains("dem") && !ten.contains("chieu"))) && tDem == nil {
                    tDem = idx
                    timThay = true
                } else if (ten.contains("sang hom sau") || ten.contains("an sang") || ten.contains("sang")) && tSang == nil {
                    tSang = idx
                    timThay = true
                } else if (ten.contains("ghi chu") || ten.contains("luu y")) && tGhiChu == nil {
                    tGhiChu = idx
                    timThay = true
                }
            }

            if timThay {
                self.ngayVaoCa = tNgay ?? self.ngayVaoCa
                self.ca = tCa ?? self.ca
                self.truaCaiThien = tCaiThien ?? self.truaCaiThien
                self.td1MonChinh = tTD1Chinh ?? self.td1MonChinh
                self.td1MonPhu = tTD1Phu ?? self.td1MonPhu
                if tTD2Chinh != nil || dongTieuDe.count >= 11 {
                    self.td2MonChinh = tTD2Chinh ?? 5
                }
                if tTD2Phu != nil || dongTieuDe.count >= 11 {
                    self.td2MonPhu = tTD2Phu ?? 6
                }
                self.chieuToi = tChieu ?? self.chieuToi
                self.anDem = tDem ?? self.anDem
                self.sangHomSau = tSang ?? self.sangHomSau
                self.ghiChu = tGhiChu ?? self.ghiChu
            }
        }
    }

    // MARK: - Phân tích CSV Chuẩn RFC-4180

    private static func phanTichCSV(_ noiDung: String) -> [[String]] {
        let chuanHoa = noiDung.replacingOccurrences(of: "\r\n", with: "\n").replacingOccurrences(of: "\r", with: "\n")
        let dongDau = chuanHoa.components(separatedBy: "\n").first ?? ""
        let dauPhay: Character
        if dongDau.components(separatedBy: "\t").count >= 4 {
            dauPhay = "\t"
        } else if dongDau.components(separatedBy: ",").count < 3 && dongDau.components(separatedBy: ";").count >= 4 {
            dauPhay = ";"
        } else {
            dauPhay = ","
        }

        var ketQua: [[String]] = []
        var dongHienTai: [String] = []
        var oHienTai = ""
        var trongNgoacKep = false
        let kyTu = Array(chuanHoa)
        var i = 0

        while i < kyTu.count {
            let c = kyTu[i]
            if trongNgoacKep {
                if c == "\"" {
                    if i + 1 < kyTu.count && kyTu[i + 1] == "\"" {
                        oHienTai.append("\"")
                        i += 2
                        continue
                    } else {
                        trongNgoacKep = false
                    }
                } else {
                    oHienTai.append(c)
                }
            } else {
                if c == "\"" {
                    trongNgoacKep = true
                } else if c == dauPhay {
                    dongHienTai.append(oHienTai)
                    oHienTai = ""
                } else if c == "\n" {
                    dongHienTai.append(oHienTai)
                    if !dongHienTai.allSatisfy({ $0.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty }) {
                        ketQua.append(dongHienTai)
                    }
                    dongHienTai = []
                    oHienTai = ""
                } else {
                    oHienTai.append(c)
                }
            }
            i += 1
        }

        if !oHienTai.isEmpty || !dongHienTai.isEmpty {
            dongHienTai.append(oHienTai)
            if !dongHienTai.allSatisfy({ $0.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty }) {
                ketQua.append(dongHienTai)
            }
        }
        return ketQua
    }

    // MARK: - Giải nén ZIP thuần Swift

    private static func docUInt16(_ data: Data, tai viTri: Int) -> UInt16 {
        guard viTri >= 0, viTri + 2 <= data.count else { return 0 }
        let b0 = UInt16(data[data.startIndex + viTri])
        let b1 = UInt16(data[data.startIndex + viTri + 1])
        return b0 | (b1 << 8)
    }

    private static func docUInt32(_ data: Data, tai viTri: Int) -> UInt32 {
        guard viTri >= 0, viTri + 4 <= data.count else { return 0 }
        let b0 = UInt32(data[data.startIndex + viTri])
        let b1 = UInt32(data[data.startIndex + viTri + 1])
        let b2 = UInt32(data[data.startIndex + viTri + 2])
        let b3 = UInt32(data[data.startIndex + viTri + 3])
        return b0 | (b1 << 8) | (b2 << 16) | (b3 << 24)
    }

    private static func giaiNenDeflate(_ duLieuNen: Data, kichThuocGoc: Int) -> Data? {
        guard !duLieuNen.isEmpty else { return Data() }
        let dungLuong = max(kichThuocGoc + 1024, duLieuNen.count * 6, 65536)
        let boDemDich = UnsafeMutablePointer<UInt8>.allocate(capacity: dungLuong)
        defer { boDemDich.deallocate() }

        let soByteGiaiNen = duLieuNen.withUnsafeBytes { ptrNguon -> Int in
            guard let base = ptrNguon.bindMemory(to: UInt8.self).baseAddress else { return 0 }
            return compression_decode_buffer(
                boDemDich,
                dungLuong,
                base,
                duLieuNen.count,
                nil,
                COMPRESSION_ZLIB
            )
        }
        guard soByteGiaiNen > 0 else { return nil }
        return Data(bytes: boDemDich, count: soByteGiaiNen)
    }

    private static func giaiNenZip(_ data: Data) -> [String: Data] {
        var ketQua: [String: Data] = [:]
        guard data.count >= 22 else { return ketQua }

        var viTriEOCD: Int?
        let gioiHanTim = max(0, data.count - 65558)
        for pos in stride(from: data.count - 22, through: gioiHanTim, by: -1) {
            if docUInt32(data, tai: pos) == 0x06054b50 {
                viTriEOCD = pos
                break
            }
        }

        if let eocd = viTriEOCD {
            let soMuc = Int(docUInt16(data, tai: eocd + 10))
            let cdOffset = Int(docUInt32(data, tai: eocd + 16))
            var pos = cdOffset

            for _ in 0..<soMuc {
                guard pos + 46 <= data.count, docUInt32(data, tai: pos) == 0x02014b50 else { break }
                let phuongThuc = docUInt16(data, tai: pos + 10)
                let kichThuocNen = Int(docUInt32(data, tai: pos + 20))
                let kichThuocGoc = Int(docUInt32(data, tai: pos + 24))
                let doDaiTen = Int(docUInt16(data, tai: pos + 28))
                let doDaiExtra = Int(docUInt16(data, tai: pos + 30))
                let doDaiComment = Int(docUInt16(data, tai: pos + 32))
                let localOffset = Int(docUInt32(data, tai: pos + 42))

                let tenBatDau = pos + 46
                let tenKetThuc = tenBatDau + doDaiTen
                guard tenKetThuc <= data.count else { break }
                let tenTep = String(data: data.subdata(in: tenBatDau..<tenKetThuc), encoding: .utf8) ?? ""

                if localOffset + 30 <= data.count, docUInt32(data, tai: localOffset) == 0x04034b50 {
                    let localTenLen = Int(docUInt16(data, tai: localOffset + 26))
                    let localExtraLen = Int(docUInt16(data, tai: localOffset + 28))
                    let batDauDuLieu = localOffset + 30 + localTenLen + localExtraLen
                    let ketThucDuLieu = batDauDuLieu + kichThuocNen

                    if ketThucDuLieu <= data.count && !tenTep.isEmpty {
                        let duLieuNen = data.subdata(in: batDauDuLieu..<ketThucDuLieu)
                        if phuongThuc == 0 {
                            ketQua[tenTep] = duLieuNen
                        } else if phuongThuc == 8, let giaiNen = giaiNenDeflate(duLieuNen, kichThuocGoc: kichThuocGoc) {
                            ketQua[tenTep] = giaiNen
                        }
                    }
                }
                pos = tenKetThuc + doDaiExtra + doDaiComment
            }
        }

        if ketQua.isEmpty {
            var pos = 0
            while pos + 30 <= data.count {
                guard docUInt32(data, tai: pos) == 0x04034b50 else { break }
                let phuongThuc = docUInt16(data, tai: pos + 8)
                let kichThuocNen = Int(docUInt32(data, tai: pos + 18))
                let kichThuocGoc = Int(docUInt32(data, tai: pos + 22))
                let doDaiTen = Int(docUInt16(data, tai: pos + 26))
                let doDaiExtra = Int(docUInt16(data, tai: pos + 28))

                let tenBatDau = pos + 30
                let tenKetThuc = tenBatDau + doDaiTen
                let batDauDuLieu = tenKetThuc + doDaiExtra
                let ketThucDuLieu = batDauDuLieu + kichThuocNen
                guard ketThucDuLieu <= data.count else { break }

                let tenTep = String(data: data.subdata(in: tenBatDau..<tenKetThuc), encoding: .utf8) ?? ""
                let duLieuNen = data.subdata(in: batDauDuLieu..<ketThucDuLieu)
                if phuongThuc == 0 {
                    ketQua[tenTep] = duLieuNen
                } else if phuongThuc == 8, let giaiNen = giaiNenDeflate(duLieuNen, kichThuocGoc: kichThuocGoc) {
                    ketQua[tenTep] = giaiNen
                }
                pos = ketThucDuLieu
            }
        }
        return ketQua
    }
}

// MARK: - 2. Các Bộ Phân Tích XML Cho File XLSX

private final class BoPhanTichSharedStrings: NSObject, XMLParserDelegate {
    private var danhSach: [String] = []
    private var chuoiHienTai = ""
    private var dangTrongSI = false
    private var dangTrongT = false
    private var dangTrongRPh = false

    func phanTich(data: Data) -> [String] {
        danhSach = []
        let parser = XMLParser(data: data)
        parser.delegate = self
        parser.parse()
        return danhSach
    }

    func parser(_ parser: XMLParser, didStartElement elementName: String, namespaceURI: String?, qualifiedName qName: String?, attributes attributeDict: [String: String] = [:]) {
        let ten = elementName.components(separatedBy: ":").last ?? elementName
        if ten == "si" {
            dangTrongSI = true
            chuoiHienTai = ""
        } else if ten == "rPh" {
            dangTrongRPh = true
        } else if ten == "t" && dangTrongSI && !dangTrongRPh {
            dangTrongT = true
        }
    }

    func parser(_ parser: XMLParser, foundCharacters string: String) {
        if dangTrongT {
            chuoiHienTai += string
        }
    }

    func parser(_ parser: XMLParser, didEndElement elementName: String, namespaceURI: String?, qualifiedName qName: String?) {
        let ten = elementName.components(separatedBy: ":").last ?? elementName
        if ten == "t" {
            dangTrongT = false
        } else if ten == "rPh" {
            dangTrongRPh = false
        } else if ten == "si" {
            dangTrongSI = false
            danhSach.append(chuoiHienTai)
        }
    }
}

private final class BoPhanTichWorkbook: NSObject, XMLParserDelegate {
    private var cacSheet: [(ten: String, rId: String)] = []
    private var anhXaRels: [String: String] = [:]
    private var dangDocRels = false

    func phanTich(workbookData: Data?, relsData: Data?, tatCaKhoa: [String]) -> [(ten: String, duongDan: String)] {
        if let relsData {
            dangDocRels = true
            let pRels = XMLParser(data: relsData)
            pRels.delegate = self
            pRels.parse()
        }
        if let workbookData {
            dangDocRels = false
            let pWb = XMLParser(data: workbookData)
            pWb.delegate = self
            pWb.parse()
        }

        var ketQua: [(ten: String, duongDan: String)] = []
        for (idx, sh) in cacSheet.enumerated() {
            if let target = anhXaRels[sh.rId] {
                let chuan = target.hasPrefix("xl/") ? target : (target.hasPrefix("/") ? String(target.dropFirst()) : "xl/\(target)")
                if tatCaKhoa.contains(chuan) {
                    ketQua.append((sh.ten, chuan))
                    continue
                }
            }
            let macDinh = "xl/worksheets/sheet\(idx + 1).xml"
            if tatCaKhoa.contains(macDinh) {
                ketQua.append((sh.ten, macDinh))
            }
        }
        return ketQua
    }

    func parser(_ parser: XMLParser, didStartElement elementName: String, namespaceURI: String?, qualifiedName qName: String?, attributes attributeDict: [String: String] = [:]) {
        let ten = elementName.components(separatedBy: ":").last ?? elementName
        if dangDocRels {
            if ten == "Relationship",
               let id = attributeDict["Id"],
               let target = attributeDict["Target"] {
                anhXaRels[id] = target
            }
        } else {
            if ten == "sheet",
               let name = attributeDict["name"] {
                let rId = attributeDict["r:id"] ?? attributeDict["id"] ?? ""
                cacSheet.append((name, rId))
            }
        }
    }
}

private final class BoPhanTichWorksheet: NSObject, XMLParserDelegate {
    private let sharedStrings: [String]
    private var bang: [[String]] = []
    private var dongHienTai: [Int: String] = [:]
    private var cotToiDaTrongDong: Int = -1
    private var chiSoCotHienTai: Int = 0
    private var loaiOHienTai: String = ""
    private var giaTriHienTai: String = ""
    private var dangDocGiaTri = false

    init(sharedStrings: [String]) {
        self.sharedStrings = sharedStrings
    }

    func phanTich(data: Data) -> [[String]] {
        bang = []
        let parser = XMLParser(data: data)
        parser.delegate = self
        parser.parse()
        return bang
    }

    private func chiSoCotTuThamChieu(_ ref: String) -> Int? {
        var ketQua = 0
        var coChuCai = false
        for ch in ref.uppercased() {
            if ch >= "A" && ch <= "Z" {
                coChuCai = true
                let val = Int(ch.asciiValue! - Character("A").asciiValue! + 1)
                ketQua = ketQua * 26 + val
            } else {
                break
            }
        }
        return coChuCai ? (ketQua - 1) : nil
    }

    func parser(_ parser: XMLParser, didStartElement elementName: String, namespaceURI: String?, qualifiedName qName: String?, attributes attributeDict: [String: String] = [:]) {
        let ten = elementName.components(separatedBy: ":").last ?? elementName
        if ten == "row" {
            dongHienTai = [:]
            cotToiDaTrongDong = -1
            chiSoCotHienTai = 0
        } else if ten == "c" {
            if let ref = attributeDict["r"], let idx = chiSoCotTuThamChieu(ref) {
                chiSoCotHienTai = idx
            }
            loaiOHienTai = attributeDict["t"] ?? ""
            giaTriHienTai = ""
        } else if ten == "v" || ten == "t" {
            dangDocGiaTri = true
        }
    }

    func parser(_ parser: XMLParser, foundCharacters string: String) {
        if dangDocGiaTri {
            giaTriHienTai += string
        }
    }

    func parser(_ parser: XMLParser, didEndElement elementName: String, namespaceURI: String?, qualifiedName qName: String?) {
        let ten = elementName.components(separatedBy: ":").last ?? elementName
        if ten == "v" || ten == "t" {
            dangDocGiaTri = false
        } else if ten == "c" {
            let chuoiKetQua: String
            if loaiOHienTai == "s", let idx = Int(giaTriHienTai.trimmingCharacters(in: .whitespacesAndNewlines)),
               idx >= 0 && idx < sharedStrings.count {
                chuoiKetQua = sharedStrings[idx]
            } else {
                chuoiKetQua = giaTriHienTai
            }
            dongHienTai[chiSoCotHienTai] = chuoiKetQua
            if chiSoCotHienTai > cotToiDaTrongDong {
                cotToiDaTrongDong = chiSoCotHienTai
            }
            chiSoCotHienTai += 1
        } else if ten == "row" {
            if cotToiDaTrongDong >= 0 {
                var mangDong: [String] = []
                for c in 0...min(cotToiDaTrongDong, 25) {
                    mangDong.append(dongHienTai[c] ?? "")
                }
                if !mangDong.allSatisfy({ $0.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty }) {
                    bang.append(mangDong)
                }
            }
        }
    }
}

// MARK: - 3. Màn Hình Thực Đơn Chính (Giao diện tinh gọn: chỉ thanh lọc Ca và danh sách ngày)

final class ManHinhThucDon: UIViewController, UITableViewDataSource, UITableViewDelegate, UIDocumentPickerDelegate {
    private let chonBoLoc = UISegmentedControl(items: ["Tất cả", "Sắp tới", "Ca Ngày ☀️", "Ca Đêm 🌙"])
    private let bang = UITableView(frame: .zero, style: .plain)

    private var danhSachHienThi: [MucThucDonNgay] {
        let tatCa = KhoDuLieu.dungChung.duLieuThucDon.danhSachNgay
        let homNayKhoa = TienIchLich.dinhDangKhoaNgay.string(from: Date())

        return tatCa.filter { muc in
            switch chonBoLoc.selectedSegmentIndex {
            case 1:
                return muc.khoaNgay.isEmpty || muc.khoaNgay >= homNayKhoa
            case 2:
                return muc.laCaNgay
            case 3:
                return muc.laCaDem
            default:
                return true
            }
        }
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        navigationItem.title = "Thực Đơn"

        let nutThuThongBao = UIBarButtonItem(
            image: UIImage(systemName: "bell.badge.fill"),
            style: .plain,
            target: self,
            action: #selector(bamThuThongBao)
        )
        var danhSachTrai = navigationItem.leftBarButtonItems ?? []
        if !danhSachTrai.contains(where: { $0.action == #selector(bamThuThongBao) }) {
            danhSachTrai.append(nutThuThongBao)
        }
        navigationItem.leftBarButtonItems = danhSachTrai

        let nutMenu = UIBarButtonItem(
            image: UIImage(systemName: "ellipsis.circle"),
            style: .plain,
            target: self,
            action: #selector(moMenuTuyChon)
        )
        navigationItem.rightBarButtonItems = [nutMenu]

        taoGiaoDien()
        capNhatGiaoDien()

        NotificationCenter.default.addObserver(self, selector: #selector(capNhatGiaoDien), name: .caiDatThayDoi, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(capNhatGiaoDien), name: .thucDonCapNhat, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(capNhatGiaoDien), name: .duLieuDongBoXong, object: nil)
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        capNhatGiaoDien()
        cuonDenNgayHienTai(animated: false)
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        cuonDenNgayHienTai(animated: false)
    }

    deinit {
        NotificationCenter.default.removeObserver(self)
    }

    private func taoGiaoDien() {
        chonBoLoc.selectedSegmentIndex = 0
        chonBoLoc.addTarget(self, action: #selector(doiBoLoc), for: .valueChanged)
        chonBoLoc.translatesAutoresizingMaskIntoConstraints = false

        bang.dataSource = self
        bang.delegate = self
        bang.separatorStyle = .none
        bang.backgroundColor = .clear
        bang.keyboardDismissMode = .onDrag
        bang.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(chonBoLoc)
        view.addSubview(bang)

        NSLayoutConstraint.activate([
            chonBoLoc.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 6),
            chonBoLoc.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 12),
            chonBoLoc.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -12),

            bang.topAnchor.constraint(equalTo: chonBoLoc.bottomAnchor, constant: 6),
            bang.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            bang.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            bang.trailingAnchor.constraint(equalTo: view.trailingAnchor)
        ])
    }

    @objc private func capNhatGiaoDien() {
        view.backgroundColor = KhoDuLieu.dungChung.mauSac.bg
        bang.reloadData()
    }

    @objc private func doiBoLoc() {
        bang.reloadData()
        cuonDenNgayHienTai(animated: false)
    }

    private func cuonDenNgayHienTai(animated: Bool) {
        let ds = danhSachHienThi
        guard !ds.isEmpty else { return }
        let homNayKhoa = TienIchLich.dinhDangKhoaNgay.string(from: Date())
        let homNayViet = TienIchLich.dinhDangNgayViet.string(from: Date())

        let chiSo = ds.firstIndex(where: { $0.khoaNgay == homNayKhoa || $0.ngayVaoCa == homNayViet })
            ?? ds.firstIndex(where: { !$0.khoaNgay.isEmpty && $0.khoaNgay >= homNayKhoa })
            ?? (ds.count - 1)

        DispatchQueue.main.async { [weak self] in
            guard let self else { return }
            self.bang.layoutIfNeeded()
            let soDong = self.bang.numberOfRows(inSection: 0)
            guard chiSo >= 0, chiSo < soDong else { return }
            self.bang.scrollToRow(at: IndexPath(row: chiSo, section: 0), at: .top, animated: animated)
        }
    }

    // MARK: - Chọn File Thực Đơn Tên Bất Kỳ

    @objc private func bamChonTepThucDon() {
        let cacLoai: [UTType] = [
            .spreadsheet,
            .commaSeparatedText,
            .tabSeparatedText,
            .plainText,
            .pdf,
            .data,
            .item
        ]
        let picker = UIDocumentPickerViewController(forOpeningContentTypes: cacLoai, asCopy: true)
        picker.delegate = self
        picker.allowsMultipleSelection = false
        present(picker, animated: true)
    }

    func documentPicker(_ controller: UIDocumentPickerViewController, didPickDocumentsAt urls: [URL]) {
        guard let url = urls.first else { return }

        let alert = UIAlertController(
            title: "Cách lọc file Thực đơn",
            message: "Bạn vừa chọn file:\n\"\(url.lastPathComponent)\"\n\nBạn muốn hiển thị nguyên danh sách các ngày trong file hay lọc theo chu kỳ ca làm việc ở Cài đặt?",
            preferredStyle: .alert
        )

        alert.addAction(UIAlertAction(title: "Giữ nguyên theo file", style: .default) { [weak self] _ in
            self?.thucHienDocFile(url: url, locTheoChuKy: false)
        })

        alert.addAction(UIAlertAction(title: "Lọc theo Chu kỳ ca Cài đặt", style: .default) { [weak self] _ in
            self?.thucHienDocFile(url: url, locTheoChuKy: true)
        })

        alert.addAction(UIAlertAction(title: "Hủy", style: .cancel))
        present(alert, animated: true)
    }

    private func thucHienDocFile(url: URL, locTheoChuKy: Bool) {
        do {
            let duLieuMoi = try BoDocTapTinThucDon.docTuURL(url, locTheoChuKyCaiDat: locTheoChuKy)
            KhoDuLieu.dungChung.luuDuLieuThucDon(duLieuMoi)
            capNhatGiaoDien()
            TienIchLich.capNhatTatCaThongBaoThucDon { [weak self] soLuongHen in
                self?.hienThongBao(
                    "Đã nhập Thực đơn! 🎉",
                    "Đã đọc thành công \(duLieuMoi.danhSachNgay.count) ngày thực đơn từ file \"\(duLieuMoi.tenTepNguon)\" và đặt lịch \(soLuongHen) thông báo sắp tới."
                )
            }
        } catch {
            hienThongBao("Không thể đọc file", error.localizedDescription)
        }
    }

    // MARK: - Các Tùy Chọn Phụ Trợ

    @objc private func moMenuTuyChon() {
        let sheet = UIAlertController(title: "Tùy chọn Thực đơn", message: nil, preferredStyle: .actionSheet)

        sheet.addAction(UIAlertAction(title: "📂 Nhập file Thực đơn (.pdf, .xlsx, .csv)", style: .default) { [weak self] _ in
            self?.bamChonTepThucDon()
        })

        sheet.addAction(UIAlertAction(title: "🔄 Lọc danh sách hiện tại theo Chu kỳ ca Cài đặt", style: .default) { [weak self] _ in
            guard let self else { return }
            var td = KhoDuLieu.dungChung.duLieuThucDon
            td.danhSachNgay = BoDocTapTinThucDon.apDungLocTheoChuKyCa(td.danhSachNgay)
            KhoDuLieu.dungChung.luuDuLieuThucDon(td)
            self.capNhatGiaoDien()
            self.hienThongBao("Đã lọc theo chu kỳ ca", "Danh sách thực đơn đã được lọc khớp với chu kỳ ca làm việc của bạn và cập nhật lại thông báo.")
        })

        sheet.addAction(UIAlertAction(title: "📋 Xem Quy tắc lọc & Nguồn thực đơn", style: .default) { [weak self] _ in
            self?.hienQuyTacLoc()
        })

        sheet.addAction(UIAlertAction(title: "🔔 Gửi thử thông báo thực đơn ngay", style: .default) { [weak self] _ in
            self?.bamThuThongBao()
        })

        sheet.addAction(UIAlertAction(title: "🔁 Khôi phục thực đơn chuẩn Kíp A Tháng 11/2026", style: .default) { [weak self] _ in
            let mau = DuLieuThucDon.duLieuMauThang11()
            KhoDuLieu.dungChung.luuDuLieuThucDon(mau)
            self?.capNhatGiaoDien()
            self?.hienThongBao("Đã khôi phục", "Đã nạp lại thực đơn chuẩn Kíp A Tháng 11/2026 (16 ngày ca, đầy đủ TĐ1 & TĐ2).")
        })

        sheet.addAction(UIAlertAction(title: "🗑️ Xóa toàn bộ danh sách thực đơn", style: .destructive) { [weak self] _ in
            let rong = DuLieuThucDon(tenTepNguon: "Trống", tenSheetChinh: "", danhSachNgay: [], quyTacLoc: [])
            KhoDuLieu.dungChung.luuDuLieuThucDon(rong)
            self?.capNhatGiaoDien()
        })

        sheet.addAction(UIAlertAction(title: "Đóng", style: .cancel))
        if let pop = sheet.popoverPresentationController {
            pop.barButtonItem = navigationItem.rightBarButtonItems?.first
        }
        present(sheet, animated: true)
    }

    @objc private func hienQuyTacLoc() {
        let qt = KhoDuLieu.dungChung.duLieuThucDon.quyTacLoc
        let noiDung: String
        if qt.isEmpty {
            noiDung = """
            • Ca ngày: bữa trưa gồm món cải thiện, Thực đơn 1 (món chính + món phụ), Thực đơn 2 (món chính + món phụ); bữa chiều chỉ có 1 thực đơn.
            • Ca đêm: lấy món ăn đêm ngày vào ca và món ăn sáng của ngày kế tiếp.
            • Hỗ trợ nhập file .pdf (bảng thực đơn Hòa Phát), .xlsx hoặc .csv có tên bất kỳ.
            """
        } else {
            noiDung = qt.map { "• \($0.noiDung): \($0.quyTac)" }.joined(separator: "\n\n")
        }
        hienThongBao("📋 Quy tắc lọc & Thông tin", noiDung)
    }

    @objc private func bamThuThongBao() {
        let homNayKhoa = TienIchLich.dinhDangKhoaNgay.string(from: Date())
        let ds = KhoDuLieu.dungChung.duLieuThucDon.danhSachNgay
        let mucSapToi = ds.first(where: { $0.khoaNgay >= homNayKhoa }) ?? ds.first
        TienIchLich.guiThongBaoThuThucDon(muc: mucSapToi)
        hienThongBao(
            "Đã hẹn thông báo thử 🔔",
            "Thông báo thực đơn sẽ hiển thị trên màn hình sau khoảng 1.5 giây."
        )
    }

    @objc private func bamThemNgayThucDon() {
        let modal = ManHinhChiTietThucDonNgay(muc: nil) { [weak self] in
            self?.capNhatGiaoDien()
        }
        let nav = UINavigationController(rootViewController: modal)
        present(nav, animated: true)
    }

    private func hienThongBao(_ tieuDe: String, _ noiDung: String) {
        let alert = UIAlertController(title: tieuDe, message: noiDung, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Đóng", style: .default))
        present(alert, animated: true)
    }

    // MARK: - UITableViewDataSource & Delegate

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        max(1, danhSachHienThi.count)
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if danhSachHienThi.isEmpty {
            let cell = UITableViewCell(style: .default, reuseIdentifier: "OTrongThucDon")
            cell.selectionStyle = .none
            cell.backgroundColor = .clear
            cell.textLabel?.text = "Chưa có dữ liệu thực đơn khớp bộ lọc.\nBấm biểu tượng 📁+ ở góc trên bên phải để nhập file thực đơn."
            cell.textLabel?.numberOfLines = 0
            cell.textLabel?.textAlignment = .center
            cell.textLabel?.font = .italicSystemFont(ofSize: 14)
            cell.textLabel?.textColor = KhoDuLieu.dungChung.mauSac.subText
            return cell
        }

        let ma = "OThucDonNgay"
        let cell = tableView.dequeueReusableCell(withIdentifier: ma) ?? UITableViewCell(style: .default, reuseIdentifier: ma)
        cell.selectionStyle = .none
        cell.backgroundColor = .clear
        cell.contentView.subviews.forEach { $0.removeFromSuperview() }

        let muc = danhSachHienThi[indexPath.row]
        let mau = KhoDuLieu.dungChung.mauSac
        let homNayKhoa = TienIchLich.dinhDangKhoaNgay.string(from: Date())
        let laHomNay = (!muc.khoaNgay.isEmpty && muc.khoaNgay == homNayKhoa)

        let the = UIView()
        if laHomNay {
            the.backgroundColor = KhoDuLieu.dungChung.caiDat.giaoDienToi
                ? UIColor(red: 0.99, green: 0.94, blue: 0.54, alpha: 0.14)
                : UIColor(red: 0.99, green: 0.98, blue: 0.82, alpha: 1)
            the.layer.borderColor = UIColor(red: 0.92, green: 0.70, blue: 0.03, alpha: 1).cgColor
            the.layer.borderWidth = 1.8
        } else {
            the.backgroundColor = mau.card
            the.layer.borderColor = mau.border.cgColor
            the.layer.borderWidth = 1
        }
        the.layer.cornerRadius = 14
        the.translatesAutoresizingMaskIntoConstraints = false
        cell.contentView.addSubview(the)

        // Hàng đầu: Ngày + Thứ + Âm lịch + Huy hiệu Ca
        let lbNgay = UILabel()
        var chuoiThu = ""
        if let d = TienIchLich.docNgayThucDon(muc.ngayVaoCa) {
            let thu = TienIchLich.thuVietNam(d)
            let am = TienIchLich.thongTinAmLich(d).chuoi
            chuoiThu = " • \(thu) (ÂL \(am))"
        }
        lbNgay.text = "📅 \(muc.ngayVaoCa)\(chuoiThu)" + (laHomNay ? "  🌟 HÔM NAY" : "")
        lbNgay.font = .systemFont(ofSize: 14.5, weight: .bold)
        lbNgay.textColor = laHomNay ? UIColor(red: 0.85, green: 0.45, blue: 0.02, alpha: 1) : mau.text
        lbNgay.numberOfLines = 1
        lbNgay.adjustsFontSizeToFitWidth = true
        lbNgay.minimumScaleFactor = 0.8

        let nhanCa = UILabel()
        let laDem = muc.laCaDem
        nhanCa.text = laDem ? "  🌙 Ca Đêm  " : "  ☀️ Ca Ngày  "
        nhanCa.font = .systemFont(ofSize: 12, weight: .bold)
        let mauCa = laDem
            ? UIColor(red: 0.39, green: 0.40, blue: 0.95, alpha: 1)
            : UIColor(red: 0.96, green: 0.55, blue: 0.04, alpha: 1)
        nhanCa.textColor = mauCa
        nhanCa.backgroundColor = mauCa.withAlphaComponent(0.14)
        nhanCa.layer.cornerRadius = 8
        nhanCa.layer.masksToBounds = true
        nhanCa.setContentHuggingPriority(.required, for: .horizontal)
        nhanCa.setContentCompressionResistancePriority(.required, for: .horizontal)
        nhanCa.heightAnchor.constraint(equalToConstant: 24).isActive = true

        let hangTren = UIStackView(arrangedSubviews: [lbNgay, nhanCa])
        hangTren.axis = .horizontal
        hangTren.spacing = 8
        hangTren.alignment = .center

        let vach = UIView()
        vach.backgroundColor = mau.border
        vach.heightAnchor.constraint(equalToConstant: 0.8).isActive = true

        let nganMonAn = UIStackView()
        nganMonAn.axis = .vertical
        nganMonAn.spacing = 5

        func themDongMon(nhan: String, giaTri: String, mauNhan: UIColor) {
            let gt = giaTri.trimmingCharacters(in: .whitespacesAndNewlines)
            guard !gt.isEmpty else { return }
            let lb = UILabel()
            lb.numberOfLines = 0
            let attr = NSMutableAttributedString(
                string: "\(nhan): ",
                attributes: [
                    .font: UIFont.systemFont(ofSize: 13.5, weight: .semibold),
                    .foregroundColor: mauNhan
                ]
            )
            attr.append(NSAttributedString(
                string: gt,
                attributes: [
                    .font: UIFont.systemFont(ofSize: 13.5, weight: .regular),
                    .foregroundColor: mau.text
                ]
            ))
            lb.attributedText = attr
            nganMonAn.addArrangedSubview(lb)
        }

        themDongMon(nhan: "🍱 Trưa - Cải thiện", giaTri: muc.truaCaiThien, mauNhan: mau.primary)

        if !muc.td1MonChinh.isEmpty || !muc.td1MonPhu.isEmpty {
            let chiTietTD1: String
            if muc.td1MonPhu.isEmpty && muc.td1MonChinh.contains(";") {
                chiTietTD1 = muc.td1MonChinh
            } else {
                chiTietTD1 = [
                    muc.td1MonChinh.isEmpty ? nil : "Chính: \(muc.td1MonChinh)",
                    muc.td1MonPhu.isEmpty ? nil : "Phụ: \(muc.td1MonPhu)"
                ].compactMap { $0 }.joined(separator: "  •  ")
            }
            themDongMon(nhan: "🍛 Trưa - Thực đơn 1", giaTri: chiTietTD1, mauNhan: mau.primary)
        }

        if !muc.td2MonChinh.isEmpty || !muc.td2MonPhu.isEmpty {
            let chiTietTD2: String
            if muc.td2MonPhu.isEmpty && muc.td2MonChinh.contains(";") {
                chiTietTD2 = muc.td2MonChinh
            } else {
                chiTietTD2 = [
                    muc.td2MonChinh.isEmpty ? nil : "Chính: \(muc.td2MonChinh)",
                    muc.td2MonPhu.isEmpty ? nil : "Phụ: \(muc.td2MonPhu)"
                ].compactMap { $0 }.joined(separator: "  •  ")
            }
            themDongMon(nhan: "🍛 Trưa - Thực đơn 2", giaTri: chiTietTD2, mauNhan: UIColor(red: 0.05, green: 0.60, blue: 0.55, alpha: 1))
        }

        themDongMon(nhan: "🍲 Chiều/Tối (1 thực đơn)", giaTri: muc.chieuToi, mauNhan: UIColor(red: 0.90, green: 0.45, blue: 0.05, alpha: 1))
        themDongMon(nhan: "🍜 Ăn đêm (ca đêm)", giaTri: muc.anDem, mauNhan: UIColor(red: 0.42, green: 0.40, blue: 0.95, alpha: 1))
        themDongMon(nhan: "🥖 Sáng hôm sau", giaTri: muc.sangHomSau, mauNhan: mau.success)

        let gc = muc.ghiChu.trimmingCharacters(in: .whitespacesAndNewlines)
        if !gc.isEmpty {
            let lbGC = UILabel()
            lbGC.numberOfLines = 0
            lbGC.font = .italicSystemFont(ofSize: 12)
            lbGC.textColor = mau.subText
            lbGC.text = "📝 Ghi chú: \(gc)"
            nganMonAn.addArrangedSubview(lbGC)
        }

        let nganChinh = UIStackView(arrangedSubviews: [hangTren, vach, nganMonAn])
        nganChinh.axis = .vertical
        nganChinh.spacing = 7
        nganChinh.translatesAutoresizingMaskIntoConstraints = false
        the.addSubview(nganChinh)

        NSLayoutConstraint.activate([
            the.topAnchor.constraint(equalTo: cell.contentView.topAnchor, constant: 5),
            the.bottomAnchor.constraint(equalTo: cell.contentView.bottomAnchor, constant: -5),
            the.leadingAnchor.constraint(equalTo: cell.contentView.leadingAnchor, constant: 12),
            the.trailingAnchor.constraint(equalTo: cell.contentView.trailingAnchor, constant: -12),

            nganChinh.topAnchor.constraint(equalTo: the.topAnchor, constant: 10),
            nganChinh.bottomAnchor.constraint(equalTo: the.bottomAnchor, constant: -10),
            nganChinh.leadingAnchor.constraint(equalTo: the.leadingAnchor, constant: 12),
            nganChinh.trailingAnchor.constraint(equalTo: the.trailingAnchor, constant: -12)
        ])

        return cell
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        guard !danhSachHienThi.isEmpty, danhSachHienThi.indices.contains(indexPath.row) else { return }
        let muc = danhSachHienThi[indexPath.row]
        let modal = ManHinhChiTietThucDonNgay(muc: muc) { [weak self] in
            self?.capNhatGiaoDien()
        }
        let nav = UINavigationController(rootViewController: modal)
        present(nav, animated: true)
    }

    func tableView(
        _ tableView: UITableView,
        trailingSwipeActionsConfigurationForRowAt indexPath: IndexPath
    ) -> UISwipeActionsConfiguration? {
        guard !danhSachHienThi.isEmpty, danhSachHienThi.indices.contains(indexPath.row) else { return nil }
        let muc = danhSachHienThi[indexPath.row]

        let xoa = UIContextualAction(style: .destructive, title: "Xóa") { [weak self] _, _, completion in
            var td = KhoDuLieu.dungChung.duLieuThucDon
            td.danhSachNgay.removeAll { $0.id == muc.id }
            KhoDuLieu.dungChung.luuDuLieuThucDon(td)
            self?.capNhatGiaoDien()
            completion(true)
        }

        let baoThu = UIContextualAction(style: .normal, title: "🔔 Báo thử") { _, _, completion in
            TienIchLich.guiThongBaoThuThucDon(muc: muc)
            completion(true)
        }
        baoThu.backgroundColor = KhoDuLieu.dungChung.mauSac.primary

        return UISwipeActionsConfiguration(actions: [xoa, baoThu])
    }
}

// MARK: - 4. Màn Hình Xem & Chỉnh Sửa Chi Tiết Thực Đơn 1 Ngày (Chuẩn 11 cột)

final class ManHinhChiTietThucDonNgay: UIViewController {
    private let mucCu: MucThucDonNgay?
    private let khiLuu: () -> Void

    private let chonNgay = UIDatePicker()
    private let chonCa = UISegmentedControl(items: ["Ca Ngày ☀️", "Ca Đêm 🌙"])
    private let oTruaCaiThien = UITextField()
    private let oTD1MonChinh = UITextField()
    private let oTD1MonPhu = UITextField()
    private let oTD2MonChinh = UITextField()
    private let oTD2MonPhu = UITextField()
    private let oChieuToi = UITextView()
    private let oAnDem = UITextField()
    private let oSangHomSau = UITextField()
    private let oGhiChu = UITextField()

    init(muc: MucThucDonNgay?, khiLuu: @escaping () -> Void) {
        self.mucCu = muc
        self.khiLuu = khiLuu
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("Khong ho tro coder")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        let mau = KhoDuLieu.dungChung.mauSac
        view.backgroundColor = mau.card
        navigationItem.title = mucCu == nil ? "Thêm ngày thực đơn" : "Chi tiết thực đơn"

        navigationItem.leftBarButtonItem = UIBarButtonItem(title: "Đóng", style: .plain, target: self, action: #selector(dong))
        navigationItem.rightBarButtonItem = UIBarButtonItem(title: "Lưu", style: .done, target: self, action: #selector(luu))

        let cuon = UIScrollView()
        cuon.keyboardDismissMode = .interactive
        cuon.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(cuon)

        let ngan = UIStackView()
        ngan.axis = .vertical
        ngan.spacing = 10
        ngan.translatesAutoresizingMaskIntoConstraints = false
        cuon.addSubview(ngan)

        chonNgay.datePickerMode = .date
        chonNgay.preferredDatePickerStyle = .compact
        chonNgay.locale = Locale(identifier: "vi_VN")
        if let mucCu, let d = TienIchLich.docNgayThucDon(mucCu.ngayVaoCa) {
            chonNgay.date = d
        }

        let lbNgay = UILabel()
        lbNgay.text = "Ngày vào ca:"
        lbNgay.font = .systemFont(ofSize: 14, weight: .semibold)
        lbNgay.textColor = mau.text

        let hangNgay = UIStackView(arrangedSubviews: [lbNgay, chonNgay])
        hangNgay.distribution = .equalSpacing
        hangNgay.alignment = .center

        chonCa.selectedSegmentIndex = (mucCu?.laCaDem == true) ? 1 : 0

        [oTruaCaiThien, oTD1MonChinh, oTD1MonPhu, oTD2MonChinh, oTD2MonPhu, oAnDem, oSangHomSau, oGhiChu].forEach {
            $0.borderStyle = .roundedRect
            $0.backgroundColor = mau.iconBg
            $0.textColor = mau.text
            $0.font = .systemFont(ofSize: 14)
        }

        oTruaCaiThien.placeholder = "VD: Bánh canh chả tôm / Sữa tươi Ba Vì"
        oTruaCaiThien.text = mucCu?.truaCaiThien ?? ""

        oTD1MonChinh.placeholder = "VD: Bò nấu lagu"
        oTD1MonChinh.text = mucCu?.td1MonChinh ?? ""

        oTD1MonPhu.placeholder = "VD: Đậu khuôn chiên sốt cà"
        oTD1MonPhu.text = mucCu?.td1MonPhu ?? ""

        oTD2MonChinh.placeholder = "VD: Thịt kho trứng"
        oTD2MonChinh.text = mucCu?.td2MonChinh ?? ""

        oTD2MonPhu.placeholder = "VD: Đậu khuôn chiên sốt cà"
        oTD2MonPhu.text = mucCu?.td2MonPhu ?? ""

        oChieuToi.backgroundColor = mau.iconBg
        oChieuToi.textColor = mau.text
        oChieuToi.font = .systemFont(ofSize: 14)
        oChieuToi.layer.cornerRadius = 8
        oChieuToi.layer.borderWidth = 1
        oChieuToi.layer.borderColor = mau.border.cgColor
        oChieuToi.text = mucCu?.chieuToi ?? ""
        oChieuToi.heightAnchor.constraint(equalToConstant: 68).isActive = true

        oAnDem.placeholder = "VD: Hủ tiếu giò heo / Sữa tươi Vinamilk"
        oAnDem.text = mucCu?.anDem ?? ""

        oSangHomSau.placeholder = "VD: 10/11: Bánh mì cà ri gà / Sữa tươi Ba Vì"
        oSangHomSau.text = mucCu?.sangHomSau ?? ""

        oGhiChu.placeholder = "Ghi chú thêm (nếu có)..."
        oGhiChu.text = mucCu?.ghiChu ?? ""

        func taoMuc(_ tieuDe: String, _ viewCon: UIView) -> UIStackView {
            let lb = UILabel()
            lb.text = tieuDe
            lb.font = .systemFont(ofSize: 12.5, weight: .bold)
            lb.textColor = mau.subText
            let st = UIStackView(arrangedSubviews: [lb, viewCon])
            st.axis = .vertical
            st.spacing = 4
            return st
        }

        let nutBaoThu = UIButton(type: .system)
        var chBao = UIButton.Configuration.tinted()
        chBao.title = "🔔 Gửi thử thông báo cho ngày này"
        nutBaoThu.configuration = chBao
        nutBaoThu.addTarget(self, action: #selector(baoThuNgayNay), for: .touchUpInside)

        [
            hangNgay,
            chonCa,
            taoMuc("🍱 Trưa - Cải thiện:", oTruaCaiThien),
            taoMuc("🍛 TĐ1 - Món chính:", oTD1MonChinh),
            taoMuc("🥘 TĐ1 - Món phụ:", oTD1MonPhu),
            taoMuc("🍛 TĐ2 - Món chính:", oTD2MonChinh),
            taoMuc("🥘 TĐ2 - Món phụ:", oTD2MonPhu),
            taoMuc("🍲 Chiều/Tối (1 thực đơn):", oChieuToi),
            taoMuc("🍜 Ăn đêm (ca đêm):", oAnDem),
            taoMuc("🥖 Sáng hôm sau:", oSangHomSau),
            taoMuc("📝 Ghi chú:", oGhiChu),
            nutBaoThu
        ].forEach { ngan.addArrangedSubview($0) }

        NSLayoutConstraint.activate([
            cuon.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            cuon.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            cuon.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            cuon.trailingAnchor.constraint(equalTo: view.trailingAnchor),

            ngan.topAnchor.constraint(equalTo: cuon.contentLayoutGuide.topAnchor, constant: 14),
            ngan.bottomAnchor.constraint(equalTo: cuon.contentLayoutGuide.bottomAnchor, constant: -28),
            ngan.leadingAnchor.constraint(equalTo: cuon.frameLayoutGuide.leadingAnchor, constant: 16),
            ngan.trailingAnchor.constraint(equalTo: cuon.frameLayoutGuide.trailingAnchor, constant: -16)
        ])
    }

    private func taoMucHienTai() -> MucThucDonNgay {
        let ngayStr = TienIchLich.dinhDangNgayViet.string(from: chonNgay.date)
        let khoaStr = TienIchLich.dinhDangKhoaNgay.string(from: chonNgay.date)
        let caStr = chonCa.selectedSegmentIndex == 1 ? "Đêm" : "Ngày"
        return MucThucDonNgay(
            id: mucCu?.id ?? UUID().uuidString,
            ngayVaoCa: ngayStr,
            khoaNgay: khoaStr,
            ca: caStr,
            truaCaiThien: oTruaCaiThien.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? "",
            td1MonChinh: oTD1MonChinh.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? "",
            td1MonPhu: oTD1MonPhu.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? "",
            td2MonChinh: oTD2MonChinh.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? "",
            td2MonPhu: oTD2MonPhu.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? "",
            chieuToi: oChieuToi.text.trimmingCharacters(in: .whitespacesAndNewlines),
            anDem: oAnDem.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? "",
            sangHomSau: oSangHomSau.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? "",
            ghiChu: oGhiChu.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        )
    }

    @objc private func baoThuNgayNay() {
        let muc = taoMucHienTai()
        TienIchLich.guiThongBaoThuThucDon(muc: muc)
    }

    @objc private func dong() {
        dismiss(animated: true)
    }

    @objc private func luu() {
        view.endEditing(true)
        let moi = taoMucHienTai()
        var td = KhoDuLieu.dungChung.duLieuThucDon
        if let idx = td.danhSachNgay.firstIndex(where: { $0.id == moi.id }) {
            td.danhSachNgay[idx] = moi
        } else {
            td.danhSachNgay.append(moi)
        }
        KhoDuLieu.dungChung.luuDuLieuThucDon(td)
        dismiss(animated: true, completion: khiLuu)
    }
}
