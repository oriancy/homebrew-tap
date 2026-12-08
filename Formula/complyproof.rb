class Complyproof < Formula
  desc "Local EU AI Act, DORA & CycloneDX 1.5 AI-BOM compliance scanner"
  homepage "https://complyproof.oriancy.com"
  url "https://github.com/oriancy/complyproof/archive/refs/tags/v1.1.0.tar.gz"
  version "1.1.0"
  sha256 "08b6a5ae0b0fd537116f09efd9462644eda4c0cdbaa3153a286f800f58f5bbba"
  license "MIT"
  head "https://github.com/oriancy/complyproof.git", branch: "main"

  depends_on "node"

  def install
    libexec.install "dist/cli.js"
    (bin/"complyproof").write <<~SH
      #!/bin/sh
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/cli.js" "$@"
    SH
    chmod 0755, bin/"complyproof"
    bin.install_symlink bin/"complyproof" => "complyproof-cli"
  end

  test do
    assert_match "ComplyProof CLI v#{version}", shell_output("#{bin}/complyproof --help")
  end
end
