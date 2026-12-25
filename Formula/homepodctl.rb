class Homepodctl < Formula
  desc 'macOS CLI for Apple Music + HomePod control'
  homepage 'https://github.com/agisilaos/homepodctl'
  license 'MIT'
  version '0.4.0'

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/agisilaos/homepodctl/releases/download/v0.4.0/homepodctl_0.4.0_darwin_arm64.tar.gz'
      sha256 'e808eb8d6f373067e5c0c5084ea633f20597587607e897e31800938b7da8455e'
    else
      url 'https://github.com/agisilaos/homepodctl/releases/download/v0.4.0/homepodctl_0.4.0_darwin_amd64.tar.gz'
      sha256 'f8102a8ca199d350c2123b49b3ffce5116f8733cabcd9496a51e794095347943'
    end
  end

  def install
    bin.install 'homepodctl'
  end

  test do
    assert_match version.to_s, shell_output("\"#{bin}/homepodctl\" " + 'version')
  end
end
