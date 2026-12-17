# motd

Message of the day dla LegendaryOS, napisany w H#. Skrypty w Lua, treści w Markdown, binarka statyczna.

## Budowanie i instalacja

    lua scripts/build.lua          # HSHARP=/ścieżka/do/h# jeśli nie ma go w PATH
    lua scripts/test.lua
    sudo lua scripts/install.lua

Wymagania do budowania: h# 1.1 z biblioteką std, g++, lua.

## Użycie

    motd                  # pokaż wiadomość
    motd -l en --all      # po angielsku, ze wszystkimi wskazówkami
    motd set-lang pl      # zapamiętaj język (auto = z locale)
    motd langs | list
    motd disable | enable # wyświetlanie przy logowaniu

## Wiadomości

    <katalog>/<język>/welcome.md    zawsze
    <katalog>/<język>/news/*.md     wszystkie ogłoszenia
    <katalog>/<język>/tips/*.md     jedna dziennie (config: tips=daily|random|all|off)

Katalogi (od najważniejszego): `$MOTD_DIR`, `~/.config/motd/messages`,
`/etc/legendaryos/motd/messages`, `/usr/share/motd/messages`.
Brak tłumaczenia pliku oznacza użycie wersji `en`. Nowy język to po prostu nowy katalog.

Język: `--lang` > `MOTD_LANG` > konfiguracja > `LC_ALL` > `LC_MESSAGES` > `LANG` > `en`.

Zmienne w plikach: `{user}` `{host}` `{os}` `{kernel}` `{uptime}` `{memory}` `{date}` `{time}`.

Markdown: nagłówki `#`–`###`, listy, cytaty, bloki kodu, `---`, **pogrubienie**, `kod`, linki.

## Uwagi

- Hak logowania trafia do `/etc/profile.d/motd.sh` i `/etc/fish/conf.d/motd.fish`
  (muszą być w języku powłoki). Zsh nie wszędzie czyta `profile.d`; wtedy dodaj
  `source /etc/profile.d/motd.sh` do `/etc/zsh/zprofile`.
- Informacje o systemie są czytane przez `cat`, więc potrzebne są `/bin/sh` i `cat`.
