class Pocketcastsctl < Formula
  desc "macOS CLI for Pocket Casts Web Player control"
  homepage "https://github.com/agisilaos/pocketcastsctl"
  license "MIT"
  version "0.2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/agisilaos/pocketcastsctl/releases/download/v0.2.0/pocketcastsctl_0.2.0_darwin_arm64.tar.gz"
      sha256 "b400a9a35697360530f789c0b49de73dbc6660282606eb673669d0fefa052821"
    else
      url "https://github.com/agisilaos/pocketcastsctl/releases/download/v0.2.0/pocketcastsctl_0.2.0_darwin_amd64.tar.gz"
      sha256 "f9ad96c96597c4157f33e67620fdf7e86f02b790f48b286ee5226d517be079ce"
    end
  end

  def install
    bin.install "pocketcastsctl"
  end

  test do
    shell_output("#{bin}/pocketcastsctl version")
  end
end
