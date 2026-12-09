class GhDashboard < Formula
  desc "Terminal dashboard for GitHub pull requests and issues across multiple hosts"
  homepage "https://github.com/rjayasinghe/gh-dashboard"
  url "https://github.com/rjayasinghe/gh-dashboard/archive/refs/tags/v2.0.0.tar.gz"
  sha256 "387c086f17ec6cfbf7e51d292080502032c3709e8fb5d0cdb065a2bbd8d31bd6"
  license "Apache-2.0"
  head "https://github.com/rjayasinghe/gh-dashboard.git", branch: "main"

  depends_on "rust" => :build
  depends_on "gh"

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gh-dashboard --version")
    assert_match "default", shell_output("#{bin}/gh-dashboard --list-themes")
  end
end
