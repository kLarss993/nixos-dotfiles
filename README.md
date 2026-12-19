# nixos-dotfiles

Мої щоденні конфігурації NixOS (flake) та Neovim. Репозиторій містить системні
налаштування, конфігурацію [home-manager](https://github.com/nix-community/home-manager)
та LazyVim.

## Що тут є

| Шлях | Опис |
| --- | --- |
| `nixos/flake.nix` | Flake з автоматично зібраною конфігурацією `neklarss`: `nixpkgs` з гілки `nixos-unstable` + home-manager. |
| `nixos/flake.lock` | Зафіксовані версії input-ів flake. |
| `nixos/configuration.nix` | Системна конфігурація: systemd-boot, NetworkManager, Niri, SDDM, Fish, NM-applet, системні пакети (`yazi`, `btop`, `fastfetch` та ін.), час Europe/Kyiv та локалі en_US/uk_UA. |
| `nixos/home.nix` | home-manager: аліас `nrs`, промпти для Bash і Fish, змінні для Firefox (Wayland), налаштування Firefox/Kitty/Fastfetch, користувацькі пакети. |
| `nixos/hardware-configuration.nix` | Конфігурація обладнання. Генерується локально й не відстежується Git (див. `.gitignore`). |
| `niri/config.kdl` | Конфігурація тайлінг-WM Niri: гарячі клавіші, правила для вікон, шпалери та розкладка US/UA. |
| `firefox/` | Конфігурація Firefox: `user.js` (преференції), `userChrome.css` і `userContent.css` (прозора панель зі вбудованими шпалерами). |
| `wallpapers/` | Шпалери `wallhaven-96g2p8_1920x1080.png`, які використовують Niri та Firefox. |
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
наявний файл із `/etc/nixos/` (або з `~/nixos/`). Репозиторій є дзеркалом робочої
конфігурації `~/nixos`: єдина свідома відмінність — шляхи до CSS у `nixos/home.nix`
вказують на корінь репозиторію. Також перевірте ім'я користувача у
`configuration.nix` і `home.nix` — у конфігурації використовується `neklarss`.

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

### 4. Niri

```sh
mkdir -p ~/.config/niri
cp niri/config.kdl ~/.config/niri/config.kdl
cp wallpapers/wallhaven-96g2p8_1920x1080.png ~/Downloads/
```

Конфіг містить шлях до шпалер у `~/Downloads` — на іншій машині його варто
змінити на свій. Після редагування перевірте синтаксис і перезавантажте Niri:

```sh
niri --check
niri msg action reload-config
```

### 5. Firefox

```sh
mkdir -p ~/.config/mozilla/firefox/default/chrome
cp firefox/userChrome.css firefox/userContent.css ~/.config/mozilla/firefox/default/chrome/
cp firefox/user.js ~/.config/mozilla/firefox/default/user.js
```

Налаштування Firefox (преференції та шляхи до CSS) лежать у `nixos/home.nix`
у блоці `programs.firefox`; у цій копії шляхи до CSS скориговані на `../firefox/`,
бо файли лежать у корені репозиторію. `user.js` генерується home-manager, а
CSS-файли створені скриптом `~/firefox-transparent-toolbar/embed-wallpaper.py`
і містять шпалеру в base64. Після зміни шпалери перегенеруйте CSS і скопіюйте
їх знову.

## Ліцензія

[MIT](LICENSE)
