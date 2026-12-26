class Pocketcastsctl < Formula
  desc 'macOS CLI for Pocket Casts Web Player control'
  homepage 'https://github.com/agisilaos/pocketcastsctl'
  license 'MIT'
  version '0.4.0'

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/agisilaos/pocketcastsctl/releases/download/v0.4.0/pocketcastsctl_0.4.0_darwin_arm64.tar.gz'
      sha256 '741d73a1377cd44696b34a55472fccdb098cb7a0c25d0441fc0c4178125e7d12'
    else
      url 'https://github.com/agisilaos/pocketcastsctl/releases/download/v0.4.0/pocketcastsctl_0.4.0_darwin_amd64.tar.gz'
      sha256 'a0b16de93bf592497ab0ae7f3ee8037ccce83fb46f4fbced4e157ae14bb927bf'
    end
  end

  def install
    bin.install 'pocketcastsctl'
  end

  test do
    assert_match version.to_s, shell_output("\"#{bin}/pocketcastsctl\" " + 'version')
  end
end
