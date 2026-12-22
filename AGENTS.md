# Dotfiles-repositorion ylläpito

## Muutostyö

- Kun aloitat tai jatkat monivaiheista työtä, noudata `*-ohan`-prosessiskillien [muutoskäytäntöä](ai-hommat/.agents/skills/change-management-ohan/SKILL.md). Kirjaa hyväksytty rajaus ja tehtävien tila tiedostoon `docs/muutokset/YYYY-MM-DD-aihe.md`. Työn aikaisen muistion voi tallentaa Gitiin, jotta työtä voi jatkaa toisella koneella. Pieni kertakorjaus ei tarvitse muistiota.
- Tarkista muuttunut toiminta ja päivitä sitä kuvaava README tai muu pysyvä ohje. Tee riippumaton katselmointi vain käyttäjän pyynnöstä.
- Kun pakolliset tarkistukset on todennettu ja käyttäjä on hyväksynyt sulkemisen, siirrä pysyvät päätökset käyttöohjeisiin ja jäljellä olevat jatkotoimet `BACKLOG.md`:hen. Poista sitten työn muistio arkistoimatta sitä. Julkaisu vaatii erillisen luvan.

## Ylläpito ja tarkistukset

- Käytä tekstissä LF-rivinvaihtoja, ellei tiedostomuoto edellytä muuta. Tarkista muokatut tiedostot komennolla `git ls-files --eol -- <polut>`: `w/lf` on tavoite ja `w/mixed` tarkoittaa sekoittuneita rivinvaihtoja. Tarkista uudet tiedostot myös ennen committia, kun ne on lisätty indeksiin.

- Juuren `bootstrap.sh` asentaa yhteiset CLI-työkalut Fedoraan, Mint/Ubuntuun ja WSL:ään.
- `linux/go-fedora.sh` ja `linux/go-mint.sh` täydentävät yhteisen bootstrapin työpöytäsovelluksilla. WSL:ssä työpöytäsovellukset asennetaan Windowsiin.
- Vaadi täsmälleen yksi profiili: `-work` tai `-home`, myös `--symlinks-only`-ajossa.
- Molempiin profiileihin kuuluvat kehitys-SDK:t, Rust/tree-sitter ja työpöytäajossa Spotify. Codex asentuu automaattisesti vain `-home`-profiilissa.
- Kitty, screen, tmux, GIMP ja DBeaver eivät kuulu oletusasennuksiin. Älä lisää niitä takaisin ilman käyttäjän pyyntöä.
- Älä poista koneelta jo asennettuja ohjelmia profiilin vaihtuessa. Varmuuskopioi olemassa olevat asetukset ennen symlinkitystä.
- Pidä kirjautumistiedot ja tokenit Gitin ulkopuolella.
- Tarkista Bash-syntaksi ja muuttuneiden toimintojen käyttäytyminen väliaikaisella kotihakemistolla tai simuloiduilla komennoilla. Älä aja täyttä bootstrapia ylläpitokoneella pelkkää testausta varten.
- Kirjaa [BACKLOG.md](BACKLOG.md)-tiedostoon vain jatkotoimet ja konetarkistukset. Merkintä ei valtuuta aloittamaan työtä. Lue asennus- ja distroeroja käsitellessäsi tehtävään liittyvät kohdat.
- Merkitse tarkistus tehdyksi vasta, kun sen tulos on todennettu. Erota simuloitu testi oikealla koneella tehdystä tarkistuksesta.
- Älä aja `makesymlinks.ps1` itse: se poistaa ensin vanhat symlinkit, ja `New-Item -ItemType SymbolicLink` kaatuu ilman admin-oikeuksia tai Developer Modea, jolloin kaikki symlinkit jäävät poistetuksi eikä niitä luoda uudelleen. Pyydä käyttäjää ajamaan se itse elevated PowerShellistä (tai Developer Mode päällä).
- `toolbox/` sisältää itsenäisiä apuskriptejä (esim. palvelinselvitykset). Älä lisää niihin riippuvuuksia muihin dotfiles-tiedostoihin. Kuvaa jokainen funktio comment-based helpillä ja lisää rivi `toolbox/README.md`:n taulukkoon.
