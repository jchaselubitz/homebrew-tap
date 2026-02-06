class Overskill < Formula
  desc "Manage reusable AI skills across repositories and agents"
  homepage "https://github.com/jchaselubitz/overskill-cli"
  url "https://registry.npmjs.org/overskill/-/overskill-1.0.0.tgz"
  sha256 "1462b93c949af70b901193a86bbb2af413dbccfd4257d7e51d64609b7c54cd70"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/skill --version")
  end
end
