class Tessera < Formula
  desc "Command-line access to Tessera services for humans and agents"
  homepage "https://github.com/tesserahq/tessera-cli"
  version "0.1.0-beta.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/tesserahq/tessera-cli/releases/download/v0.1.0-beta.1/tessera_0.1.0-beta.1_darwin_arm64.tar.gz"
      sha256 "ac87d22d060750cdf573ea559a8b43d6c52b81ef0692c17cc5660c09e5c73b98"
    else
      url "https://github.com/tesserahq/tessera-cli/releases/download/v0.1.0-beta.1/tessera_0.1.0-beta.1_darwin_amd64.tar.gz"
      sha256 "adbadf79b8bff96b4876c7aee393c311e8cc831adee722ff7914e51ed19faf8c"
    end
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/tesserahq/tessera-cli/releases/download/v0.1.0-beta.1/tessera_0.1.0-beta.1_linux_arm64.tar.gz"
      sha256 "700613605d5f5cfe302b9e71056f6dfb973d8852db3d8a1de7f08c3ef3f4354a"
    else
      url "https://github.com/tesserahq/tessera-cli/releases/download/v0.1.0-beta.1/tessera_0.1.0-beta.1_linux_amd64.tar.gz"
      sha256 "8a4fec3f3a2758a63c32f383364383c55b5c353545ec7cb6154261bca2ae7cb0"
    end
  end

  def install
    bin.install "tessera"
    pkgshare.install "skills"
    doc.install "README.md"
  end

  test do
    version = JSON.parse(shell_output("#{bin}/tessera version --agent"))
    assert version.fetch("ok")
    assert_equal self.version.to_s, version.fetch("data").fetch("version")
    help = JSON.parse(shell_output("#{bin}/tessera custos roles list --help --agent"))
    assert_equal "global", help.fetch("data").fetch("scope")
  end
end
