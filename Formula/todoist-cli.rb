class TodoistCli < Formula
  desc 'Agentic CLI for Todoist'
  homepage 'https://github.com/agisilaos/todoist-cli'
  license 'MIT'
  version '0.11.0'

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/agisilaos/todoist-cli/releases/download/v0.11.0/todoist-cli_0.11.0_darwin_arm64.tar.gz'
      sha256 '817514338ace82943972aa3980b03176ac64833cc639e8607e798f3905ec7fe6'
    else
      url 'https://github.com/agisilaos/todoist-cli/releases/download/v0.11.0/todoist-cli_0.11.0_darwin_amd64.tar.gz'
      sha256 '23eadff0c3718b4353c92dc1bdf751f8c29b19479651d4a80f0853c44c224088'
    end
  end

  def install
    bin.install 'todoist'
  end

  test do
    assert_match version.to_s, shell_output("\"#{bin}/todoist\" " + '--version')
  end
end
