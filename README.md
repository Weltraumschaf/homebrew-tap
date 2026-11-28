# Homebrew Weltraumschaf

My own formulas.

## Installation

```sh
brew tap weltraumschaf/tap
brew install <FORMULA>
brew install --cask <CASK>
```

## Available Formulas

- sshpass

## Available Casks

- multifirefox-ng

## Verifying Locally

`brew style` and `brew audit` only work on formulas and casks inside an installed tap,
not on a checkout somewhere else. Running `brew style ./sshpass.rb` on a loose file
produces misleading offenses. Always check the tap clone.

Brew checks the clone in `$(brew --repository weltraumschaf/tap)`, not this working
directory. Either push your changes and run `brew update`, or edit directly in the clone.

```sh
# Lint all files in the tap (style, file permissions, install steps)
brew style weltraumschaf/tap

# Audit single entries (add --online for URL and checksum checks)
brew audit --strict --formula weltraumschaf/tap/sshpass
brew audit --strict --cask weltraumschaf/tap/multifirefox-ng

# Try the install
brew install --build-from-source weltraumschaf/tap/sshpass
brew test weltraumschaf/tap/sshpass
```

Common pitfalls:

- Files must have mode `644` (`chmod 644 *.rb Casks/*.rb`), otherwise `FormulaAudit/Files` fails.
- Use a one-line `desc "..."` string, not a heredoc, and do not start it with the formula name or an article.
- In casks, `postflight_steps` blocks may only contain install step DSL calls such as `run`, not `system_command`.
