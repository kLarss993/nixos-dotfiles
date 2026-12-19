# nixos-dotfiles

Мої щоденні конфігурації NixOS (flake) та Neovim. Репозиторій містить системні
налаштування, конфігурацію [home-manager](https://github.com/nix-community/home-manager)
та LazyVim.

## Що тут є

| Шлях | Опис |
| --- | --- |
| `nixos/flake.nix` | Flake з автоматично зібраною конфігурацією `neklarss`: `nixpkgs` з гілки `nixos-unstable` + home-manager. |
| `nixos/flake.lock` | Зафіксовані версії input-ів flake. |
| `nixos/configuration.nix` | Системна конфігурація: systemd-boot, NetworkManager, Niri, SDDM, Fish, NM-applet, системні пакети, час Europe/Kyiv та локалі en_US/uk_UA. |
| `nixos/home.nix` | home-manager: аліас `nrs`, промпти для Bash і Fish, налаштування Kitty, користувацькі пакети. |
| `nixos/hardware-configuration.nix` | Конфігурація обладнання. Генерується локально й не відстежується Git (див. `.gitignore`). |
| `nvim/` | Конфігурація Neovim на базі [LazyVim](https://lazyvim.org/) з темо Tokyo Night (прозорий фон). |

## Використання

### 1. Підготовка

```sh
git clone https://github.com/kLarss993/nixos-dotfiles.git
cd nixos-dotfiles
sudo nixos-generate-config --show-hardware-config > nixos/hardware-configuration.nix
```

`hardware-configuration.nix` є специфічним для конкретної машини, тому його не
зберігають у репозиторії. На вже встановленій системі можна просто скопіювати
наявний файл із `/etc/nixos/`. Також перевірте ім'я користувача у `configuration.nix`
і `home.nix` — у конфігурації використовується `neklarss`.

### 2. Збірка системи

```sh
sudo nixos-rebuild switch --flake /home/neklarss/nixos#neklarss
```

Якщо ви в каталозі `nixos/`, можна скоротити до `--flake .#neklarss`. Для
щоденного використання є аліас `nrs` (оголошений у `nixos/home.nix`).

Оновити версії пакетів у `flake.lock`:

```sh
nix flake update --flake /home/neklarss/nixos
```

### 3. Neovim

```sh
mkdir -p ~/.config
cp -r nvim ~/.config/nvim
nvim
```

При першому запусті LazyVim встановить плагіни з `lazy-lock.json` автоматично.

## Ліцензія

[MIT](LICENSE)
