class Protonmailcli < Formula
  desc 'Proton Mail Bridge CLI for terminal workflows'
  homepage 'https://github.com/agisilaos/protonmailcli'
  license 'MIT'
  version '0.3.0'

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/agisilaos/protonmailcli/releases/download/v0.3.0/protonmailcli_0.3.0_darwin_arm64.tar.gz'
      sha256 'e08bbcf1c8bb8f100f985d19dbff8e88fa7a0accdc47bc06603c411ebf366638'
    else
      url 'https://github.com/agisilaos/protonmailcli/releases/download/v0.3.0/protonmailcli_0.3.0_darwin_amd64.tar.gz'
      sha256 'ec05fb7e4098a44b4dc23695b029c04aedc6fa5f51ee76069556abcc9f6d574d'
    end
  end

  def install
    bin.install 'protonmailcli'
  end

  test do
    assert_match version.to_s, shell_output("\"#{bin}/protonmailcli\" " + '--version')
  end
end
