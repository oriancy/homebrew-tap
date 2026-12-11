class Leastproof < Formula
  desc "Local AWS IAM & Terraform least-privilege security auditor"
  homepage "https://leastproof.oriancy.com"
  url "https://registry.npmjs.org/leastproof/-/leastproof-1.1.1.tgz"
  version "1.1.1"
  sha256 "764e05b070d119399cf54bd274f2a23ad192457609a4e9c61b1301b41357e71f"
  license "MIT"
  head "https://github.com/oriancy/leastproof.git", branch: "main"

  depends_on "node"

  def install
    libexec.install "dist/cli.js"
    (bin/"leastproof").write <<~SH
      #!/bin/sh
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/cli.js" "$@"
    SH
    chmod 0755, bin/"leastproof"
    bin.install_symlink bin/"leastproof" => "leastproof-cli"
  end

  test do
    assert_match "LeastProof CLI v#{version}", shell_output("#{bin}/leastproof --help")
  end
end
