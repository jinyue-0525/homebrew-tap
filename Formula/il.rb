class Il < Formula
  desc "Local multilingual code intelligence for coding agents"
  homepage "https://github.com/jinyue-0525/il"
  version "0.2.0"
  license "Apache-2.0"

  on_arm do
    url "https://github.com/jinyue-0525/il/releases/download/v0.2.0/il-darwin-arm64.tar.gz"
    sha256 "12b7b0b70dea9c30f3fee0c6381ab5c6da09f5a5314375bac1ad6bf55e0f3ac4"
  end

  on_intel do
    url "https://github.com/jinyue-0525/il/releases/download/v0.2.0/il-darwin-x64.tar.gz"
    sha256 "60ae7ac71234bacfc88c3d5e582bd8072c61bbeedac909d169695d272dc6a022"
  end

  depends_on :macos

  def install
    bin.install "il"
  end

  def post_install
    system bin/"il", "setup", "--server", "brew"
  end
end
