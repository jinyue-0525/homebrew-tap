class Il < Formula
  desc "Local multilingual code intelligence for coding agents"
  homepage "https://github.com/jinyue-0525/il"
  version "0.3.0"
  license "Apache-2.0"

  on_arm do
    url "https://github.com/jinyue-0525/il/releases/download/v0.3.0/il-darwin-arm64.tar.gz"
    sha256 "fcdf4a7b03c3e24841866ec63a53067c61fc5329576bd7f7aa47091d392a62aa"
  end

  on_intel do
    url "https://github.com/jinyue-0525/il/releases/download/v0.3.0/il-darwin-x64.tar.gz"
    sha256 "0e70b192fb786d056467c5aa94443cb0a142ac691b26180bed75b854c9f948c3"
  end

  depends_on :macos

  def install
    bin.install "il"
  end

  def post_install
    system bin/"il", "setup", "--server", "brew"
  end
end
