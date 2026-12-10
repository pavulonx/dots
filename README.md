# Dotfiles

For a fresh Arch Linux machine, see [Install Arch Linux and apply the dotfiles](docs/arch-install.md).

## Git identity

After applying the dotfiles, create `~/.config/git/config.local` with your own
name and email:

```gitconfig
[user]
    name = Your Name
    email = you@example.com
```

The managed `~/.config/git/config` includes this file, so your identity stays
local to the machine.

## Screenshot

![Current setup](docs/scrot.png)

[Firefox color](https://color.firefox.com/?theme=XQAAAAIvAgAAAAAAAABBKYhm849SCicxcUEYWXcGHf3p79EhVPSejL7xcfZ9PTtZXOCodCzcptUkG_Qq1gcisAhFTtzdFr63EzkgliO-MRy-QJvcy6tSs7ptx-7Li4YwnLs11Vh5Jy8HtgulKzS6OszH06KE8He69Am7KHPTR_HTawe0_hWndvFAL6-DDMHbkv10Z3JBtrKjWcaznTKn4aGPnjUIOKWPo7kEPOyvDNI-nxWwnbDMug81xZwPEesndj1NIZIPhMoLiAGJU2WtNWQd_bPjzTzJAPFJmr1qcIMA_t58H4ukh7zJm2tOUa3HlIT_5RpW5eBabTvpeoawpvEXIP9vrcAA)
