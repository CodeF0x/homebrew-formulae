class Ffzap < Formula
  desc "A multithreaded CLI for digital media processing using ffmpeg. If ffmpeg can do it, ffzap can do it - as many files in parallel as your system can handle."
  homepage "https://github.com/CodeF0x/ffzap"
  version "1.1.3"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/CodeF0x/ffzap/releases/download/all-1.1.3/ffzap-macos-aarch64.tar.gz"
      sha256 "4295d30f0d41de6455becdc252de58abbff01c372519d8ac34305f6ef5cc90d9"
    elsif Hardware::CPU.intel?
      url "https://github.com/CodeF0x/ffzap/releases/download/all-1.1.3/ffzap-macos-x86_64.tar.gz"
      sha256 "312f9a4970aa35fe3f0e8c226192f7b15207952abf357125f554aa5efe7db826"
    end
  end

  on_linux do
    url "https://github.com/CodeF0x/ffzap/releases/download/all-1.1.3/ffzap-linux-x86_64.tar.gz"
    sha256 "8f4aaba5a81c670b0dd2b8b71b81eef554102a1685f3fa042a39b75a88912365"
  end

  def install
    bin.install "ffzap"
  end

  test do
    assert_match "ffzap_core #{version}", shell_output("#{bin}/ffzap --version")
  end
end
