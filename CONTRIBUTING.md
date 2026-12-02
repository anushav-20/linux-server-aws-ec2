# Contributing

1. Create a branch from `main`: `feat/backup-retention`, `fix/...`, `docs/...`.
2. Lint shell scripts with `shellcheck scripts/*.sh` and run them on a test instance.
3. Open a pull request using the checklist below.

Commit messages follow [Conventional Commits](https://www.conventionalcommits.org/).

## Pull request checklist

- [ ] Scripts run on a test instance and are `shellcheck` clean
- [ ] No access keys, account IDs or private hostnames committed
- [ ] README and `docs/ARCHITECTURE.md` updated if the setup changed
