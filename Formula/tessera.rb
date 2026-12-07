class Tessera < Formula
  desc "Command-line access to Tessera services for humans and agents"
  homepage "https://github.com/tesserahq/tessera-cli"
  version "0.1.0-beta.4"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/tesserahq/tessera-cli/releases/download/v0.1.0-beta.4/tessera_0.1.0-beta.4_darwin_arm64.tar.gz"
      sha256 "f00e3c2e2f3acf77267d169e3b43fa48aef2dac41208a43b20cf15752e5cef79"
    else
      url "https://github.com/tesserahq/tessera-cli/releases/download/v0.1.0-beta.4/tessera_0.1.0-beta.4_darwin_amd64.tar.gz"
      sha256 "9e694c33fc284de0da33bdae6ae5fa0625a070358d838fbb655e29d493f33ec6"
    end
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/tesserahq/tessera-cli/releases/download/v0.1.0-beta.4/tessera_0.1.0-beta.4_linux_arm64.tar.gz"
      sha256 "9dacabe0e1decab2e4f9b8f72d7476c7a7903f761e42823f1937f2c6a3693ae4"
    else
      url "https://github.com/tesserahq/tessera-cli/releases/download/v0.1.0-beta.4/tessera_0.1.0-beta.4_linux_amd64.tar.gz"
      sha256 "f3f0ff43db01fe3511a1500661c6ae95acb3e844c29d81d7e34fb7bc7f9b0360"
    end
  end

  def install
    bin.install "tessera"
    pkgshare.install "skills"
    doc.install "README.md"
  end

  def caveats
    <<~EOS
      Install or refresh the bundled agent skill after each upgrade:
        tessera skills install --target claude
        tessera skills install --target codex
      Check what is installed with: tessera skills status
    EOS
  end

  test do
    version = JSON.parse(shell_output("#{bin}/tessera version --agent"))
    assert version.fetch("ok")
    assert_equal self.version.to_s, version.fetch("data").fetch("version")
    help = JSON.parse(shell_output("#{bin}/tessera custos roles list --help --agent"))
    assert_equal "global", help.fetch("data").fetch("scope")
  end
end
