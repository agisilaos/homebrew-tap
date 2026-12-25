class TodoistCli < Formula
  desc 'Agentic CLI for Todoist'
  homepage 'https://github.com/agisilaos/todoist-cli'
  license 'MIT'
  version '0.10.2'

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/agisilaos/todoist-cli/releases/download/v0.10.2/todoist-cli_0.10.2_darwin_arm64.tar.gz'
      sha256 '54eb345a4c3d7ecbf316dcd531d7d445352cd53ed34dc07c8d653ecdf8811ccf'
    else
      url 'https://github.com/agisilaos/todoist-cli/releases/download/v0.10.2/todoist-cli_0.10.2_darwin_amd64.tar.gz'
      sha256 'bb0259cdf0d03a645842207d2492f449e646fd51ddfbe4256464aba82a5179ba'
    end
  end

  def install
    bin.install 'todoist'
  end

  test do
    assert_match version.to_s, shell_output("\"#{bin}/todoist\" " + '--version')
  end
end
