# nixos-dotfiles

Мої щоденні конфігурації NixOS та Neovim. Репозиторій містить системні налаштування,
конфігурацію [home-manager](https://github.com/nix-community/home-manager) та LazyVim.

## Що тут є

| Шлях | Опис |
| --- | --- |
| `nixos/configuration.nix` | Системна конфігурація: systemd-boot, NetworkManager, SDDM, Niri, Fish, Firefox, системні пакети, час Europe/Kyiv та локалі en_US/uk_UA. |
| `nixos/home.nix` | home-manager: аліас `nrs`, промпти для Bash і Fish, налаштування Kitty, користувацькі пакети. |
| `nixos/hardware-configuration.nix` | Конфігурація обладнання, згенерована `nixos-generate-config`. |
| `nvim/` | Конфігурація Neovim на базі [LazyVim](https://lazyvim.org/) з темо Tokyo Night (прозорий фон). |

## Використання

### 1. Системна конфігурація

Скопіюйте вміст `nixos/` до `/etc/nixos/`:

```sh
sudo cp nixos/*.nix /etc/nixos/
```

> `hardware-configuration.nix` є специфічним для конкретної машини.
> На іншій машині згенеруйте його заново:
> `sudo nixos-generate-config --show-hardware-config > /etc/nixos/hardware-configuration.nix`
> і перевірте, чи потрібно змінити ім'я користувача у `configuration.nix` та `home.nix`.

home-manager завантажується напряму з release-26.11 через `builtins.fetchTarball`,
окремий flake не потрібен. Увімкнені експериментальні можливості `nix-command` і `flakes`.

### 2. Збірка системи

```sh
sudo nixos-rebuild switch -I nixos-config=/etc/nixos/configuration.nix
```

Для щоденного використання є аліас `nrs` (оголошений у `nixos/home.nix`).

### 3. Neovim

```sh
mkdir -p ~/.config
cp -r nvim ~/.config/nvim
nvim
```

При першому запусті LazyVim встановить плагіни з `lazy-lock.json` автоматично.

## Ліцензія

[MIT](LICENSE)
