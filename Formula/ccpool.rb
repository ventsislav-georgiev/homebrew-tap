class Ccpool < Formula
  include Language::Python::Shebang

  desc "Run Claude Code across a pool of accounts, rotating on rate limits"
  homepage "https://github.com/ventsislav-georgiev/ccpool"
  url "https://github.com/ventsislav-georgiev/ccpool/archive/refs/tags/v1.10.0.tar.gz"
  sha256 "ca7f952b52eaa91ac33a128704131d3998f9da76c2ded39ca6920b81168c0f1c"
  license "MIT"

  depends_on "python@3.13"

  def install
    libexec.install "ccpool.py", "ccpool_proxy.py", "ccpool_watch.py",
                    "agentpool.py", "pool_capacity.py", "pool_cli.py", "pool_codex.py"
    rewrite_shebang detected_python_shebang, libexec/"ccpool.py"
    bin.install_symlink libexec/"ccpool.py" => "ccpool"
  end

  test do
    assert_match "rotating on rate limits", shell_output("#{bin}/ccpool --help")
    ENV["HOME"] = testpath
    assert_match "\"providers\"", shell_output("#{bin}/ccpool pool status")
  end
end
