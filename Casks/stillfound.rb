cask "stillfound" do
  version "1.26.1"

  on_arm do
    sha256 "262e3e5c39b0c3b26d87cbd19e9e72b8e97d5c2531668e82c4a36f23740576f8"

    url "https://github.com/stillfound/releases/releases/download/v#{version}/stillfound-desktop-#{version}-macos-arm64.pkg"
  end
  on_intel do
    sha256 "0941389a109d560d833c5a7d37a07233a6bf602a429bd9d9682293167b476bf0"

    url "https://github.com/stillfound/releases/releases/download/v#{version}/stillfound-desktop-#{version}-macos-x64.pkg"
  end

  name "Stillfound"
  desc "Search across your computer, external drives and NAS"
  homepage "https://www.stillfound.work/"

  depends_on macos: :ventura

  on_arm do
    pkg "stillfound-desktop-#{version}-macos-arm64.pkg"
  end
  on_intel do
    pkg "stillfound-desktop-#{version}-macos-x64.pkg"
  end

  uninstall pkgutil: "com.nexus-vault.desktop",
            delete:  "/Applications/Stillfound.app"
end
