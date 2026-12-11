# Arch-for-Wits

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
bin/              scripts installed to ~/.local/bin
system/           system-wide files (Firefox policy)
assets/           default wallpaper
```

To add a package, put it in the right file under `packages/`. To add a config file, put it
under `config/` at the path it should have inside `~/.config`. If you had changed a config
file that the installer replaces, your old version is kept next to it as `<name>.bak`.
