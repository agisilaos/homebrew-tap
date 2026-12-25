class Protonmailcli < Formula
  desc 'Proton Mail Bridge CLI for terminal workflows'
  homepage 'https://github.com/agisilaos/protonmailcli'
  license 'MIT'
  version '0.3.1'

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/agisilaos/protonmailcli/releases/download/v0.3.1/protonmailcli_0.3.1_darwin_arm64.tar.gz'
      sha256 'e8734430a38cf5ce5a614b388b9ce5d751ebdf6c01fd8073f3be75fc88f17d31'
    else
      url 'https://github.com/agisilaos/protonmailcli/releases/download/v0.3.1/protonmailcli_0.3.1_darwin_amd64.tar.gz'
      sha256 '4546898f65ceb2e9e44b69ed5808bc83b4f2c2bd8fc9ba7f692c01e289acf527'
    end
  end

  def install
    bin.install 'protonmailcli'
  end

  test do
    assert_match version.to_s, shell_output("\"#{bin}/protonmailcli\" " + '--version')
  end
end
