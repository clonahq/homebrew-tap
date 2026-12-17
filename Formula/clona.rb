class Clona < Formula
  desc "Hardware-isolated Linux sandboxes, snapshots and forks from the shell"
  homepage "https://clonahq.com"
  version "0.1.0"

  on_macos do
    on_arm do
      url "https://github.com/clonahq/clona-cli/releases/download/v0.1.0/clona-darwin-arm64.tar.gz"
      sha256 "502b8704c6ca309d23ab20979ba107a30b12c6bd1bddf7c2fe1a76a6cb08ea65"
    end
    on_intel do
      url "https://github.com/clonahq/clona-cli/releases/download/v0.1.0/clona-darwin-amd64.tar.gz"
      sha256 "6ebeb8c4e835c60869a536c6505fc16e4be7ea4d1dacba15ae3cad095faaa7fc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/clonahq/clona-cli/releases/download/v0.1.0/clona-linux-arm64.tar.gz"
      sha256 "9db8c9f89b2eb80b51fdaaceb90f713e738cc9166d36ca58b50dece6d8a899e1"
    end
    on_intel do
      url "https://github.com/clonahq/clona-cli/releases/download/v0.1.0/clona-linux-amd64.tar.gz"
      sha256 "044950ef4946a21b542142248095b3388e5c2aeec1150566f435d36373c48b6e"
    end
  end

  def install
    bin.install "clona"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clona --version")
  end
end
