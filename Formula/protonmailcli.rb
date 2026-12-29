class Protonmailcli < Formula
  desc 'Proton Mail Bridge CLI for terminal workflows'
  homepage 'https://github.com/agisilaos/protonmailcli'
  license 'MIT'
  version '0.5.0'

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/agisilaos/protonmailcli/releases/download/v0.5.0/protonmailcli_0.5.0_darwin_arm64.tar.gz'
      sha256 '374f32041485991b1036b0484b76e4dc94f942c7ce1e3c7df98e0f89a47c6e92'
    else
      url 'https://github.com/agisilaos/protonmailcli/releases/download/v0.5.0/protonmailcli_0.5.0_darwin_amd64.tar.gz'
      sha256 'b0231fc0bf8c106abcac0d86b3dff96c662166e40031eee86244d7ae9db07214'
    end
  end

  def install
    bin.install 'protonmailcli'
  end

  test do
    assert_match version.to_s, shell_output("\"#{bin}/protonmailcli\" " + '--version')
  end
end
