class Stackguard < Formula
  desc "Local zero-telemetry security linter for MCP, n8n, Docker & Caddy/Traefik"
  homepage "https://stackguard.oriancy.com"
  url "https://github.com/sebastienborne42/stackguard/archive/340663ab49bb148ede7a3f0aa0dbe9aa17f8f113.tar.gz"
  version "0.2.1"
  sha256 "bcb6457d9667909e4e3cd896ea7f8ae6907b5075a388abad27c22bcf72e20d3d"
  license "MIT"
  head "https://github.com/sebastienborne42/stackguard.git", branch: "main"

  depends_on "node"

  def install
    libexec.install "dist/cli.js"
    (bin/"stackguard").write <<~SH
      #!/bin/sh
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/cli.js" "$@"
    SH
    chmod 0755, bin/"stackguard"
    bin.install_symlink bin/"stackguard" => "stackguard-cli"
  end

  test do
    assert_match "StackGuard CLI v#{version}", shell_output("#{bin}/stackguard --help")
    assert_match version.to_s, shell_output("#{bin}/stackguard --version")
  end
end
