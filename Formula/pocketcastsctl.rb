class Pocketcastsctl < Formula
  desc 'macOS CLI for Pocket Casts Web Player control'
  homepage 'https://github.com/agisilaos/pocketcastsctl'
  license 'MIT'
  version '0.5.0'

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/agisilaos/pocketcastsctl/releases/download/v0.5.0/pocketcastsctl_0.5.0_darwin_arm64.tar.gz'
      sha256 '30febadb1ec1ed926f5817187673b42e45ac5a996d28c7d48166f512518faea3'
    else
      url 'https://github.com/agisilaos/pocketcastsctl/releases/download/v0.5.0/pocketcastsctl_0.5.0_darwin_amd64.tar.gz'
      sha256 '244162f6c9aa4a3a37ab45a636849ab4c5012e1f8d788d09a27b334c7bb08a23'
    end
  end

  def install
    bin.install 'pocketcastsctl'
  end

  test do
    assert_match version.to_s, shell_output("\"#{bin}/pocketcastsctl\" " + 'version')
  end
end
