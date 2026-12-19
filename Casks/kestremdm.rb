cask "kestremdm" do
  arch arm: "aarch64", intel: "x64"

  version "0.2.0"
  sha256 arm:   "3949ee2186dbe7345cb1bdfe3a87b4382ba4f96f2f23d6171a2590cb1e391e42",
         intel: "20c5efb55544509bce7e7a2cb6645aaf1484a8b494c9bf2849bc9c14f58f6a39"

  url "https://github.com/lightcode4/kestremdm/releases/download/v#{version}/KestremDM_#{version}_#{arch}.dmg"
  name "KestremDM"
  desc "Cross-platform download manager with segmented, resumable, verified transfers"
  homepage "https://lightcode4.github.io/kestremdm/"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "KestremDM.app"

  zap trash: [
    "~/Library/Application Support/kestremdm",
    "~/Library/Caches/dev.kestremdm.desktop",
  ]
end
