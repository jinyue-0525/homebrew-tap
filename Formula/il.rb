class Il < Formula
  desc "Local Java and Kotlin code intelligence for coding agents"
  homepage "https://github.com/jinyue-0525/il"
  version "0.1.0"
  license "Apache-2.0"

  on_arm do
    url "https://github.com/jinyue-0525/il/releases/download/v0.1.0/il-darwin-arm64.tar.gz"
    sha256 "0e38a9e8311cf20aa188556e5304952e43debc50c17ae7dd97494705db3b1a80"
  end

  on_intel do
    url "https://github.com/jinyue-0525/il/releases/download/v0.1.0/il-darwin-x64.tar.gz"
    sha256 "16e8df3def8d88b18815e8db49aecf3a9b7f323d08104935dc4f58c041e122ce"
  end

  depends_on :macos
  depends_on "node@24"

  def install
    libexec.install Dir["*"]
    (bin/"il").write_env_script libexec/"bin/il",
      PATH: "#{Formula["node@24"].opt_bin}:$PATH",
      IL_INSTALL_METHOD: "brew"
  end

  def caveats
    "Run il doctor to provision the language servers and the Codex and Claude Code skills."
  end
end
