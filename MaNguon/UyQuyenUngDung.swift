import UIKit
import UserNotifications

@main
final class UyQuyenUngDung: UIResponder, UIApplicationDelegate, UNUserNotificationCenterDelegate {
    var cuaSo: UIWindow?

    func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]? = nil
    ) -> Bool {
        UNUserNotificationCenter.current().delegate = self

        NotificationCenter.default.addObserver(
            self,
            selector: #selector(khiUngDungTamDungHoacThoat),
            name: UIApplication.didEnterBackgroundNotification,
            object: nil
        )
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(khiUngDungTamDungHoacThoat),
            name: UIApplication.willTerminateNotification,
            object: nil
        )
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(khiUngDungQuayLai),
            name: UIApplication.willEnterForegroundNotification,
            object: nil
        )

        // Hiển thị giao diện ngay lập tức, không chặn luồng chính bởi thông báo hay đọc tệp nặng
        let w = UIWindow(frame: UIScreen.main.bounds)
        let manHinhGoc = ManHinhGocTabBar()
        w.rootViewController = manHinhGoc
        w.overrideUserInterfaceStyle = KhoDuLieu.dungChung.caiDat.giaoDienToi ? .dark : .light
        w.tintColor = KhoDuLieu.dungChung.mauSac.primary
        w.makeKeyAndVisible()
        cuaSo = w

        // Chạy các tác vụ nền (thông báo & đồng bộ) sau khi dữ liệu cục bộ đã nạp xong và màn hình đã hiển thị
        KhoDuLieu.dungChung.khiNapXongLanDau {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) {
                TienIchLich.xinQuyenThongBao()
                TienIchLich.capNhatTatCaThongBaoLich()
                TienIchLich.capNhatTatCaThongBaoThucDon()
                TienIchLich.capNhatTatCaThongBaoLenhSX()
                TienIchLich.capNhatTatCaThongBaoSuKienNam()
                DichVuSupabase.dungChung.tuDongKhoiPhucGhiChuNeuCan()
            }
        }

        return true
    }

    @objc private func khiUngDungTamDungHoacThoat() {
        KhoDuLieu.dungChung.sapXepTatCaBangXuongCanAZ(dongBoSupabase: false)
    }

    @objc private func khiUngDungQuayLai() {
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            TienIchLich.capNhatTatCaThongBaoSuKienNam()
        }
    }

    func userNotificationCenter(
        _ center: UNUserNotificationCenter,
        willPresent notification: UNNotification,
        withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions) -> Void
    ) {
        completionHandler([.banner, .sound])
    }
}
