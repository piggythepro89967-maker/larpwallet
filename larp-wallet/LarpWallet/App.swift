import SwiftUI
import WebKit

@main struct LarpWalletApp: App {
    var body: some Scene { WindowGroup { ContentView().preferredColorScheme(.dark) } }
}

struct Release: Decodable { let tag_name: String; let html_url: String }

final class Store: ObservableObject {
    private let cache = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0].appendingPathComponent("wallet.html")
    let pageURL: URL
    init() {
        pageURL = FileManager.default.fileExists(atPath: cache.path) ? cache : Bundle.main.url(forResource: "wallet", withExtension: "html")!
    }
    /// Downloads the latest page from GitHub; it is used on the next launch.
    func refresh() async {
        guard let url = URL(string: Config.pageURL),
              let (data, resp) = try? await URLSession.shared.data(from: url),
              (resp as? HTTPURLResponse)?.statusCode == 200, data.count > 1000 else { return }
        try? data.write(to: cache, options: .atomic)
    }
    /// Returns the latest GitHub release if it is newer than this build.
    func newerRelease() async -> Release? {
        guard let url = URL(string: Config.latestReleaseURL),
              let (data, _) = try? await URLSession.shared.data(from: url),
              let rel = try? JSONDecoder().decode(Release.self, from: data) else { return nil }
        let cur = Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "0"
        func parts(_ v: String) -> [Int] { v.trimmingCharacters(in: CharacterSet(charactersIn: "vV")).split(separator: ".").map { Int($0) ?? 0 } }
        let a = parts(rel.tag_name), b = parts(cur)
        for i in 0..<max(a.count, b.count) {
            let x = i < a.count ? a[i] : 0, y = i < b.count ? b[i] : 0
            if x != y { return x > y ? rel : nil }
        }
        return nil
    }
}

struct WebView: UIViewRepresentable {
    let url: URL
    func makeUIView(context: Context) -> WKWebView {
        let cfg = WKWebViewConfiguration()
        cfg.allowsInlineMediaPlayback = true
        cfg.mediaTypesRequiringUserActionForPlayback = []
        let w = WKWebView(frame: .zero, configuration: cfg)
        w.isOpaque = false; w.backgroundColor = .black; w.scrollView.backgroundColor = .black
        w.scrollView.contentInsetAdjustmentBehavior = .never
        w.loadFileURL(url, allowingReadAccessTo: url.deletingLastPathComponent())
        return w
    }
    func updateUIView(_ uiView: WKWebView, context: Context) {}
}

struct ContentView: View {
    @StateObject private var store = Store()
    @State private var update: Release?
    var body: some View {
        ZStack { Color.black.ignoresSafeArea(); WebView(url: store.pageURL).ignoresSafeArea() }
            .task { await store.refresh(); update = await store.newerRelease() }
            .alert("Update available", isPresented: Binding(get: { update != nil }, set: { if !$0 { update = nil } })) {
                Button("Open release") { if let u = update, let url = URL(string: u.html_url) { UIApplication.shared.open(url) } }
                Button("Later", role: .cancel) {}
            } message: { Text("Version \(update?.tag_name ?? "") is on GitHub.") }
    }
}
