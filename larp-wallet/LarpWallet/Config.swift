enum Config {
    static let owner = "piggythepro89967-maker"
    static let repo = "larpwallet"
    static let branch = "main"

    static var pageURL: String {
        "https://raw.githubusercontent.com/\(owner)/\(repo)/\(branch)/larp-wallet/web/wallet.html"
    }

    static var latestReleaseURL: String {
        "https://api.github.com/repos/\(owner)/\(repo)/releases/latest"
    }
}
