class Pocketcastsctl < Formula
  desc 'macOS CLI for Pocket Casts Web Player control'
  homepage 'https://github.com/agisilaos/pocketcastsctl'
  license 'MIT'
  version '0.3.0'

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/agisilaos/pocketcastsctl/releases/download/v0.3.0/pocketcastsctl_0.3.0_darwin_arm64.tar.gz'
      sha256 '957aca61bf5236352bba8ddb59207e38a6e998b9c303fe6e14a6b803ac8e14a2'
    else
      url 'https://github.com/agisilaos/pocketcastsctl/releases/download/v0.3.0/pocketcastsctl_0.3.0_darwin_amd64.tar.gz'
      sha256 '8f04c8063676fc3c38414c3db507ea52aefb4b1d72b58c324c6abc510b4a3d8c'
    end
  end

  def install
    bin.install 'pocketcastsctl'
  end

  test do
    assert_match version.to_s, shell_output("\"#{bin}/pocketcastsctl\" " + 'version')
  end
end
