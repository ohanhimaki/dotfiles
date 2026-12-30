# Codex-asennuksen rakenne ja CRLF

## Jatkaminen · 30.12.2026

Codex-asennus siirretty `install_codex`-funktioksi (vaihtoehto A). Repon
laajuinen CRLF-siivous odottaa käyttäjää. Seuraavaksi katselmointi ja commit.

> Lue docs/muutokset/2026-12-30-codex-asennus.md, tarkista muutokset ja
> valmistele commit. Älä commitoi ilman lupaa.

## Havainnot

- CRLF ei koske vain tätä tiedostoa: 234 seurattua tiedostoa (17 `.sh`) on
  työpuussa `w/crlf`, indeksissä LF. Työpuu on luultavasti peräisin ajalta ennen
  `.gitattributes`-tiedoston `eol=lf`-asetusta. `git checkout` ei korjaa, koska
  Git pitää tiedostoja muuttumattomina; tiedosto pitää poistaa ensin.
- Haitta vain, kun skriptiä ajetaan WSL:stä `/mnt/c`-polun kautta. Linux-koneen
  oma klooni saa LF:n.
- Testi `install-codex.sh --update` odotti pelkkää epäonnistumista ja meni läpi
  CRLF-virheellä. Sama koski `go-fedora.sh`:n WSL-estoa.
- `install-codex.sh` toistaa `has_linux_tool`-funktion Windows-polkujen tunnistuksen
  ja jäsentää argumentit erikseen `parse_setup_args`-funktiosta.

## Tehdyt muutokset

| Tehtävä | Tila |
|---|---|
| `install-codex.sh` LF:ksi (poisto + `git checkout`) | Tehty, `w/lf` |
| Testit tarkistavat Codexin ja `go-*.sh`:n virheilmoituksen | Tehty |
| WSL: `/mnt/c`-työpuussa testi kaatuu (CRLF-skriptit), tuoreessa kloonissa muutoksineen läpi | Simuloitu |
| `install_codex` `bootstrap-common.sh`:ään, `install-codex.sh` poistettu (`git rm`), ohje päivitetty | Tehty; WSL-klooni läpi |

## Päätös: ei omaa tiedostoa

Käyttäjä valitsi A:n 30.12. Codex päivittää itsensä, joten `--update` ei koske
Codexia. `linux/BOOTSTRAP-REVIEW.md` on historiallinen muistio, eikä sitä muutettu.

Oman tiedoston perusteet: kohdennettu päivitys (`linux/README.md`), root- ja
Windows-launcher-esto, suora testattavuus.

| Vaihtoehto | Plussat | Miinukset |
|---|---|---|
| A. `install_codex`-funktio `bootstrap-common.sh`:ään (suositus) | Käyttää `has_linux_tool`-funktiota, yksi argumenttijäsennys | Kohdennettu päivitys vaatii ohuen kutsun tai koko bootstrapin |
| B. mise | Sama päivitystapa kuin Ubuntu-pilotissa | mise vain pilotissa; rekisterimerkintää ei todennettu |
| C. npm `@openai/codex` `~/.local`-prefixiin kuten LikeC4 | npm on jo riippuvuus | Noden versio, toinen päivitystapa standalone-asennuksen rinnalle |
| D. Ei asennusta bootstrapissa, vain ohje | Vähiten koodia | Home-profiilin automaattiasennus poistuu |
