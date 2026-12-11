class Runnerproof < Formula
  desc "Local GitHub Actions supply-chain auditor, IOC scanner & SHA auto-pinner"
  homepage "https://runnerproof.oriancy.com"
  url "https://registry.npmjs.org/runnerproof/-/runnerproof-1.1.1.tgz"
  version "1.1.1"
  sha256 "b64e8768a0c19b40389709de60d4bdf63c979e38b3f48fe9d2febae36cd536d4"
  license "MIT"
  head "https://github.com/oriancy/runnerproof.git", branch: "main"

  depends_on "node"

  def install
    libexec.install "dist/cli.js"
    (bin/"runnerproof").write <<~SH
      #!/bin/sh
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/cli.js" "$@"
    SH
    chmod 0755, bin/"runnerproof"
    bin.install_symlink bin/"runnerproof" => "runnerproof-cli"
  end

  test do
    assert_match "RunnerProof CLI v#{version}", shell_output("#{bin}/runnerproof --help")
    assert_match version.to_s, shell_output("#{bin}/runnerproof --version")
  end
end
