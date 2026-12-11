# Homebrew cask for DeTars. Published in the tap repo rrmars/homebrew-tap as
# Casks/detars.rb, so users run: brew install --cask rrmars/tap/detars
# The release pipeline bumps `version` and `sha256` (the DMG's sha256 from the
# stable manifest) on every release; the URL goes through get.detars.xyz.
cask "detars" do
  version "1.2.5"
  sha256 "b6712e50dc65fc4bf7b55827c4bb7a24f294ba33edb7ed0431f4636b0cab9f49"

  url "https://get.detars.xyz/mac/#{version}"
  name "DeTars"
  desc "Personal desktop AI agent that works on your own computer"
  homepage "https://detars.xyz/"

  livecheck do
    url "https://get.detars.xyz/manifest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "DeTars.app"

  zap trash: [
    "~/Library/Application Support/DeTars",
    "~/Library/Caches/DeTars",
    "~/Library/Preferences/law.momoclaw.desktop.plist",
    "~/Library/Saved Application State/law.momoclaw.desktop.savedState",
  ]
end
