import SwiftUI
import WebKit
struct ContentView: View { var body: some View { WebView().ignoresSafeArea() } }
struct WebView: UIViewRepresentable {
  func makeUIView(context: Context) -> WKWebView {
    let w = WKWebView()
    w.scrollView.isScrollEnabled = false
    if let u = Bundle.main.url(forResource: "index", withExtension: "html") { w.loadFileURL(u, allowingReadAccessTo: u.deletingLastPathComponent()) }
    return w
  }
  func updateUIView(_ uiView: WKWebView, context: Context) {}
}
