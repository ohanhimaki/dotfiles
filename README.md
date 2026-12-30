# Dotfiles

Omat Windowsin, Fedoran, Mint/Ubuntun ja WSL:n asetukset sekä asennusskriptit.

Bashissa ja PowerShellissä `ocm` käynnistää OpenCode Minin (`opencode mini`).
`ocm -c` jatkaa viimeisintä keskustelua.

## Päiväkatsaus

Aja `dots` PowerShellissä tai Bashissa. Vaatii Gitin ja Python 3.10+:n
(`python` Windowsissa, `python3` Linuxissa). Windowsissa komento tarkistaa
WSL:n Ubuntun vain sen ollessa käynnissä. Molemmissa klooneissa pitää olla `scripts/dots.py`.

- `dots` päivittää dotfiles-kloonit ja näyttää nykyisen ympäristön viisi
  uusinta paikallista Git-tapahtumaa (yksi per repo) sekä keskeneräiset muutokset.
  Haku kattaa `~/dotfiles` ja `~/projects`-hakemiston kaksi ensimmäistä tasoa.
- `dots status` näyttää katsauksen ilman verkkohakua tai päivitystä.
- `dots sync` päivittää vain dotfiles-kloonit.

Automaattipäivitys vaatii `main`- tai `master`-haaran, joka on vain
jäljessä vastaavaa `origin`-haaraa. Komento käyttää fast-forwardia ilman
autostashia. Muutokset eri tiedostoissa eivät estä päivitystä. Jos paikallinen
muokkaus vastaa täsmälleen tulevaa versiota, `dots` hyväksyy sen päivitykseen.
Ristiriidan kohdalla päivitys pysähtyy.
Muut projektit tarkistetaan paikallisesti.

## Dokumentaatio

| Tarve | Ohje |
| --- | --- |
| Työkalujen kuvaukset ja komentomuistio | [Työkalut](docs/tools.md) |
| Agenttien skillit, työnkulut ja demot | [Skillikatalogi ja kartta](ai-hommat/README.md) |
| Linuxin ja WSL:n asennus, profiilit ja valitsimet | [Linux](linux/README.md) |
| Pakettien, SDK:iden ja editorin päivitykset | [Huolto](linux/MAINTENANCE.md) |
| Väriteemojen valinta | [Väriteemat](docs/colorschemes.md) |
| Selvitysskriptit palvelimille | [Toolbox](toolbox/README.md) |
| Koneilla vielä tarkistettavat asiat | [Backlog](BACKLOG.md) |

