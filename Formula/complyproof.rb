class Complyproof < Formula
  desc "Local EU AI Act, DORA & CycloneDX 1.5 AI-BOM compliance scanner"
  homepage "https://complyproof.oriancy.com"
  url "https://registry.npmjs.org/complyproof/-/complyproof-1.1.1.tgz"
  version "1.1.1"
  sha256 "acea9426b8e33ce19938b0db5627baaef041aa0d4a9fdb1ae6131711f31821af"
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
