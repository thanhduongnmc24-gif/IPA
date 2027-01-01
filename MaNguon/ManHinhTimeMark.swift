import UIKit
import SwiftUI

private struct TimeMarkTabRootView: View {
    @StateObject private var store = WatermarkStore()

    var body: some View {
        ContentView()
            .environmentObject(store)
            .preferredColorScheme(.light)
    }
}

final class ManHinhTimeMark: UIViewController {
    private let boChuyenCheDo = UISegmentedControl(items: ["📷 Camera", "📝 Báo cáo"])
    private let khungCamera = UIView()
    private let khungBaoCao = UIView()

    private var hostingCamera: UIHostingController<TimeMarkTabRootView>?
    private var manHinhBaoCao: ManHinhBaoCao?

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = KhoDuLieu.dungChung.mauSac.bg

        boChuyenCheDo.selectedSegmentIndex = 0
        boChuyenCheDo.addTarget(self, action: #selector(khiDoiCheDo), for: .valueChanged)
        boChuyenCheDo.sizeToFit()
        navigationItem.titleView = boChuyenCheDo
        navigationItem.title = "TimeMark"

        khungCamera.translatesAutoresizingMaskIntoConstraints = false
        khungBaoCao.translatesAutoresizingMaskIntoConstraints = false
        khungBaoCao.isHidden = true
        view.addSubview(khungCamera)
        view.addSubview(khungBaoCao)

        NSLayoutConstraint.activate([
            khungCamera.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            khungCamera.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            khungCamera.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            khungCamera.trailingAnchor.constraint(equalTo: view.trailingAnchor),

            khungBaoCao.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            khungBaoCao.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            khungBaoCao.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            khungBaoCao.trailingAnchor.constraint(equalTo: view.trailingAnchor)
        ])

        ganCamera()
        ganBaoCao()
    }

    private func ganCamera() {
        let host = UIHostingController(rootView: TimeMarkTabRootView())
        addChild(host)
        host.view.backgroundColor = .white
        host.view.translatesAutoresizingMaskIntoConstraints = false
        khungCamera.addSubview(host.view)

        NSLayoutConstraint.activate([
            host.view.topAnchor.constraint(equalTo: khungCamera.topAnchor),
            host.view.bottomAnchor.constraint(equalTo: khungCamera.bottomAnchor),
            host.view.leadingAnchor.constraint(equalTo: khungCamera.leadingAnchor),
            host.view.trailingAnchor.constraint(equalTo: khungCamera.trailingAnchor)
        ])

        host.didMove(toParent: self)
        hostingCamera = host
    }

    private func ganBaoCao() {
        let bc = ManHinhBaoCao()
        addChild(bc)
        bc.view.translatesAutoresizingMaskIntoConstraints = false
        khungBaoCao.addSubview(bc.view)

        NSLayoutConstraint.activate([
            bc.view.topAnchor.constraint(equalTo: khungBaoCao.topAnchor),
            bc.view.bottomAnchor.constraint(equalTo: khungBaoCao.bottomAnchor),
            bc.view.leadingAnchor.constraint(equalTo: khungBaoCao.leadingAnchor),
            bc.view.trailingAnchor.constraint(equalTo: khungBaoCao.trailingAnchor)
        ])

        bc.didMove(toParent: self)
        manHinhBaoCao = bc
    }

    @objc private func khiDoiCheDo() {
        view.endEditing(true)
        let laBaoCao = (boChuyenCheDo.selectedSegmentIndex == 1)
        khungCamera.isHidden = laBaoCao
        khungBaoCao.isHidden = !laBaoCao
        if laBaoCao {
            manHinhBaoCao?.viewWillAppear(false)
            navigationItem.rightBarButtonItem = UIBarButtonItem(
                image: UIImage(systemName: "keyboard.chevron.compact.down"),
                style: .plain,
                target: self,
                action: #selector(anBanPhim)
            )
        } else {
            manHinhBaoCao?.viewWillDisappear(false)
            navigationItem.rightBarButtonItem = nil
        }
    }

    @objc private func anBanPhim() {
        view.endEditing(true)
    }
}
