class Stackguard < Formula
  desc "Local zero-telemetry security linter for MCP, n8n, Docker & Caddy/Traefik"
  homepage "https://stackguard.oriancy.com"
  url "https://registry.npmjs.org/@oriancy/stackguard/-/stackguard-0.3.3.tgz"
  version "0.3.3"
  sha256 "3a4ae139f2beb7da0febc8927ee4d914837280c2bb122d1744f0e3f57961bff3"
  license "MIT"
  head "https://github.com/oriancy/stackguard.git", branch: "main"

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
