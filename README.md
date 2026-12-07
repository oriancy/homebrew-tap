# Oriancy Homebrew Tap (`sebastienborne42/homebrew-tap`)

Official Homebrew tap for the **Oriancy DevSecOps Quartet** — 100% local, zero-telemetry, 0-upload security & compliance CLIs for macOS and Linux.

## Quick Install

```bash
# Add the Oriancy tap once
brew tap sebastienborne42/tap

# Install any tool individually
brew install sebastienborne42/tap/stackguard
brew install sebastienborne42/tap/complyproof
brew install sebastienborne42/tap/runnerproof
brew install sebastienborne42/tap/leastproof
```

Or install all four tools in one command:

```bash
brew install \
  sebastienborne42/tap/stackguard \
  sebastienborne42/tap/complyproof \
  sebastienborne42/tap/runnerproof \
  sebastienborne42/tap/leastproof
```

## Available Formulae

| Formula | Version | What It Audits (100% Local · 0-Upload) | Homepage |
|---|---|---|---|
| `stackguard` | `0.2.1` | MCP configs (`mcp.json`), n8n workflows, Docker Compose, Caddy & Traefik (72 rules) | [stackguard.oriancy.com](https://stackguard.oriancy.com) |
| `complyproof` | `1.0.0` | EU AI Act (Art. 50 / Digital Omnibus 2026), DORA ICT & CycloneDX 1.5 AI-BOM (55+ AI SDKs) | [complyproof.oriancy.com](https://complyproof.oriancy.com) |
| `runnerproof` | `1.0.0` | GitHub Actions supply-chain security, IOC retro-scanner & SHA auto-pinner (32 rules) | [runnerproof.oriancy.com](https://runnerproof.oriancy.com) |
| `leastproof` | `1.0.0` | AWS IAM JSON & Terraform (`*.tf`) least-privilege & escalation paths (36 rules) | [leastproof.oriancy.com](https://leastproof.oriancy.com) |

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
