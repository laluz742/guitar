import SwiftUI
import WebKit
import UIKit

struct FretboardWebView: UIViewRepresentable {
    func makeCoordinator() -> Coordinator {
        Coordinator()
    }

    func makeUIView(context: Context) -> WKWebView {
        let config = WKWebViewConfiguration()
        config.allowsInlineMediaPlayback = true
        config.mediaTypesRequiringUserActionForPlayback = []
        config.defaultWebpagePreferences.allowsContentJavaScript = true
        config.userContentController.add(context.coordinator, name: "haptic")

        let webView = WKWebView(frame: .zero, configuration: config)
        let obsidian = UIColor(red: 11.0 / 255.0, green: 12.0 / 255.0, blue: 16.0 / 255.0, alpha: 1.0)
        webView.isOpaque = false
        webView.backgroundColor = obsidian
        webView.scrollView.backgroundColor = obsidian
        webView.scrollView.contentInsetAdjustmentBehavior = .never
        webView.scrollView.bounces = true
        webView.scrollView.showsHorizontalScrollIndicator = false
        webView.allowsBackForwardNavigationGestures = false

        if let url = Bundle.main.url(forResource: "index", withExtension: "html") {
            webView.loadFileURL(url, allowingReadAccessTo: url.deletingLastPathComponent())
        }

        return webView
    }

    func updateUIView(_ uiView: WKWebView, context: Context) {}

    static func dismantleUIView(_ uiView: WKWebView, coordinator: Coordinator) {
        uiView.configuration.userContentController.removeScriptMessageHandler(forName: "haptic")
    }

    final class Coordinator: NSObject, WKScriptMessageHandler {
        private let lightFeedback = UIImpactFeedbackGenerator(style: .light)
        private let mediumFeedback = UIImpactFeedbackGenerator(style: .medium)

        override init() {
            super.init()
            lightFeedback.prepare()
        }

        func userContentController(_ userContentController: WKUserContentController, didReceive message: WKScriptMessage) {
            guard message.name == "haptic" else { return }
            let style = (message.body as? String) ?? "light"
            DispatchQueue.main.async {
                if style == "medium" {
                    self.mediumFeedback.impactOccurred()
                } else {
                    self.lightFeedback.impactOccurred()
                }
            }
        }
    }
}
