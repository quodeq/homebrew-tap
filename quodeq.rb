class Quodeq < Formula
  include Language::Python::Virtualenv

  desc "AI-powered source code quality evaluation platform"
  homepage "https://github.com/quodeq/quodeq"
  url "https://files.pythonhosted.org/packages/ed/b6/0fcd6a63fdf8d28107d6398cfee4f20dbd5b3ac1eef53c6bbd9ca30b9407/quodeq-1.17.0.tar.gz"
  sha256 "946eb29b022493cd65ffec61f91237e51e5ff5bf5bb9cb7952ca1b1e7f4bf612"
  license "MIT"

  depends_on "python@3.12"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "quodeq", shell_output("#{bin}/quodeq --help 2>&1", 2)
  end
end
