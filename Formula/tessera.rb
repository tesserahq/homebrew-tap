class Tessera < Formula
  desc "Command-line access to Tessera services for humans and agents"
  homepage "https://github.com/tesserahq/tessera-cli"
  version "0.1.0-beta.3"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/tesserahq/tessera-cli/releases/download/v0.1.0-beta.3/tessera_0.1.0-beta.3_darwin_arm64.tar.gz"
      sha256 "3237f4814165f3feb92930936d564d68a22af87eb1108c0e166513907e438f4f"
    else
      url "https://github.com/tesserahq/tessera-cli/releases/download/v0.1.0-beta.3/tessera_0.1.0-beta.3_darwin_amd64.tar.gz"
      sha256 "a0d6ab8f3b0df17e81c181fc01f48c5cf9aac76b43e72b75884b5b8bb7009925"
    end
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/tesserahq/tessera-cli/releases/download/v0.1.0-beta.3/tessera_0.1.0-beta.3_linux_arm64.tar.gz"
      sha256 "cb9dfddd226a0d9d42590887003c73a067e4f41c6cfce641dc9fa7f58a2e4a6c"
    else
      url "https://github.com/tesserahq/tessera-cli/releases/download/v0.1.0-beta.3/tessera_0.1.0-beta.3_linux_amd64.tar.gz"
      sha256 "9d79ec8e8d4ce6dee951bd68026e4ee8d5d21472edfcd5d125dea660c4346728"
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
