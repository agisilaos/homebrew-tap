class Pocketcastsctl < Formula
  desc 'macOS CLI for Pocket Casts Web Player control'
  homepage 'https://github.com/agisilaos/pocketcastsctl'
  license 'MIT'
  version '0.6.0'

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/agisilaos/pocketcastsctl/releases/download/v0.6.0/pocketcastsctl_0.6.0_darwin_arm64.tar.gz'
      sha256 '815ddf5c85182f4e2cce51c8a3925a449472ed14cd9965578eace0bce733f8f0'
    else
      url 'https://github.com/agisilaos/pocketcastsctl/releases/download/v0.6.0/pocketcastsctl_0.6.0_darwin_amd64.tar.gz'
      sha256 '5917042daee3695209a81c8fb55c983083985c38dc15d341ba88d6206e8b0afb'
    end
  end

  def install
    bin.install 'pocketcastsctl'
  end

  test do
    assert_match version.to_s, shell_output("\"#{bin}/pocketcastsctl\" " + 'version')
  end
end
