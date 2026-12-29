class Homepodctl < Formula
  desc 'macOS CLI for Apple Music + HomePod control'
  homepage 'https://github.com/agisilaos/homepodctl'
  license 'MIT'
  version '0.5.0'

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/agisilaos/homepodctl/releases/download/v0.5.0/homepodctl_0.5.0_darwin_arm64.tar.gz'
      sha256 'e1a3b2e219485f94c8c331054fa41148777841d0a3aef7ba9d457464244106b8'
    else
      url 'https://github.com/agisilaos/homepodctl/releases/download/v0.5.0/homepodctl_0.5.0_darwin_amd64.tar.gz'
      sha256 '690230f21f9c62a0d007321ffbfbd61b17ba0135761248543fdf2b2b680054f2'
    end
  end

  def install
    bin.install 'homepodctl'
  end

  test do
    assert_match version.to_s, shell_output("\"#{bin}/homepodctl\" " + 'version')
  end
end
