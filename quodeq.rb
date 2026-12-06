class Quodeq < Formula
  include Language::Python::Virtualenv

  desc "AI-powered source code quality evaluation platform"
  homepage "https://github.com/quodeq/quodeq"
  url "https://files.pythonhosted.org/packages/1d/dd/9e5dcbed0f6c1cf4886b59bb698e7e380bc5d09a35712a7785933b833541/quodeq-1.17.1.tar.gz"
  sha256 "685c38c34cbd5e24c66f6d8f927f70de89b8692d50ee49c989df9787d37ffd05"
  license "MIT"

  depends_on "python@3.12"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "quodeq", shell_output("#{bin}/quodeq --help 2>&1", 2)
  end
end
