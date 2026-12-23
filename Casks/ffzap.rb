cask "ffzap" do
  arch arm: "aarch64", intel: "x64"

  version "1.1.3"
  sha256 arm:   "c659a3eea650b1f8c9ea5468c7f455ab716f4cb882da920dfb133f50e4d90159",
         intel: "7d49967ce56b5cc4918b31ed4eaf552921d31045bc9568c5f1132853a47c6633"

  url "https://github.com/CodeF0x/ffzap/releases/download/all-1.1.3/ffzap_1.1.3_#{arch}.dmg"
  name "ffzap"
  desc "Multithreaded GUI for digital media processing using ffmpeg"
  homepage "https://github.com/CodeF0x/ffzap"

  depends_on macos: ">= :catalina"

  app "ffzap.app"
end
