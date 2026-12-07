class Leastproof < Formula
  desc "Local AWS IAM & Terraform least-privilege security auditor"
  homepage "https://leastproof.oriancy.com"
  url "https://github.com/sebastienborne42/leastproof/archive/e001f71602380c4d0c1af9f9ecf863f8dd6534ae.tar.gz"
  version "1.0.0"
  sha256 "a401a763d601f910a6bef51eaaa7bfd07df4b950ce61b495e0496c272848e492"
  license "MIT"
  head "https://github.com/sebastienborne42/leastproof.git", branch: "main"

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
