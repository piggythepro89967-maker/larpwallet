[README.md](https://github.com/user-attachments/files/35647646/README.md)
# Larp Wallet
1. Create a GitHub repo named `larp-wallet` and upload everything in this folder.
2. Edit `LarpWallet/Config.swift` (owner/repo) and `source.template.json` (replace YOUR_GITHUB_USERNAME).
3. Icon: open `icon-maker.html` in a browser, pick an image, download it, and upload it as `icon/icon.png`.
4. Release: Releases > Draft a new release > new tag `v1.0.0` > Publish (or `git tag v1.0.0 && git push --tags`).
5. Actions builds the unsigned `LarpWallet.ipa`, attaches it to the release and updates `source.json`.
6. Sideload: add `https://raw.githubusercontent.com/YOUR_GITHUB_USERNAME/larp-wallet/main/source.json` as a source in AltStore/SideStore, or download the .ipa and open it in Sideloadly.
Edit `web/wallet.html` and push: the app downloads the new page on its next launch. A newer release tag shows an update alert.
