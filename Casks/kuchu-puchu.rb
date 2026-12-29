# Homebrew cask (published in the tap https://github.com/cafinated/homebrew-kuchupuchu as Casks/kuchu-puchu.rb).
# People run: brew tap cafinated/kuchupuchu && brew trust cafinated/kuchupuchu && brew install --cask kuchu-puchu
cask "kuchu-puchu" do
  version "0.22.1"
  sha256 "448e9e42c011551144a2ffd6542fae44190f3e0ae5a93127d91a50f1f3583707"

  url "https://kuchupuchu.me/Kuchu-Puchu-Mac-#{version}.dmg"
  name "Kuchu Puchu"
  desc "Little companions that wave, hug and send sparks from your friends"
  homepage "https://kuchupuchu.me/"

  livecheck do
    url "https://kuchupuchu.me/updates.json"
    strategy :json do |json|
      json["platforms"]["macos"]["version"]
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Kuchu Puchu.app"

  zap trash: [
    "~/Library/Application Support/com.kuchupuchu.native.studio",
    "~/Library/Caches/com.kuchupuchu.native.studio",
    "~/Library/Preferences/com.kuchupuchu.native.studio.plist",
  ]
end
