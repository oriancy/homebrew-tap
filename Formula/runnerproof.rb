class Runnerproof < Formula
  desc "Local GitHub Actions supply-chain auditor, IOC scanner & SHA auto-pinner"
  homepage "https://runnerproof.oriancy.com"
  url "https://github.com/sebastienborne42/runnerproof/archive/991e739252cb1067d84150a1a665b0327a48937b.tar.gz"
  version "1.0.0"
  sha256 "93ef72cbbbc0039392ca7b5625d2d922ebb65edac2dfb202987d85236039caae"
  license "MIT"
  head "https://github.com/sebastienborne42/runnerproof.git", branch: "main"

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
