cask "stillfound" do
  version "1.26.1"
  sha256 "262e3e5c39b0c3b26d87cbd19e9e72b8e97d5c2531668e82c4a36f23740576f8"

  url "https://github.com/stillfound/releases/releases/download/v#{version}/stillfound-desktop-#{version}-macos-arm64.pkg"
  name "Stillfound"
  desc "Search across your computer, external drives and NAS"
  homepage "https://www.stillfound.work/"

  depends_on arch: :arm64
  depends_on macos: :ventura

  pkg "stillfound-desktop-#{version}-macos-arm64.pkg"

  uninstall pkgutil: "com.nexus-vault.desktop",
            delete:  "/Applications/Stillfound.app"
end