Tähän repoon kuuluvat dotfiles-asetukset, työkalujen kuvaukset, lyhyet
cheatsheetit ja apuskriptit (`toolbox/`). Laajemmat esimerkit, oppaat ja projektikohtaiset työnkulut kuuluvat
[ohanhimaki/ohanhimaki](https://github.com/ohanhimaki/ohanhimaki)-repoon.
Linkitä sisältö repoista toiseen sen sijaan, että ylläpitäisit samoja ohjeita kahdesti.
Työkalukohtaiset ohjeet ovat asetusten vieressä; `docs/tools.md` toimii hakemistona.

## Käyttöönotto

Asenna ensin Git oman käyttöjärjestelmäsi paketinhallinnalla. Kloonaa repo:

```bash
git clone https://github.com/ohanhimaki/dotfiles.git ~/dotfiles
cd ~/dotfiles
```

### Linux ja WSL

Valitse täsmälleen yksi profiili: `-work` tai `-home`, myös pelkkään linkitykseen.
Molemmat profiilit asentavat kehitys-SDK:t;
Codex asentuu automaattisesti vain home-profiilissa. Profiilin vaihto ei poista ohjelmia.

```bash
# Yhteiset CLI-työkalut ja asetukset, myös WSL:ssä
bash bootstrap.sh -home

# Tai koko natiivi työpöytä: valitse oman jakelusi komento
bash linux/go-fedora.sh -home
bash linux/go-mint.sh -home

# Pelkät yhteiset asetukset ilman asennuksia
bash bootstrap.sh -work --symlinks-only
```

Aja tavallisena käyttäjänä; paketit asennetaan tarvittaessa sudolla.
Olemassa olevat tavalliset asetustiedostot ja hakemistot varmuuskopioidaan ennen
linkitystä. Symlinkit korvataan. WSL:n työpöytäsovellukset asennetaan Windowsiin.
Lisävalinnat ja asennusten sisältö: [Linux-ohje](linux/README.md).

### Git-asetukset

Linkitys vie käyttöjärjestelmän jaetun Git-configin polkuun `~/.config/git/config`
(tai `$XDG_CONFIG_HOME/git/config`). `~/.gitconfig` on koneen oma tavallinen
tiedosto, joka ei ole Gitissä. Linkitys luo sen tarvittaessa ja korvaa vanhan
symlinkin. `git config --global` kirjoittaa siihen, joten Git Credential Managerin
ja `gh auth setup-git`in rivit eivät päädy julkiseen repoon. Laita myös
organisaatiokohtaiset palvelimet ja tunnukset sinne. `~/.gitconfig` luetaan
jaetun tiedoston jälkeen, joten sen asetukset ohittavat jaetut.

Git-asetukset eivät riipu profiilista. Sähköposti asetetaan koneelle:
`git config --global user.email <osoite>`. Windowsin linkitys kysyy sitä,
Linuxin bootstrap muistuttaa, jos se puuttuu.

### Windows

Kloonaa repo hakemistoon `$HOME\dotfiles`. Avaa PowerShell ja valitse
[sovellusryhmät](docs/windows-bootstrap.md) yksi kerrallaan. `y` aloittaa
asennuksen heti, `n` ohittaa ryhmän. WinGet ei päivitä jo asennettuja paketteja.

```powershell
cd ~\dotfiles
.\install.ps1
```

Avaa sitten **PowerShell 7.2+ (`pwsh`) järjestelmänvalvojana tai Developer Mode
päällä**.
GlazeWM:n ja Zebarin asetukset linkitetään automaattisesti.

```powershell
cd ~\dotfiles
.\makesymlinks.ps1
```

Linkitys varmuuskopioi tavalliset asetukset ja vaihtaa eri kohteeseen osoittavat symlinkit.
Virhetilanteessa vanha symlinkki voi olla jo poistettu. Tarkista Gitin käyttäjätiedot,
kohdepolut ja AI-työkalujen organisaatiokäytännöt ennen linkitystä. Skripti luo myös
`~/projects`-junctionin kohteeseen `C:\projects`. Windowsin avoimet tarkistukset ovat
[backlogissa](BACKLOG.md).

WezTerm ja Windows Terminal käyttävät JetBrainsMono Nerd Fontia. Asenna se
erikseen. PowerShellin valinnaiset moduulit saat komennolla
`Install-Module PSFzf, posh-git -Scope CurrentUser`. PSFzf:n pikanäppäimet
`Ctrl+T`, `Ctrl+R` ja `Alt+C` tarvitsevat myös ensimmäisen ryhmän `fzf`:n.

## Omat muutokset

Muokkaa asetuksia niiden omissa hakemistoissa. Linkitetyn asetuksen muutos
sovelluksessa näkyy myös tässä repossa. Katso [Neovimin käyttöohje](nvim/README.md).

Ennen koneenvaihtoa voit pyytää tässä repossa [dotfiles-audit-skilliltä](.agents/skills/dotfiles-audit/SKILL.md)
koko koneen palautettavuuden tarkistusta tai rajattua vertailua.
Esimerkiksi `$dotfiles-audit Tarkista, mitä Git-asetuksia jäisi vain tälle koneelle.`
Skilli raportoi löydökset keskustelussa. Vain erikseen hyväksytyt asetukset siirretään.

Yhteiset AI-ohjeet ja henkilökohtaiset skillit on kuvattu
[ai-hommat/README.md](ai-hommat/README.md)-tiedostossa.
Linkitysskriptit käyttävät `ai-hommat/shared-instructions.md`-tiedostoa Codexin `~/.codex/AGENTS.md`-,
Copilot CLI:n `~/.copilot/copilot-instructions.md`- ja Claude Coden
`~/.claude/CLAUDE.md`-poluissa. Tarkista varmuuskopioista säilytettävät omat ohjeet.
Ohjeiden lataus eri työkaluissa on erillinen [tarkistuskohde](BACKLOG.md).

Kirjautumiset tehdään konekohtaisesti. Pidä tokenit, salasanat ja muut
kirjautumistiedot Gitin ulkopuolella.

Ylläpitokäytännöt: [AGENTS.md](AGENTS.md). Bootstrapin simuloidut tarkistukset:
`bash scripts/test-bootstrap.sh`; älä aja täyttä asennusta pelkkää testausta varten.
