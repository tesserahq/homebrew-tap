# Tessera Homebrew tap

Install prebuilt Tessera CLI binaries on macOS or Linux:

```sh
brew install tesserahq/tap/tessera
tessera version --agent
tessera --help --agent
```

The initial `0.1.0-beta.1` preview supports profiles, Auth0 login, Custos diagnostics, and role/permission reads. See [Tessera CLI setup](https://github.com/tesserahq/tessera-cli#configure-a-profile) for approved connection settings and login requirements. No Go compiler is needed.

```sh
brew update
brew upgrade tessera
brew uninstall tessera
```

The tap also contains the existing Floppy formula, installed with `brew install tesserahq/tap/floppy`.

Maintainers: update `Formula/tessera.rb` from the generated formula attached to each [Tessera CLI release](https://github.com/tesserahq/tessera-cli/releases), after verifying its platform URLs and checksums. The [release procedure](https://github.com/tesserahq/tessera-cli/blob/main/docs/releases/README.md) documents verification and publishing.
