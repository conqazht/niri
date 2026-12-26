# Niri shake package

The `Niri shake pacman repository` workflow merges upstream `main` into this
fork's `main` every six hours. It also runs on pushes and manual dispatch.
Merge conflicts and build errors stop publishing; the previous package remains
available. The shake code is the snapshot of PR #2797 already merged into this
fork. Later changes to that PR are not imported automatically.

The job builds `niri-git` inside the official CachyOS x86-64 container, signs
the package and database, and publishes them to the dedicated
`niri-shake-repo` branch. The branch is rewritten on every publication and is
reserved for this workflow. It retains two previous packages to allow for CDN
caching. GitHub Actions schedule timings can be delayed.

Configure the repository secrets `NIRI_REPO_SIGNING_KEY` (ASCII-armored,
encrypted signing private key), `NIRI_REPO_SIGNING_PASSPHRASE`, and
`NIRI_SYNC_SSH_KEY` (a write-enabled deploy key for this fork). The deploy key
is needed when upstream changes workflow files. Back up the signing key and
passphrase securely. The signing key must be trusted in the pacman keyring
before enabling the repository.

For this fork, put the following section before all other repositories in
`/etc/pacman.conf`, after trusting the signing key:

```ini
[niri-shake]
SigLevel = Required DatabaseRequired
Server = https://raw.githubusercontent.com/conqazht/niri/niri-shake-repo/$arch
```

After `pacman -Syu`, enable `cursor { shake { on; } }` in the niri config.
To return to stock niri, remove the shake configuration and repository entry,
then reinstall the desired niri package from its original repository. Check
compatibility of other components, including `nirimod-git`, after updates.
