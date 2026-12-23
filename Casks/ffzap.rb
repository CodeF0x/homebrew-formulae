cask "ffzap" do
  arch arm: "aarch64", intel: "x64"

  version "1.1.3"
  sha256 arm:   "6430faf9c333625c1dc14b76edbfa30d535e39dcb278371c1dd19c586eb97c66",
         intel: "641a19bdd318afe31c2b7680124b3149da04e8caba35a24690af5fa59243eb86"

  url "https://github.com/CodeF0x/ffzap/releases/download/all-1.1.3/ffzap_1.1.3_#{arch}.dmg"
  name "ffzap"
  desc "Multithreaded GUI for digital media processing using ffmpeg"
  homepage "https://github.com/CodeF0x/ffzap"

  depends_on macos: ">= :catalina"

  app "ffzap.app"
end
