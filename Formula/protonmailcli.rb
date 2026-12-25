class Protonmailcli < Formula
  desc 'Proton Mail Bridge CLI for terminal workflows'
  homepage 'https://github.com/agisilaos/protonmailcli'
  license 'MIT'
  version '0.4.0'

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/agisilaos/protonmailcli/releases/download/v0.4.0/protonmailcli_0.4.0_darwin_arm64.tar.gz'
      sha256 '618b2f4c7d1b15c542cdc18a854b34dac51be15bc1bf57db02a77764b878aeff'
    else
      url 'https://github.com/agisilaos/protonmailcli/releases/download/v0.4.0/protonmailcli_0.4.0_darwin_amd64.tar.gz'
      sha256 'f0ae784971933d69b7c24b29945708fd16721f61fad8008ac2c1078275a8407c'
    end
  end

  def install
    bin.install 'protonmailcli'
  end

  test do
    assert_match version.to_s, shell_output("\"#{bin}/protonmailcli\" " + '--version')
  end
end
