class Quodeq < Formula
  include Language::Python::Virtualenv

  desc "AI-powered source code quality evaluation platform"
  homepage "https://github.com/quodeq/quodeq"
  url "https://files.pythonhosted.org/packages/7f/2a/83c377adda4a6fa308a72657d11d667a902ee8f0325e07940400f01d6bdb/quodeq-1.17.2.tar.gz"
  sha256 "e9698ea218d6132fd87e28a02440b5613503cac4e88d12ca6d8506a43ba37a77"
  license "MIT"

  depends_on "python@3.12"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "quodeq", shell_output("#{bin}/quodeq --help 2>&1", 2)
  end
end
