enum Config {
    static let owner = "YOUR_GITHUB_USERNAME"   // <- change
    static let repo = "larp-wallet"             // <- change if you named it differently
    static let branch = "main"
    static var pageURL: String { "https://raw.githubusercontent.com/\(owner)/\(repo)/\(branch)/web/wallet.html" }
    static var latestReleaseURL: String { "https://api.github.com/repos/\(owner)/\(repo)/releases/latest" }
}
