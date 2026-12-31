class Pocketcastsctl < Formula
  desc 'macOS CLI for Pocket Casts Web Player control'
  homepage 'https://github.com/agisilaos/pocketcastsctl'
  license 'MIT'
  version '0.7.0'

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/agisilaos/pocketcastsctl/releases/download/v0.7.0/pocketcastsctl_0.7.0_darwin_arm64.tar.gz'
      sha256 '9c260fe5253cf3c8cf70d89564609c4fc13f1854dcbe10e66d76f983a2785c75'
    else
      url 'https://github.com/agisilaos/pocketcastsctl/releases/download/v0.7.0/pocketcastsctl_0.7.0_darwin_amd64.tar.gz'
      sha256 '34ddbb7b67ddeb4499f3acc65c6f741797b8716fb8f0d8c5d496485c2a751924'
    end
  end

  def install
    bin.install 'pocketcastsctl'
  end

  test do
    assert_match version.to_s, shell_output("\"#{bin}/pocketcastsctl\" " + 'version')
  end
end
