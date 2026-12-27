# Väriteemat

## Tavoite ja rajaus

Terminaali määrittää Gruvboxin taustan (oletus `#000000`) ja ikkunan
peittävyyden. Sovellukset perivät taustan. Valinnat, ponnahdusikkunat ja
korostetut rivit käyttävät omia taustavärejään.
Mangon Gruvbox Black -valinta on erillinen terminaalin asetuksista.

- Yhteistä teemakytkintä ei tällä hetkellä ole.

Kartoitus tehtiin 1.11.2026 repositorion tiedostoista. Taulukon nykytila tarkoittaa
tallennettua konfiguraatiota; koneiden aktiivisia asetuksia tai asennettuja
teemapaketteja ei tarkistettu. Ulkoisten Tokyo Night -teemojen saatavuutta tai
tarkkoja valintanimiä ei ole vielä varmennettu.

## Yhteiset arjen työkalut

| Kohde | Teeman määritys ja nykytila | Gruvbox ↔ Tokyo Night nyt | Tarvittava muutos |
| --- | --- | --- | --- |
| Neovim | [ui.lua](../nvim/lua/plugins/ui.lua): `transparent_mode = true`. | Gruvbox käytössä. MiniDiffissä (`<leader>gd`) poistuva teksti näkyy punaisella ja uusi vihreällä taustalla. Muuttumaton teksti säilyttää normaalin taustan. | Tarkista ponnahdusikkunat. |
| OpenCode | [gruvbox-transparent](../opencode/themes/gruvbox-transparent.json) perustuu [OpenCode 2.4.3:n teemaan](https://github.com/anomalyco/opencode/blob/v2.4.3/packages/tui/src/theme/assets/v2/opencode.json). | `/themes` vaihtaa teeman. | Tarkista dialogien kontrasti. |
| WezTerm | [config.lua](../wezterm/config.lua): `gruvbox`, peittävä tausta. | Vaihtoehto `tokyonight_night`. | Tarkista myös läpinäkyvyyden vaihto. |
| Starship | [starship.toml](../starship/starship.toml): `gruvbox_dark`. | Vaihtoehto `tokyonight_night`. | Tarkista kontrasti. |
| Herdr | [config.toml](../herdr/config.toml): `gruvbox`, `panel_bg = "reset"`. | Vaihtoehto `tokyo-night`. | Tarkista paneelit. |
| Yazi | [theme.toml](../yazi/config/theme.toml): Gruvbox. | [Vaihto-ohje](../yazi/README.md). | Tarkista esikatselu. |
| LazyGit | [config.yml](../lazygit/config.yml): Gruvbox, valinta `#3c3836`. | Yksi paletti. | Tarkista valittu rivi. |
| fzf / PSFzf / zoxide | Bash ja PowerShell: `FZF_DEFAULT_OPTS`. | `bg:-1,preview-bg:-1` perii terminaalin taustan. | Tarkista esikatselu. |
| bat | `BAT_THEME=gruvbox-dark`. | Sisäinen teema. | Tarkista syntaksivärit. |
| ls / eza / Git / Fastfetch | [.bashrc](../bash/.bashrc) käyttää `dircolors`:ia; [PowerShell-aliakset](../powershell/aliases.ps1) käyttävät ezaa. [Fastfetch](../linux/fastfetch/config.jsonc) käyttää mm. `blue`/`green`-värinimiä. | ANSI-värit seuraavat terminaalin palettia; mahdollisia konekohtaisia yliajoja ei tarkistettu. | Tarkista ulkoasu terminaalin vaihdon jälkeen ennen erillisten teemojen lisäämistä. |

## Windows

| Kohde | Teeman määritys ja nykytila | Gruvbox ↔ Tokyo Night nyt | Tarvittava muutos |
| --- | --- | --- | --- |
| Windows Terminal | [settings.json](../windowsterminal/settings.json): Gruvbox kaikille profiileille, taustakuvien peittävyys 0. | Yksi oletus. | Tarkista profiilit. |
| PowerShell | PSReadLine käyttää terminaalin ANSI-värejä. | PSFzf käyttää fzf-palettia. | Tarkista kontrasti. |
| GlazeWM | [config.yaml](../glazewm/config.yaml): aktiivinen reunus `#d79921`; epäaktiivisen reunuksen väri määritelty, reunus pois käytöstä. | Ei. | Säilytä reunusvärit molemmille teemoille ja lisää valintatapa. |
| Zebar | [settings.json](../glazewm/zebar/settings.json) valitsee `starter/glazewm`; [glazewm.html](../glazewm/zebar/glzr-io.starter@0.0.0/glazewm.html) lataa [gruvbox-styles.css](../glazewm/zebar/glzr-io.starter@0.0.0/gruvbox-styles.css). Myös `full.html` lataa sen. | CSS-tiedoston vaihto mahdollinen; Tokyo Night puuttuu. | Lisää night-CSS ja yhteinen valintatapa. Nykyisen Gruvbox-CSS:n muuttujat ovat historiallisesti `--onedark-*`. |

## Linuxin työpöydät ja muut terminaalit

Kaikkia näitä ei tarvitse muuttaa samalla kertaa. Käytössä olevat työpöydät
valitaan erikseen; repossa oleva konffi ei yksin osoita aktiivista työpöytää.

| Kohde | Teeman määritys ja nykytila | Gruvbox ↔ Tokyo Night nyt | Tarvittava muutos |
| --- | --- | --- | --- |
| AwesomeWM | [rc.lua](../linux/awesome/rc.lua) lataa [gruvbox.lua](../linux/awesome/themes/gruvbox.lua). Myös [audio.lua](../linux/awesome/widgets/audio.lua) sisältää oman Gruvbox-värin. OneDark-vaihtoehto löytyy. | Teematiedoston valinta on, Tokyo Night puuttuu; widgetin oma väri jää erilliseksi. | Lisää night-teema ja johda widgettien värit valitusta teemasta. |
| Rofi | [config.rasi](../linux/rofi/config.rasi): `@theme "onedark"`. Myös [gruvbox-dark.rasi](../linux/rofi/gruvbox-dark.rasi) löytyy. | Teemavalitsin on, Tokyo Night puuttuu. | Lisää night-rasi; säilytä Gruvbox. |
| MangoWM | Tausta, reunukset ja lukitus: Gruvbox Black. | `python3 linux/mango/theme.py gruvbox-black`, `gruvbox` tai `tokyo-night`. | [Vaihto-ohje](../linux/mango/README.md). |
| Noctalia | [Gruvbox Black](../linux/noctalia/palettes/GruvboxBlack.json) pohjautuu Mangon palettiin. | [theme.toml](../linux/noctalia/theme.toml) ohjaa erikseen Noctaliaa. | Paluu oletukseen: `source = "builtin"`, `builtin = "Noctalia"` ja `shell_mode = "follow"`, sitten `noctalia msg config-reload`. |
| MangoWM / Rofi | Gruvbox Black vaihtaa ikkuna- ja varahaun värit. | Muilla paleteilla käytetään Rofin oletusta. | [Pikanäppäinlista](../linux/mango/shortcuts.py) käyttää aina [Gruvbox Blackia](../linux/rofi/gruvbox-black.rasi). |
| Kitty (valinnainen) | [kitty.conf](../linux/kitty/kitty.conf): Gruvbox mustalla taustalla. | Ei. | Kitty ei kuulu oletusasennukseen. |
| GNOME Terminal | [dconf-tiedosto](../linux/gnome-terminal-settings.dconf) määrittää fontin, ei väripalettia. | Ei repoon määriteltyä vaihtoa. | Tarkista tarve ja aktiivinen profiili ennen paletteja. |
| GNOME / GTK | [gnome-settings.dconf](../linux/gnome/gnome-settings.dconf): `Mint-Y-Dark`, Mint-kuvakkeet ja LinuxMint-shell-teema. | Ei. | Erillinen työpöytäpäätös; teemapakettien saatavuus tarkistettava. |
| Cinnamon / GTK | [cinnamon-settings.dconf](../linux/cinnamon/cinnamon-settings.dconf): `Mint-Y-Dark` GTK- ja Cinnamon-teemana. | Ei. | Erillinen työpöytäpäätös. |
| KDE Plasma | [linux/kde](../linux/kde/README.md) sisältää OneDark-ohjeita; `configs/` ei sisällä tallennettua väriskeemaa. | Ei repoon toteutettua vaihtoa. | Tarkista käyttö ja aktiiviset asetukset ennen muutoksia. |
| MangoHud (valinnainen) | [MangoHud.conf](../linux/MangoHud/MangoHud.conf): omat tausta- ja FPS-värit. | Ei. | Sovita tarvittaessa; suorituskykymittarin tilavärien erottuvuus säilytetään. |

## Editorit ja repositorion ulkopuoliset asetukset

| Kohde | Havainto | Jatkotoimi |
| --- | --- | --- |
| VS Code | [settings.json](../vscode/settings.json) ei määritä `workbench.colorTheme`:a. Mukana OneDarkPro-asetuksia, omat kursori-/rivinumerovärit ja Vim Easymotion -värit. | Selvitä aktiivinen teema ja laajennukset; säilytä molemmat teemavalinnat ja sovita yliajot. Tiedostossa oli kartoituksen alussa käyttäjän paikallisia muutoksia. |
| VS Coden Markdown | [github-markdown.css](../vscode/github-markdown.css) sisältää oman GitHub-palettinsa. | Tarkista käytössä oleva esikatselu ja CSS:n kytkentä ennen muutosta. |
| Rider / JetBrains | Repossa IdeaVim/Intellimacs; IDE:n käyttöliittymän ja editorin aktiivista väriskeemaa ei tallennettu tähän kartoitukseen. | Tarkista IDE:stä teema, editoriskeema ja palautusvalinta. |
| Muut sovellukset | Selainten, Obsidianin, Spotify-asiakkaan tai muiden ulkoisten sovellusten teemoja ei kartoitettu koneilta. | Lisää listaan käytön mukaan; nykyisestä teemasta ei oletusta. |

## Toteutuksen seuranta

- [ ] Tarkista terminaalityökalujen ulkoasu [BACKLOG.md](../BACKLOG.md)-listan mukaan.
- [ ] GlazeWM ja Zebar.
- [ ] Käytössä olevat Linux-työpöydät, paneelit, käynnistimet ja ilmoitukset.
- [ ] VS Code, Rider ja muut erikseen valittavat sovellukset.

Jokaisessa toteutuserässä säilytetään nykyinen Gruvbox-paletti, dokumentoidaan
molemmat valinnat ja tarkistetaan myös paluu. Sovelluskohtainen valitsin riittää
aluksi; mahdollista yhteistä kytkintä arvioidaan toteutuksen yhteydessä.
Toisella koneella tehtävät tarkistukset kirjataan [BACKLOG.md](../BACKLOG.md):hen
toteutuserän yhteydessä. Konffien lataustarkistukset eivät korvaa visuaalista tarkistusta.

Vanhojen README-tiedostojen OneDark-maininnat eivät aina vastaa nykyistä konffia:
esimerkiksi WezTermin ja Zebarin teema tarkistettiin varsinaisista asetuksista.
