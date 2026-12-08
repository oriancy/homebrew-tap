class Leastproof < Formula
  desc "Local AWS IAM & Terraform least-privilege security auditor"
  homepage "https://leastproof.oriancy.com"
  url "https://github.com/oriancy/leastproof/archive/refs/tags/v1.1.0.tar.gz"
  version "1.1.0"
  sha256 "7707543cff1640126ff35aa3382124f42cf13807b1389f6c190b684fbad48dcd"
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
