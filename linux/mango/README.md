# MangoWM Fedoralla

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
Rofin asetushakemistoksi. Aiemmasta Fuzzel-asennuksesta siirtyessä asenna
`sudo dnf install rofi` ja lataa Mango-asetukset Super+R:llä.

Kirjaudu ulos, valitse käyttäjä ja kirjautumisruudun rattaasta Mango-istunto.
GNOMEen voi palata samalla tavalla. Älä käynnistä Mangoa nykyisen istunnon
korvaamiseksi terminaalista.

| Pikanäppäin | Toiminto |
| --- | --- |
| Super+Enter | Kohdista olemassa oleva WezTerm tai avaa uusi |
| Super+Shift+Enter | Avaa aina uusi WezTerm-ikkuna |
| Super+D | Sovellushaku (Rofi drun) |
| Alt+Tab / Alt+Shift+Tab | Selaa ikkunoita kaikilla tageilla ja näytöillä; vapauta Alt valitaksesi |
| Super+Z | Hae avoin ikkuna Rofilla ja vaihda siihen Enterillä |
| Super+Q | Sulje ikkuna |
| Super+nuolet | Vaihda aktiivista ikkunaa |
| Super+J / K | Seuraava / edellinen ikkuna (AwesomeWM/GlazeWM-tyyli) |
| Super+Ctrl+J / K | Kohdistus vasemmalle / oikealle (GlazeWM-tyyli) |
| Super+Shift+J / K | Vaihda paikkaa seuraavan / edellisen ikkunan kanssa |
| Super+Shift+nuolet | Vaihda ikkunoiden paikkoja |
| Super+1–9 | Vaihda tagia |
| Super+Shift+1–9 | Siirrä ikkuna tagiin |
| Super+T / S / M | Tile / scroller / monocle |
| Super+F | Kokoruutu |
| Super+Shift+Space | Kelluva ikkuna |
| Super+Space | Suomi / US näppäimistö |
| Super+L | Lukitse |
| Super+R | Lataa asetukset |
| Super+Shift+E | Poistu istunnosta |

Lukitus käynnistyy myös 10 minuutin joutoajan jälkeen ja ennen lepotilaa.
Caps Lock toimii Esc-näppäimenä sekä suomi- että US-asettelussa.
Waybar käyttää omaa asetustiedostoa; muiden työpöytien paneeliasetukset säilyvät.
Gruvbox Black käyttää mustaa taustaa ja keltaisia korostuksia. Jos asetukset
on linkitetty ennen tämän teeman lisäämistä, aja ensin oman profiilin
`setup-fedora.sh --symlinks-only` myös makon asetusta varten. Vaihto repon juuresta:

```bash
python3 linux/mango/theme.py gruvbox-black
python3 linux/mango/theme.py gruvbox
python3 linux/mango/theme.py tokyo-night
```

Komento päivittää Mangon värilohkon, tausta- ja lukitusvärit, Rofin ja makon
käynnistyskomennot sekä Waybarin tyylitiedoston. Paletit ovat `themes/`-
hakemistossa; tee pysyvät värimuutokset sinne. Muutokset näkyvät myös nykyisissä
symlinkitetyissä asetuksissa. Super+R lataa reunukset ja manuaalisen lukituksen;
paneeli, tausta ja joutoajan lukitus päivittyvät seuraavassa Mango-istunnossa.
Gruvbox Black vaihtaa myös Super+D- ja Super+Z-hakujen sekä makon värit.
Muilla teemoilla käytetään Rofin ja makon omia oletusasetuksia.

Portaaliasetus koskee vain Mangoa. Näyttöjen resoluutio ja skaalaus käyttävät
automaattisia oletuksia; säädä tarvittaessa ensimmäisen kirjautumisen jälkeen.
