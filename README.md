# Arch-for-Wits

> **Unofficial student project.** Arch for Wits is a personal project by a Wits student. It is
> not made, endorsed or supported by the University of the Witwatersrand. The desktop uses the
> colours of wits.ac.za; the Wits name, logo and brand belong to the University, and no Wits logo
> is included.

## Setup
To set this up make sure you are not signed in as root user but as a user with sudo privileges. 

Type these cmds into the terminal
```sh
sudo pacman -S git  
```

```sh
git clone https://github.com/Nyxzore/Arch-for-Wits
```

```sh
bash Arch-for-Wits/install.sh
```

If you run into issues during this setup contact 2950668@students.wits.ac.za with subject Arch-for-Wits



## Repository layout

```
install.sh        runs the steps in lib/ in order
lib/              the install steps (packages, system settings, desktop, PostgreSQL, IDEs)
packages/         pacman packages, one per line ("#" for comments), grouped by course
config/           mirrors ~/.config: every file here is copied to the same path there
system/           system-wide files (Firefox policy)
assets/           wallpapers (Wits campus photos)
CREDITS.md        credits and licences, also shown on the desktop as "About Arch for Wits"
```

To add a package, put it in the right file under `packages/`. To add a config file, put it
under `config/` at the path it should have inside `~/.config`. If you had changed a config
file that the installer replaces, your old version is kept next to it as `<name>.bak`.

## Credits

- **Wallpapers:** photos of Wits by Chante Schatz, Shivan Parusnath, Heather Elke and Christophe
  Hendrickx, from Wikimedia Commons under CC BY-SA 4.0.
- **Colours:** the colours used on wits.ac.za (Wits blue, Wits bronze, Faculty of Science blue).
- **Software:** Arch Linux, Hyprland, Noctalia, kitty, Luciole and fastfetch.

Full credits, with links and licences, are in [CREDITS.md](CREDITS.md). On an installed system they
are in the app launcher (ALT+R) under "About Arch for Wits".
