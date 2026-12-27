# MangoWC ja Noctalia

## Ubuntu 26.04, x86_64 ja AMD Mesa

Asenna ensin [Nix ja WezTerm](../README.md#ubuntu-2604-desktop-pilot-with-nix-x86_64).
Valinnainen lisäosa käyttää lukittua Nixpkgs-versiota Mangon, Noctalian ja
Mesan toimittamiseen. Ubuntu tarjoaa lukituksen, polkit-agentin ja portaalit.

```bash
bash linux/mango/setup-ubuntu.sh -home
```

Valitse yksi profiili (`-home` tai `-work`). `--symlinks-only` tekee vain
käyttäjäkohtaiset linkit ja varmuuskopiot. Varsinainen asennus vaatii sudon
APT-paketteihin sekä kahteen järjestelmätiedostoon. GDM näyttää valinnan
kaikille käyttäjille, mutta käynnistin edellyttää käyttäjän omaa Nix-koontia.
Hallituilla koneilla arvioi myös Nix-palvelu ja vaihtoehtoisen istunnon lukitus.

**Älä käynnistä Mangoa GNOMEn sisältä.** Mango 0.19.18 pysäyttää poistuessaan
käyttäjän graphical-session.targetin ja voi sulkea koko GNOME-istunnon.
Tallenna työt, kirjaudu ulos ja valitse käyttäjän valinnan jälkeen rattaasta
**MangoWC + Noctalia**. Tarkista palkki, Super+Shift+Enter (WezTerm), Super+L
(lukitus ja avaus) sekä näytönjako. Kotiprofiili sisältää Handyn. Valitse ensimmäisellä
käynnistyksellä puheentunnistusmalli, joka tukee sanelukieltäsi. Super+H
aloittaa ja lopettaa sanelun. Työprofiilin oletuskoonti ei sisällä Handyä.

Palaa GNOMEen poistumalla Mangosta Super+Shift+E:llä ja valitsemalla Ubuntu.
Valinnan voi poistaa poistamalla ylläpitäjänä vain tämän asennuksen tiedostot
`/usr/share/wayland-sessions/dotfiles-mango.desktop` ja
`/usr/local/bin/dotfiles-mango-session`. Palauta tarvittaessa numeroidut
varmuuskopiot ja käyttäjän asetusten backup-tiedostot. Käyttäjän Nix-koonti
ja APT-paketit jäävät ennalleen.

## Fedora

Erillinen, valinnainen asennus GNOMEn rinnalle. Ei muuta yhteistä bootstrapia.
Profiili vaaditaan repositorion käytännön vuoksi; tämän lisäosan paketit ovat samat
molemmille profiileille. SDK:t ja muut yhteiset työkalut kuuluvat bootstrapille.

```bash
bash linux/mango/setup-fedora.sh -home
```

Asentaa MangoWM:n upstreamin suosittelemasta kolmannen osapuolen
[Terra-varastosta](https://mangowm.github.io/docs/installation/#fedora).
Terra-release-paketin ensiasennus käyttää upstreamin `--nogpgcheck`-komentoa.
Asetukset linkitetään tästä hakemistosta; korvattavat tiedostot varmuuskopioidaan.
Pelkkä asetusten linkitys: lisää `--symlinks-only`. Myös `linux/rofi` linkitetään
Rofin asetushakemistoksi. Uusinta-ajo poistaa vain tämän asennuksen luomat
vanhat Waybar- ja mako-linkit Mangon asetushakemistosta.

[Noctalia v5](https://docs.noctalia.dev/noctalia/compositor-settings/mango/)
on Fedora 44:stä alkaen jakelun omissa paketeissa. Asenna vanhaan Mango-istuntoon
`sudo dnf install noctalia rofi wdisplays` ja päivitä linkit alla olevan teemaohjeen mukaan.
Kirjaudu sen jälkeen uudelleen Mangoon. Super+R ei suorita `exec_once`-rivejä.
Noctalia hoitaa paneelin, ilmoitukset ja sovellushaun. Taustakuvat on poistettu
käytöstä, joten Mangon `root_color` näkyy taustalla (Gruvbox Black: `#000000`).

Kirjaudu ulos, valitse käyttäjä ja kirjautumisruudun rattaasta Mango-istunto.
GNOMEen voi palata samalla tavalla. Älä käynnistä Mangoa nykyisen istunnon
korvaamiseksi terminaalista.

| Pikanäppäin | Toiminto |
| --- | --- |
| Super+Enter | Kohdista olemassa oleva WezTerm tai avaa uusi |
| Super+Shift+Enter | Avaa aina uusi WezTerm-ikkuna |
| Super yksin | Avaa sovellushaku vapautettaessa. Kirjoita nimi ja paina Enter. |
| Super+F1 | Hae pikanäppäimiä tästä taulukosta. Esc sulkee. |
| Super+D | Valitse Noctalian dmenusta Dotfiles tai Mango ja avaa Neovimissa Enterillä. Esc peruu. |
| Super+E | Uusi tiedostoselainikkuna (Nautilus) |
| Super+P | Näyttöjen järjestys, tarkkuus ja skaalaus (wdisplays) |
| Super+Shift+S | Valitse kuvakaappausalue leikepöydälle |
| Super+H | Aloita tai lopeta Handy-sanelu |
| Super+Esc tai Super+X | Virtavalikko: valitse esimerkiksi Sammuta |
| Super+Tab | Ikkunoiden yleisnäkymä |
| Super+A | Noctalian pika-asetukset (Control Center) |
| Super+N | Noctalian ilmoitushistoria |
| Super+, | Noctalian asetukset |
| Alt+Tab / Alt+Shift+Tab | Selaa ikkunoita kaikilla tageilla ja näytöillä; vapauta Alt valitaksesi |
| Super+Z | Hae avoin ikkuna Noctalian `/win`-haulla ja vaihda siihen Enterillä |
| Super+Q | Sulje ikkuna |
| Super+nuolet | Vaihda aktiivista ikkunaa |
| Super+J / K | Seuraava / edellinen ikkuna (AwesomeWM/GlazeWM-tyyli) |
| Super+Ctrl+J / K | Kohdistus vasemmalle / oikealle (GlazeWM-tyyli) |
| Super+Shift+J / K | Vaihda paikkaa seuraavan / edellisen ikkunan kanssa |
| Super+Shift+nuolet | Vaihda ikkunoiden paikkoja |
| Super+1–9 | Vaihda tagia |
| Super+Shift+1–9 | Siirrä ikkuna tagiin |
| Super+T | Dwindle (työtilojen 1–9 oletus) |
| Super+G | Fair-ruudukko: yksi ikkuna täyttää työalueen reunavälien sisällä, neljä muodostaa 2×2-ruudukon |
| Super+Shift+G | Alkuperäinen Grid (yksi ikkuna käyttää 90 % leveydestä ja korkeudesta) |
| Super+S / M | Scroller (uudet sarakkeet oletuksena täysleveitä) / monocle |
| Super+F | Kokoruutu |
| Super+Shift+Space | Kelluva ikkuna |
| Super+Space | Suomi / US näppäimistö |
| Super+L | Lukitse |
| Super+R | Lataa asetukset |
| Super+Shift+E | Poistu istunnosta |
| Ääni- ja kirkkausnäppäimet | Äänenvoimakkuus, mykistys ja näytön kirkkaus |
| Medianäppäimet | Toisto, tauko, seuraava ja edellinen kappale |

Lukitus käynnistyy myös 10 minuutin joutoajan jälkeen ja ennen lepotilaa.
Caps Lock toimii Esc-näppäimenä sekä suomi- että US-asettelussa.
Lukituksesta vastaavat swayidle ja swaylock, oikeuspyynnöistä MATE Polkit.
Jätä Noctalian oma joutoaikalukitus ja Polkit-agentti pois päältä.

Noctalian paneeleissa nuolinäppäinten rinnalla toimivat `Ctrl+H/J/K/L`
(vasen, alas, ylös, oikea). Määritykset ovat tiedostossa `linux/noctalia/keybinds.toml`.
Ilmoitushistoriassa `Tab` siirtää kohdistuksen sivupalkista sisältöön.
`↑` ja `↓` kiertävät painikkeita, joten samalla ilmoituksella voi olla
useita pysähdyksiä. `Delete` poistaa listan ylimmän ilmoituksen kohdistuksesta riippumatta.

Pelkän Superin sovellushaku käyttää Mangon
`bindr`-vapautusta ja `spawn_shell`-komentoa Rofi-varahaun takia.
Super+F1 lukee yllä olevan taulukon; päivitä se aina näppäinten muuttuessa.
Näyttöasetukset koskevat nykyistä istuntoa.

Handy on valinnainen. Käynnissä oleva Handy käsittelee Super+H:n.
Jos liittämistapa on None ja leikepöytäasetuksena Copy to clipboard,
liitä valmis teksti itse. Terran `handy-0.10.2-2.fc44`-paketista puuttuvat
kuvakkeet ja puheentunnistuksen VAD-malli. Aja tällöin repon juuresta
`bash linux/mango/repair-handy.sh` ja kirjaudu uudelleen. Korjaus käyttää
käyttäjäkohtaista kopiota vain niin kauan kuin järjestelmän Handy vastaa sitä.

## Kuulokkeet ja näytönjako

1. Avaa Super+A, yhdistä kuulokkeet Bluetooth-valikossa ja valitse ne
   äänilähdöksi. Testaa toisto ja uudelleenyhdistäminen. Jos Bluetooth
   puuttuu, tarkista `systemctl status bluetooth` ja `wpctl status`.
2. Kokeile selaimen videopuhelussa näytön jakamista ja lopeta jako.
   Kokeile myös ikkunan jakamista, jos sovellus tarjoaa sen. Mango käyttää
   wlr-portaalia ja PipeWireä. Tarkista tarvittaessa
   `systemctl --user status pipewire wireplumber xdg-desktop-portal xdg-desktop-portal-wlr`
   ja `systemctl --user show-environment | grep -E '^(XDG_CURRENT_DESKTOP|WAYLAND_DISPLAY)='`.
   Työpöydän tulee olla `mango` ja Wayland-näytön vastata istuntoa.

## Teemat

Asennus linkittää `linux/noctalia/`-hakemistosta tiedostot `theme.toml` ja
`palettes/GruvboxBlack.json` hakemistoon `~/.config/noctalia/`.
Jo asennetussa Mangossa aja repon juuresta omalla profiililla:

```bash
bash linux/mango/setup-fedora.sh -home --symlinks-only
noctalia msg config-reload
noctalia msg color-scheme-get  # custom GruvboxBlack
```

Noctalia 5.4.1 vaatii palettiin myös `dark.terminal`-osion. `color-scheme-get`
näyttää valinnan, vaikka lataus epäonnistuisi. Tarkista tarvittaessa
`journalctl --user -b -g 'custom palette' -n 5` ja varoitusten kellonajat.

Yläpalkissa tagien jälkeen näkyy aktiivisen näytön asettelun pikanäppäin:
T = Dwindle, S = Scroller, G = Fair tai Grid, M = Monocle.
Paikallinen `local/mango-layout` seuraa muutoksia komennolla `mmsg watch all-monitors`.
`linux/noctalia/mango-bar.toml` määrittää palkin alkuosan ja lisäosalähteet.
Paikallinen lähde käyttää polkua `~/.config/noctalia/mango-plugins`.

Noctalian käyttöliittymän muutokset jäävät paikalliseen
`~/.local/state/noctalia/settings.toml`-tiedostoon ja voivat ohittaa repon teeman.
Tee pysyvät muutokset suoraan repon tiedostoihin. Jätä Noctalian Mango-teemapohja
pois käytöstä, sillä se voi kirjoittaa linkitettyyn `config.conf`-tiedostoon.
Gruvbox Black käyttää mustaa taustaa ja keltaisia korostuksia. Vaihto repon juuresta:

```bash
python3 linux/mango/theme.py gruvbox-black
python3 linux/mango/theme.py gruvbox
python3 linux/mango/theme.py tokyo-night
```

Komento päivittää Mangon värilohkon, lukitusvärit ja Rofin ikkuna- ja
varahaun teeman. Noctalian paletti säilyy ennallaan. Paletit ovat `themes/`-
hakemistossa; tee pysyvät värimuutokset sinne. Muutokset näkyvät myös nykyisissä
symlinkitetyissä asetuksissa. Super+R lataa reunukset ja manuaalisen lukituksen;
joutoajan lukitus päivittyy seuraavassa Mango-istunnossa.

Portaaliasetus koskee vain Mangoa. Näyttöjen resoluutio ja skaalaus käyttävät
automaattisia oletuksia; säädä tarvittaessa ensimmäisen kirjautumisen jälkeen.

### Sisäisen näytön kirkkaus

Kirkkausnäppäimet muuttavat kirkkautta viisi prosenttiyksikköä kerrallaan.
`brightness.sh` lukee taustavalon arvot brightnessctl:llä ja käyttää aktiivisen
istunnon logind-rajapintaa, jos suora kirjoitusoikeus puuttuu. Käyttäjää ei
tarvitse lisätä video-ryhmään. Päivitä vanhan Ubuntu-asennuksen linkit komennolla
`bash linux/mango/setup-ubuntu.sh -home --symlinks-only` ja paina Super+R.
