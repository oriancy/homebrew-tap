class Complyproof < Formula
  desc "Local EU AI Act, DORA & CycloneDX 1.5 AI-BOM compliance scanner"
  homepage "https://complyproof.oriancy.com"
  url "https://github.com/sebastienborne42/complyproof/archive/d721a29f599f6edef9e57361ed6fe73166985740.tar.gz"
  version "1.0.0"
  sha256 "ef613897b6eadab4e4ca91838c0347b6c3eab58f36e64b28d1bad9a82958a336"
  license "MIT"
  head "https://github.com/sebastienborne42/complyproof.git", branch: "main"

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
