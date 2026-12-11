# Oriancy Homebrew Tap (`oriancy/homebrew-tap`)

Official Homebrew tap for the **Oriancy DevSecOps Quartet** — 100% local, zero-telemetry, 0-upload security & compliance CLIs for macOS and Linux.

## Quick Install

```bash
# Add the Oriancy tap once
brew tap oriancy/tap

# Install any tool individually
brew install oriancy/tap/stackguard
brew install oriancy/tap/complyproof
brew install oriancy/tap/runnerproof
brew install oriancy/tap/leastproof
```

Or install all four tools in one command:

```bash
brew install \
  oriancy/tap/stackguard \
  oriancy/tap/complyproof \
  oriancy/tap/runnerproof \
  oriancy/tap/leastproof
```

## Available Formulae

| Formula | Version | What It Audits (100% Local · 0-Upload) | Homepage |
|---|---|---|---|
| `stackguard` | `0.3.2` | MCP configs (`mcp.json`), n8n workflows, Docker Compose, Caddy & Traefik (74 rules) | [stackguard.oriancy.com](https://stackguard.oriancy.com) |
| `complyproof` | `1.1.1` | EU AI Act (Art. 50 / Digital Omnibus 2026), DORA ICT & CycloneDX 1.5 AI-BOM (55+ AI SDKs) | [complyproof.oriancy.com](https://complyproof.oriancy.com) |
| `runnerproof` | `1.1.1` | GitHub Actions supply-chain security, IOC retro-scanner & SHA auto-pinner (32 rules) | [runnerproof.oriancy.com](https://runnerproof.oriancy.com) |
| `leastproof` | `1.1.1` | AWS IAM JSON & Terraform (`*.tf`) least-privilege & escalation paths (36 rules) | [leastproof.oriancy.com](https://leastproof.oriancy.com) |

Each formula installs both the short binary name (e.g. `stackguard`) and the `-cli` alias (e.g. `stackguard-cli`).

## Pro & Team Auditor Packs (Polar.sh)

All four CLIs are MIT-licensed with free local scanning. Pro / Team licenses unlock SARIF 2.1.0, SOC 2 / ISO 27001 / DORA / EU CRA Markdown & CSV Auditor Packs, SHA-256 manifests, and auto-fix workflows:

- **Oriancy DevSecOps Quartet — Solo Bundle ($139)**: [Buy on Polar.sh](https://buy.polar.sh/polar_cl_xiP6MgTNEa7FvtiUf53Vh8FB3UvMM1QYjR0mH0VbT6Y)
- **Oriancy DevSecOps Quartet — Team Bundle ($249)**: [Buy on Polar.sh](https://buy.polar.sh/polar_cl_hnJpkutnVnBghDVEi8mMHl9kWItLkTCf6kN440UiWh1)
- **Studio & Docs**: [https://oriancy.com](https://oriancy.com)

## Updating

```bash
brew update
brew upgrade stackguard complyproof runnerproof leastproof
```

## License

MIT — see [LICENSE](LICENSE).
