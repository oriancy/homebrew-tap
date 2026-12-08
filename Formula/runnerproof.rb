class Runnerproof < Formula
  desc "Local GitHub Actions supply-chain auditor, IOC scanner & SHA auto-pinner"
  homepage "https://runnerproof.oriancy.com"
  url "https://github.com/oriancy/runnerproof/archive/refs/tags/v1.1.0.tar.gz"
  version "1.1.0"
  sha256 "f4f1f5e3fd4f0972cf6ba0979b46917487b25f064fab59195644fe79aaef59d6"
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
