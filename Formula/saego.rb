class Saego < Formula
  desc "macOS runtime for AI agents"
  homepage "https://www.npmjs.com/package/@saego/cli"
  url "https://registry.npmjs.org/@saego/cli/-/cli-0.0.1.tgz"
  sha256 "5c6596071259b08bb5406c066adb85e1a287a62cf684d191f6c5331beda2f697"
  license "MIT"

  depends_on :macos
  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match "saego", shell_output("#{bin}/saego")
  end
end
