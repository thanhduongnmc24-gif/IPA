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
    private var hostingController: UIHostingController<TimeMarkTabRootView>?

    override func viewDidLoad() {
        super.viewDidLoad()
        navigationItem.title = "TimeMark"
        view.backgroundColor = .white

        let host = UIHostingController(rootView: TimeMarkTabRootView())
        addChild(host)
        host.view.backgroundColor = .white
        host.view.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(host.view)

        NSLayoutConstraint.activate([
            host.view.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            host.view.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            host.view.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            host.view.trailingAnchor.constraint(equalTo: view.trailingAnchor)
        ])

        host.didMove(toParent: self)
        hostingController = host
    }
}
