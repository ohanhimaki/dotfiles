# Työkalut ja cheatsheet

Tämä on oman ympäristön työkaluhakemisto. Komennot kuvaavat repossa olevia
asetuksia; ne eivät tarkoita, että kaikki työkalut olisi asennettu joka koneelle.
Asennukset: [Linux](../linux/README.md) ja [Windows](../README.md#windows).
Laajemmat esimerkit ja oppaat: [ohanhimaki/ohanhimaki](https://github.com/ohanhimaki/ohanhimaki).

## Omat Windows-binäärit

Pidän omat käännökset hakemistossa `$HOME\projects\bin` Gitin ulkopuolella.
Kun `$HOME\projects` on liitospiste hakemistoon `C:\projects`, PATHiin riittää
`C:\projects\bin`. Tarkista käytössä oleva versio komennolla
`Get-Command diffbandit -All`. Päivitän ja poistan binäärit käsin.

## Työkalujen roolit

| Työkalu | Käyttö ja asetukset |
| --- | --- |
| Bash / PowerShell | Shellit, aliakset ja hakemistonavigointi: [Bash](../bash/), [PowerShell](../powershell/) |
| WezTerm | Terminaali, paneelit ja workspacet: [cheatsheet](../wezterm/README.md) |
| Starship | Molempien shellien prompt: [asetukset](../starship/starship.toml) |
| Neovim | Pääeditori: [käynnistys ja ylläpito](../nvim/README.md) |
| LazyGit | Gitin terminaalikäyttöliittymä: [asetukset](../lazygit/config.yml) |
| DiffBandit | Rinnakkainen diff [Neovimissä](../nvim/README.md#usean-repon-käyttö) ja erillinen [Windows-kokeilu](../experiments/diffbandit/README.md) |
| Yazi | Tiedostonhallinta: [ohje ja teemat](../yazi/README.md) |
| ripgrep / fd | Sisältö- ja tiedostohaku: `rg`, `fd` (Mintissä myös `fdfind`) |
| fzf / zoxide | Interaktiiviset haut ja käytettyihin hakemistoihin siirtyminen |
| eza / bat | Hakemistolistaukset ja syntaksiväritetty tiedostojen luku |
| ncdu | Levynkäytön kartoitus Linuxissa ja WSL:ssä: `ncdu -r /polku` ([käyttöohje](../linux/README.md#disk-usage-with-ncdu)) |
| WinDirStat | Windows-levyjen käytön graafinen kartoitus; mukana [Windows-asennuksessa](../install.ps1) |
| VS Code | Toinen editori: [asetukset ja laajennukset](../vscode/README.md) |
| IdeaVim | JetBrains-editorien Vim-asetukset: [idea](../idea/) |
| Herdr | Erillinen CLI-istuntojen työkalu; [asetukset](../herdr/config.toml), asennus erikseen |
| MangoWM + Noctalia | Valinnainen Fedora-työpöytä: [asennus ja näppäimet](../linux/mango/README.md), [Noctalian teema](../linux/noctalia/theme.toml) |
| GlazeWM / Zebar | Windowsin ikkunanhallinta ja paneeli: [asetukset](../glazewm/config.yaml) |
| PowerToys / Windows Terminal | Windows-apuohjelmat ja vaihtoehtoinen terminaali: [PowerToys](../powertoys/), [Terminal](../windowsterminal/) |

SDK:iden ja muiden asennettavien työkalujen lista on [Linux-ohjeessa](../linux/README.md).
Vanhan työkalun asetuskansio ei tarkoita oletusasennusta: esimerkiksi Kitty,
screen, tmux, GIMP ja DBeaver eivät kuulu nykyiseen Linux-oletusasennukseen.

## Bashin komentomuistio

Lähde: [.bash_aliases](../bash/.bash_aliases). PowerShellillä on
[omat aliaksensa](../powershell/aliases.ps1); taulukko koskee Bashia.

| Komento | Toiminto |
| --- | --- |
| `..`, `...` | Yksi tai kaksi hakemistoa ylöspäin |
| `dotf` | Siirry `~/dotfiles`-hakemistoon |
| `ls`, `l`, `ll`, `la` | eza-listaukset, kun eza löytyy; `ll` näyttää myös piilotetut |
| `lsd`, `lt` | Vain hakemistot / kahden tason puu, kun eza löytyy |
| `command ls` | Tavallinen ls aliasmäärityksen ohi |
| `bat tiedosto` | Lue tiedosto syntaksiväreillä; `cat` säilyy tavallisena |
| `rg "teksti"` | Hae tiedostojen sisällöstä |
| `fd nimi` | Hae tiedostoja nimellä |
| `fv` | Valitse tiedosto fzf:llä ja avaa pää-Neovimiin |
| `fcd` | Valitse hakemisto fzf:llä ja siirry siihen |
| `zz` | Valitse zoxiden muistama hakemisto |
| `lg`, `fgl` | LazyGit / Git-lokin fzf-selain |
| `lgd` | PowerShell: LazyGit [DiffBanditin diff-näkymällä](../experiments/diffbandit/README.md) |
| `y` | Avaa Yazi ja siirry poistuttaessa sen viimeiseen hakemistoon |
| `v`, `vim` | Avaa pää-Neovim |

Mintissä bootstrap tekee tarvittaessa käyttäjäkohtaiset `fd` → `fdfind`- ja
`bat` → `batcat`-linkit. Pelkkien asetusten kanssa Bash tukee myös näitä
jakelunimiä. fzf:n `Ctrl+/` vaihtaa esikatselun näkyvyyttä.

## Ylläpito

Päivityskomennot ovat [huolto-ohjeessa](../linux/MAINTENANCE.md).
Teemavalinnat ovat [väriteemaohjeessa](colorschemes.md).
Pidä cheatsheetissä vain käytetyt komennot; tarkat näppäimet määritellään
aina työkalun konfiguraatiossa.
