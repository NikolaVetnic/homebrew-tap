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
    rebuild 2
    manifest_sha256 "fcdb4da34750203765d99218b7cb0985beafec3e801480230fd96248e8d0b5dc"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "7d7795d98c42bc0a4b09623754d899425d9e497a50b22577321417ad5e435977"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "0c7088bd0981cd75a678af9758dc0c68665fd424f3a08f3bc409be9a57b045e7"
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
