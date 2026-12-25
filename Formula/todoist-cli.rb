class TodoistCli < Formula
  desc 'Agentic CLI for Todoist'
  homepage 'https://github.com/agisilaos/todoist-cli'
  license 'MIT'
  version '0.10.1'

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/agisilaos/todoist-cli/releases/download/v0.10.1/todoist-cli_0.10.1_darwin_arm64.tar.gz'
      sha256 'f6ac3939aff607f8474c54ee2e01c91da79534637c42a854b4b3c3b39a9b7612'
    else
      url 'https://github.com/agisilaos/todoist-cli/releases/download/v0.10.1/todoist-cli_0.10.1_darwin_amd64.tar.gz'
      sha256 'c3d9882340d8d1596c25c00bceded094bbfef3c23d6933247d6083b97584f316'
    end
  end

  def install
    bin.install 'todoist'
  end

  test do
    assert_match version.to_s, shell_output("\"#{bin}/todoist\" " + '--version')
  end
end
