class Ffzap < Formula
  desc "A multithreaded CLI for digital media processing using ffmpeg. If ffmpeg can do it, ffzap can do it - as many files in parallel as your system can handle."
  homepage "https://github.com/CodeF0x/ffzap"
  version "1.1.2"
  revision 1

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/CodeF0x/ffzap/releases/download/all-1.1.3/ffzap-macos-aarch64.tar.gz"
      sha256 "09d664a93330bffd86a03ea244d8ee03e079af5cbdecdd3fc6a891aae8ce3873"
    elsif Hardware::CPU.intel?
      url "https://github.com/CodeF0x/ffzap/releases/download/all-1.1.3/ffzap-macos-x86_64.tar.gz"
      sha256 "40f96ae4226b0f8582c63f5c923ecb426b71ed3c4802f4aad58ad9715380c25a"
    end
  end

  on_linux do
    url "https://github.com/CodeF0x/ffzap/releases/download/all-1.1.3/ffzap-linux-x86_64.tar.gz"
    sha256 "7b37517001a9e24e488b2ff86d64a1e98c582408a834e09e7673f7862b4bacea"
  end

  def install
    bin.install "ffzap"
  end

  test do
    assert_match "ffzap_core #{version}", shell_output("#{bin}/ffzap --version")
  end
end
