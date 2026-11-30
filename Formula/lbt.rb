class Lbt < Formula
  include Language::Python::Virtualenv

  desc "Norwegian/English translator CLI backed by a local LibreTranslate container"
  homepage "https://github.com/NikolaVetnic/libretranslate-cli"
  url "https://github.com/NikolaVetnic/libretranslate-cli/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "17b5d537dc39090bfd753f90d186f3250ffdff61db15f5908813de80f9ae8c86"
  license "MIT"
  head "https://github.com/NikolaVetnic/libretranslate-cli.git", branch: "main"

  depends_on "python@3.14"

  def install
    # No PyPI dependencies, so there are no resource blocks.
    virtualenv_install_with_resources
  end

  def caveats
    <<~EOS
      lbt runs LibreTranslate in Docker, so Docker must be installed and running
      (Docker Desktop, OrbStack or Colima). The first start downloads ~1 GB.

      Optional settings go in ~/.config/lbt/.env. For a template, see:
        https://github.com/NikolaVetnic/libretranslate-cli/blob/main/.env.example

      lbtc (grammar check) needs the Claude Code CLI (`claude`) on your PATH.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lbt --version")
    assert_match "usage", shell_output("#{bin}/lbtn --help")
    # The bundled compose file must ship with the package.
    system libexec/"bin/python", "-c", "from lbt import server; server.find_compose_file()"
  end
end
