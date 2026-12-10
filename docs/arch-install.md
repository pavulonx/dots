# Install Arch Linux and apply the dotfiles

## Base system

Boot the official Arch Linux ISO, connect to the network, and run `archinstall`.
Use the guided menu to choose the target disk and layout, bootloader, hostname,
locale, timezone, and networking for this machine. Create a regular user with
sudo access and add `git`, `chezmoi`, `neovim`, `git-delta`, and `zsh` under
additional packages.

To repeat the installation, use **Save configuration** in the guided menu
before choosing **Install**. Save the generated files somewhere that will
survive the installation and keep `user_credentials.json` private. On a
subsequent boot of the Arch ISO, load those answers with:

```sh
archinstall --config /path/to/user_configuration.json \
  --creds /path/to/user_credentials.json
```

The installer opens with the saved answers. Review the target disk and layout
before choosing **Install**, especially if you reuse a configuration on
different hardware. Use `--dry-run` to preview without installing. For an
unattended install on a previously verified target, add `--silent` to the
command to skip the guided menu. See the
[archinstall documentation](https://archinstall.archlinux.page/installing/guided.html).

## Dotfiles

After rebooting into the installed system, sign in as the regular user:

```sh
chezmoi init https://github.com/pavulonx/dots.git
chezmoi diff
chezmoi apply
```

Choose `pc` for a desktop or `server` for a headless machine.

On a desktop, the [dependency installer](../extras/bootstrap/scripts/install-dependencies.sh)
is an optional follow-up once you have an AUR helper installed. Review its
package and service changes before running it:

```sh
cd "$(chezmoi source-path)"
AUR_HELPER=paru bash extras/bootstrap/scripts/install-dependencies.sh
```

## System-wide settings

The [system files](../extras/bootstrap/rcs/root) contain machine-specific
keyboard and touchpad settings. On machines that should use these settings,
run this from any directory with `rsync` installed to check for drift:

```sh
system_sync="$(chezmoi source-path)/extras/bootstrap/rcs/install.sh"
"$system_sync" check
```

The preview lists missing or changed files. `check` is the default and runs
without `sudo`. To see what would change in the console settings, compare
`/etc/vconsole.conf` with `etc/vconsole.conf` in the system tree.

When the changes look right, sync the files with `apply`, which uses `sudo`,
and rerun the preview to verify:

```sh
"$system_sync" apply
```

This copies only the files in the system tree. Files removed from the repo
are left in place for manual review. Repeat the check after updating the
dotfiles; `chezmoi apply` handles the home directory separately.
