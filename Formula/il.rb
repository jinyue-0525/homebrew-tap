class Il < Formula
  desc "Local Java and Kotlin code intelligence for coding agents"
  homepage "https://github.com/jinyue-0525/il"
  version "0.1.0"
  license "Apache-2.0"

  on_arm do
    url "https://github.com/jinyue-0525/il/releases/download/v0.1.0/il-darwin-arm64.tar.gz"
    sha256 "0e38a9e8311cf20aa188556e5304952e43debc50c17ae7dd97494705db3b1a80"

    resource "node" do
      url "https://nodejs.org/dist/v24.24.0/node-v24.24.0-darwin-arm64.tar.gz"
      sha256 "a729e07b7a04780eaf657544ab0a6d6c25a64a06f835cbc4caf50d9fe4126e14"
    end
  end

  on_intel do
    url "https://github.com/jinyue-0525/il/releases/download/v0.1.0/il-darwin-x64.tar.gz"
    sha256 "16e8df3def8d88b18815e8db49aecf3a9b7f323d08104935dc4f58c041e122ce"

    resource "node" do
      url "https://nodejs.org/dist/v24.24.0/node-v24.24.0-darwin-x64.tar.gz"
      sha256 "584e8ea7a28ae61bd74d550c23883026b6febf7c0def35588a0ff62128875272"
    end
  end

  depends_on :macos

  def install
    libexec.install Dir["*"]
    # Homebrew rewrites Mach-O install names, which must fit the original header.
    arch = Hardware::CPU.arm? ? "ARM64" : "X64"
    %w[java kotlin].each do |language|
      grammar = libexec/"node_modules/@ast-grep/lang-#{language}"
      (libexec/language).install grammar/"prebuilds/prebuild-macOS-#{arch}/parser.so"
      rm_r grammar/"prebuilds"
      grammar.install_symlink libexec/language/"parser.so"
    end
    resource("node").stage do
      (libexec/"runtime").install "bin/node", "LICENSE"
    end
    (bin/"il").write_env_script libexec/"bin/il",
      PATH: "#{libexec}/runtime:$PATH",
      IL_INSTALL_METHOD: "brew"
  end

  def caveats
    "Run il doctor to provision the language servers and the Codex and Claude Code skills."
  end
end
