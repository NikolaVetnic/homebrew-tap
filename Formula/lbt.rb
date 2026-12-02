class Lbt < Formula
  include Language::Python::Virtualenv

  desc "Norwegian/English translator CLI backed by a local LibreTranslate container"
  homepage "https://github.com/NikolaVetnic/libretranslate-cli"
  url "https://github.com/NikolaVetnic/libretranslate-cli/archive/refs/tags/v0.2.1.tar.gz"
  sha256 "60d1509cb84bbb7e51a43417ad54b5c7852f0f38df7773bfdce44ea4659696dc"
  license "MIT"
  head "https://github.com/NikolaVetnic/libretranslate-cli.git", branch: "main"

  bottle do
    root_url "https://ghcr.io/v2/nikolavetnic/tap"
    rebuild 1
    manifest_sha256 "49bedac8c9ad28601e960b8f9f3317d8148c34214f023abc93cb0b2e49fbc191"
    sha256 cellar: :any_skip_relocation, arm64_tahoe: "dbde560287877b5648fea988ac3b2ccdab737ee7a8b336338c561ce55bf05509"
  end

  # Bottles are built on pull requests and published with the "brew pr-pull"
  # workflow (see the README), so installing needs no local build or Xcode.
  # Built for macOS 15 Sequoia and macOS 26 Tahoe on Apple silicon.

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
