class Tessera < Formula
  desc "Command-line access to Tessera services for humans and agents"
  homepage "https://github.com/tesserahq/tessera-cli"
  version "0.1.0-beta.2"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/tesserahq/tessera-cli/releases/download/v0.1.0-beta.2/tessera_0.1.0-beta.2_darwin_arm64.tar.gz"
      sha256 "612595c1b4c474c80ea30c31e5f0e5b54e7c6c445455b67fd81fa399821d643b"
    else
      url "https://github.com/tesserahq/tessera-cli/releases/download/v0.1.0-beta.2/tessera_0.1.0-beta.2_darwin_amd64.tar.gz"
      sha256 "e34f332836ccdcfb413ba593e21c3b9e270c9c167638388b6b044b0a790a8353"
    end
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/tesserahq/tessera-cli/releases/download/v0.1.0-beta.2/tessera_0.1.0-beta.2_linux_arm64.tar.gz"
      sha256 "dcde089bc67e993facbd518fe4244306c9f18875bd509c5fd520f94130f1f2e5"
    else
      url "https://github.com/tesserahq/tessera-cli/releases/download/v0.1.0-beta.2/tessera_0.1.0-beta.2_linux_amd64.tar.gz"
      sha256 "c4ac6f3b55ab85f1e0e558dbea12f0f1beda79388b148c01b8962e86d37280ac"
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
