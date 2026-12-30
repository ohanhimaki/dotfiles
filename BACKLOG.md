# Myöhemmin tarkistettavat asiat

## Konekohtainen ~/.gitconfig (30.12.2026)

Simuloitu: WSL:n väliaikaisella HOMElla vanhan symlinkin korvaus, XDG-linkki,
`XDG_CONFIG_HOME`, uusinta-ajo ja `git config --global`:n kirjoitus paikalliseen
tiedostoon. Windowsissa testattu Git for Windowsin XDG-luku ja paikallisen tiedoston
luonti; symlinkin poistohaaraa ei voitu ajaa ilman Developer Modea.

- [ ] Windows-työkone: aja `makesymlinks.ps1`, anna sähköposti, palauta konekohtaiset rivit `~/.gitconfig`:iin ja tarkista `git config --show-origin --list` sekä Azure DevOps -kirjautuminen.
- [ ] Linux-koneet: aja `bootstrap.sh <profiili> --symlinks-only`, aseta `user.email` ja tarkista sama. `gh auth setup-git` kirjoittaa nyt paikalliseen tiedostoon.

## Agenttityön evaluointi (19.12.2026)

- [ ] Kokeile `prepare-demo-ohan`-skilliä seuraavassa oikeassa projektissa:
  [sovelluskierros](ai-hommat/evals/prepare-demo.md#sovelluskierros-oikeassa-projektissa),
  kokonaiskuva, tietomalli ja E2E-ajosta saadut varakuvat.
- [ ] Tarkista `prepare-demo-ohan/scripts/check.py` Playwrightin Chromiumilla.
  Selaimen sisältöturvakäytäntö esti koko näytön `wait_for_function`-tarkistuksen
  yhdessä ajossa. Edge läpäisi esimerkkitestit. Kokeile `html:fullscreen`-valitsinta
  säilyttäen esityksen suojaus.
- [ ] Aja [käyttäytymiskokeet](ai-hommat/evals/README.md) eri kehittäjillä ja
  tuoreissa OpenCode-, Claude Code- ja Codex-sessioissa. Kirjaa versiot ja
  erot aktivoinnissa, projektikopioissa, kustannuksissa ja tuloksissa.
- [ ] Perehdy toistettaviin LLM-evaleihin. Vertaa ensin saman tehtävän useita
  ajoja, vasta sitten automaation hyötyä ja kustannuksia.

## ncdu yhteisessä bootstrapissa (3.11.2026)

- [ ] Fedorassa `ncdu` löytyy. Varmenna vielä hakemiston kartoitus komennolla `ncdu -r /polku`. Tarkista Mintissä ja WSL:ssä asennuksen jälkeen myös `ncdu --version`.

## eza ja bat Bashissa (2.11.2026)

- [ ] Varmenna Mint 22.x:ssä bootstrapin `eza`- ja `bat`-paketit sekä uudessa Bashissa `bat --version`, `ls`, `l`, `ll`, `la`, `lsd` ja `lt`. Tarkista tarvittaessa `~/.local/bin/bat`-linkki `batcat`:iin.

## Handy Fedoralla (22.12.2026)

- [ ] Kun Terran Handy-paketissa on tarvittavat kuvakkeet ja VAD-malli, varmista käynnistys ja Super+H-sanelu järjestelmäpaketilla ilman paikallista kopiota. Poista vasta sitten `linux/mango/handy.sh` ja `linux/mango/repair-handy.sh`, päivitä Mangon käynnistys, pikanäppäin, linkitys ja ohjeet.
- [ ] Siirrä jäljellä olevat Handy-skriptit `linux/handy/`-hakemistoon varsinaisen Handy-integraation yhteydessä.

## MangoWM Fedora 44:llä (13.10.2026)

Käyttäjä vahvisti 1.11.2026 nykyisen Fedora-koneen Mango-käytön sekä lukituksen
ja lepotilan vaikuttavan toimivilta. Muita yksittäisiä tarkistuksia ei käydä nyt
läpi. Kannen sulkemista ja muita alla eriteltyjä tilanteita ei kuitata erikseen
testatuiksi tämän yleishavainnon perusteella.

- [x] Nykyiseltä koneelta luettu Fedora 44, GNOME Wayland, AMD Renoir ja suomi/US-näppäimistö.
- [x] Bash-syntaksi tarkistettu. Väliaikaisella HOMElla simuloitu profiilien vaatiminen, varmuuskopiointi, linkitys ja uusinta-ajo.
- [x] Mango-asetukset linkitetty tämän koneen ~/.config-hakemistoon erillisellä asetusten käyttöönotolla.
- [ ] Varmenna seuraavassa puhtaassa Fedora-asennuksessa `linux/mango/setup-fedora.sh`-skriptin koko pakettiasennus ja Noctalian käynnistys.
- [x] Asennetun Mangon asetustarkistus `mango -c linux/mango/config.conf -p` onnistui; GDM:n `/usr/share/wayland-sessions/mango.desktop` luettu. Käyttäjä kirjautui Mango-istuntoon.
- [ ] Tarkista [Mango + Noctalia -ohjeella](linux/mango/README.md#kuulokkeet-ja-näytönjako) Bluetooth-kuulokkeiden toisto ja uudelleenyhdistäminen sekä selaimessa näytön ja yksittäisen ikkunan jakaminen.
- [ ] Tarkista ulkoisen näytön järjestys ja skaalaus (Super+P), FI/US-vaihto ja WezTerm Mango-istunnossa.
- [x] Virranhallinnan lukutarkistus tässä koneessa: tuned, tuned-ppd, UPower, NetworkManager ja Bluetooth käynnissä; virtaprofiili balanced. Swayidle käynnissä: lukitus 600 s ja ennen lepotilaa. Näytön sammutusta tai joutoajan lepotilaa ei määritelty.
- [ ] Varmenna kannen sulkeminen, lepotilasta palaaminen ja lukituksen toiminta tallennettujen töiden jälkeen. logind käyttää kannelle suspend-oletusta, telakoituna ignore; tapahtumia ei testattu.
- [ ] Lisää akun matalan tason ilmoitukset ja tarkista kriittisen akun toiminta. UPower ilmoittaa critical-action=Sleep, asetuksissa Auto ja toimintaraja 2 %; todellista toimintaa ja horrostuen saatavuutta ei vielä varmennettu.
- [ ] Päätä joutoajan näytön sammutus, lepotila akulla/verkkovirralla ja video-/esitystilojen estot.
- [ ] Varmenna korjattu polkit-agentti oikealla salasanakehotteella; alkuperäinen käynnistyspolku sisälsi ylimääräisen mate-polkit-hakemiston.

## Linux Mint -koneella

`fd`/`fdfind`-yhteensopivuus on toteutettu, mutta oikean Mint-koneen tarkistus on vielä tekemättä.

- [ ] Aja haluamasi profiilin bootstrap ja avaa uusi Bash-istunto.
- [ ] Tarkista `command -v fdfind`, `command -v fd` ja `fd --version`. Jos erillistä `fd`:tä ei ollut, `readlink ~/.local/bin/fd` osoittaa paketista löytyvään `fdfind`:iin.
- [ ] Tarkista `echo "$FZF_DEFAULT_COMMAND"` sekä Ctrl+T, Alt+C ja `fcd` testihakemistossa: tiedosto- ja hakemistohaku toimivat.
- [ ] Tarkista myös `--symlinks-only`-asetukset koneella, jolla on vain `fdfind`: fzf käyttää sitä ilman `fd`-linkkiä.
- [ ] Tarkista Neovimin tiedostohaku ja tree-sitterin toiminta.
- [ ] Tarkista WezTermin asennus, fontti, Spotify sekä kehitys-SDK:t Mintin työpöytäskriptin jälkeen.
- [ ] Tarkista profiilit: `-home` asentaa puuttuvan Codexin, `-work` ohittaa asennuksen. Jo asennettua Codexia ei poisteta.

Kirjaa tähän Mintin versio, käytetty profiili ja tarkistusten tulokset ennen kohtien kuittaamista.

## Bootstrapin päivitystila (10.10.2026)

Mint 22.2:n nykytila luettiin ilman asennuksia. Neovim 0.12.6 ja Codex 0.162.1
löytyvät; WezTerm, sen Nerd Font, Rustup/Cargo, Tree-sitter CLI, Yazi/ya,
wl-clipboard ja jq puuttuvat tarkistetusta ympäristöstä. Spotify löytyy natiivina.
Tarkempi arvio: [linux/BOOTSTRAP-REVIEW.md](linux/BOOTSTRAP-REVIEW.md).

- [x] Simuloitu testi väliaikaisella HOMElla: normaalit ja `--update`-ajot,
  APT/DNF-haarat, x86_64/arm64-latausnimet, home/work-Codex, vanhan Neovimin
  korvaus ja Neovimin puun vaihto sekä palautus kopiointivirheestä.
- [ ] Käyttäjän hyväksymän Mint-asennusajon jälkeen tarkista WezTermin
  käynnistys GNOME Waylandissa / RTX 4060:llä, WebGPU, Nerd Font ja leikepöytä.
- [ ] Tarkista Mintillä `type -a nvim lazygit starship yazi ya codex`,
  versiot ja PATH uudessa Bash-istunnossa; vanhat järjestelmäkopiot säilyvät.
- [ ] Tarkista Mintillä `--update` kahdesti: Neovim käynnistyy, `/opt`-varmuuskopiot
  säilyvät ja .NET 10, Rust ja Tree-sitter toimivat.
- [ ] Käynnistä `nvim`; tarkista `:checkhealth`, Tree-sitter, Mason/LSP ja `:Lazy`.
- [ ] Tarkista Fedora-koneella paketit sekä WezTermin nightly-Copr ja päivitys.
- [ ] Tarkista WSL:ssä Linux-työkalujen etusija Windowsin PATHiin nähden,
  SDK:t ja Codex; WezTerm toimii Windowsin puolella.
- [ ] Tarkista oikealla arm64-koneella Neovim, LazyGit, Yazi, Rust ja .NET 10.

## Mintin NodeSource-yhteensopivuus (11.10.2026)

Käyttäjän oikea Mint 22.2 -ajo `-home --update` pysähtyi APT-vaiheessa:
NodeSourcen `nodejs` oli ristiriidassa erikseen pyydetyn `npm`-paketin kanssa.
Bootstrap asentaa nyt APT-haarassa ensin Node.js:n ja pyytää npm-paketin
vain, jos toimivaa Linux-npm:ää ei tämän jälkeen löydy.

- [x] Simuloitu NodeSource-ristiriita: toimiva npm ohittaa erillisen paketin.
- [x] Simuloitu jakelun Node-asennus ilman toimivaa npm:ää: erillinen npm asennetaan.
- [ ] Uusi oikea Mint-ajo `bash linux/go-mint.sh -home --update` ja Node/npm-versioiden tarkistus.

## Mintin työpöytäpaketit (11.10.2026)

Oikea `-home --update` -ajo pääsi yhteisen bootstrapin loppuun, mutta pysähtyi
työpöytäpakettiin `dconf`, jolla ei ole Mintissä asennusehdokasta.
Mint-skriptin pakettinimi korjattiin `dconf-cli`:ksi; Fedora käyttää edelleen `dconf`:ia.

Paikallisista APT-tiedoista todennettu: `dconf-cli` 0.40.0-4ubuntu0.1 on
jo asennettu ja sillä on asennusehdokas. Työpöytäasennusta ei ajettu tässä tarkistuksessa.

- [ ] Tarkista uusintajossa työpöytäpakettien ja WezTermin asennuksen valmistuminen.

## Yhteiset AI-ohjeet (12.10.2026)

- [x] Simuloitu Linux/WSL-linkitys väliaikaisella HOMElla: kolme ohjetiedostoa, home/work-profiilit, varmuuskopiot, uusinta-ajot ja muiden asetusten säilyminen. Bootstrapin offline-testit ja Bash-syntaksitarkistus läpäisty.
- [ ] Varmenna uudella Windows-koneella valittujen ryhmien WinGet-asennus. Tarkista `makesymlinks.ps1`: Git-identiteetti, GlazeWM:n ja Zebarin ohitus, kolmen AI-ohjetiedoston linkit, varmuuskopiot, oikeudet ja uusinta-ajo.
- [ ] PSFzf 2.2.9:n handlerit eivät olleet profiilin avainkäsittelijöiden näkyvyysalueessa; profiilin Ctrl+T/R- ja Alt+C-kutsut korjattu moduulin sisäiseen näkyvyysalueeseen. Varmenna uudessa Windows PowerShell -istunnossa `Ctrl+T`, `Ctrl+R` ja `Alt+C` (myös ensimmäinen painallus), `Alt+?` sekä Gruvbox-värit.
- [ ] Tarkista Codexissa, Copilot CLI:ssä ja Claude Codessa ohjeiden lataus uudessa keskustelussa sekä ytimekäs oletustyyli. Tarkista, että valittu tyyli säilyy resume- ja compaction-tilanteissa.

## MangoHudin mittaukset Mintissä (15.10.2026)

Oikean Mint-koneen glxgears-testissä jakelun MangoHud 0.6.9.1 lataa
repositorion konffin. CPU-kuormitus, lämpötila ja kellotaajuus näkyvät,
mutta NVIDIA RTX 4060:n mittarit ovat nollassa. Paketin README.Debian
vahvistaa NVML-tuen puuttumisen; XNVCtrl-alustus epäonnistuu Wayland-istunnossa.

Virallista MangoHud 0.8.4 -julkaisua kokeiltiin /tmp-hakemistosta ilman
asennusta: GPU-kuormitus, lämpötila, kellotaajuudet ja VRAM näkyvät.
CPU- ja GPU-teho jäivät nollaan; CPU-tehon alustus raportoi virheen.

- [x] Oikean koneen glxgears-testit: CSV-lokit ja kummankin version testi-ikkunasta otetut kuvat.
- [x] Asennettu virallinen MangoHud 0.8.4 käyttäjäkohtaisesti: `~/.local/share/MangoHud/0.8.4`, käynnistin `~/.local/bin/mangohud` ja käyttäjän Vulkan-layerit. Järjestelmäpaketti ja konffi säilytettiin. Asennus testattiin ensin väliaikaisella kotihakemistolla (varmuuskopiot, kirjastopolut ja shell-syntaksi).
- [x] Asennettu komento raportoi v0.8.4; oikean koneen glxgears/CSV-testi vahvistaa CPU- ja GPU-mittaukset tehoa lukuun ottamatta. Vulkan-instanssin lataustesti vahvistaa käyttäjäkohtaisen 0.8.4-kirjaston valinnan vanhan järjestelmäkirjaston sijaan; pelitesti on erikseen tekemättä.
- [ ] Arvioi käyttäjäkohtaisen natiiviasennuksen päivitystapa. Tämä virallinen julkaisu asennettiin käsin eikä päivity APT:n kautta; bootstrapin gaming-haara käyttää edelleen Flatpak-laajennusta.
- [ ] Varmista Dota 2:ssa CPU- ja GPU-mittarit käyttäjän käynnistysasetuksilla.
  - 16.10.2026 oikean koneen käynnissä olevasta Dotasta luettu `/proc/<pid>/maps`: 0.8.4:n `libMangoHud_shim.so` latautuu, mutta varsinainen Vulkanin `libMangoHud.so` tulee vanhasta järjestelmäpaketista (`/run/host/usr/lib/x86_64-linux-gnu/mangohud/`). Steam pressure-vesselin layer-luettelossa on sekä käyttäjän uusi että järjestelmän vanha 64-bittinen MangoHud samalla layer-nimellä. Käynnistysasetus on `mangohud gamemoderun %command% -novid -prewarm -map dota -processheap -sdlaudiodriver pulse`. Korjaa Vulkan-layerin valinta ja varmista lämpötila pelin uudelleenkäynnistyksen jälkeen; käynnissä olevaan peliin ei tehty muutoksia.
- [ ] Selvitä tarvittaessa erikseen CPU- ja GPU-tehon puuttuvat mittaukset.

## MangoWM-kokeilu Mintissä (15.10.2026)

Vain luku -tarkistus: Mint 22.2 / Ubuntu noble, nykyinen istunto GNOME/Wayland.
Paikallisen APT-indeksin kehityspakettien ehdokkaat: wlroots 0.17.1,
Wayland 1.22.0 ja libinput 1.25.0. MangoWM:n tarkistettu main-haara
(0.18.1) vaatii wlroots 0.20, Wayland >= 1.23.1, libinput >= 1.27.1
ja SceneFX >= 0.5.0. Mitään ei asennettu tai käynnistetty.

- [ ] Selvitä ja testaa erilliseen asennuspolkuun rakennettu, versiolukittu riippuvuusketju Mintille; älä korvaa jakelun Wayland-kirjastoja.
- [ ] Kokeile ensin sisäkkäistä Wayland-ajoa; tarkista terminaali, näppäinsidonnat ja poistuminen ennen erillistä kirjautumisistuntoa.
- [ ] Tarkista näytönohjaimen oikea ajuritila ennen natiivia istuntoa: tämän ympäristön `nvidia-smi` ei saanut yhteyttä ajuriin; syytä ei selvitetty.

## Sovellustarpeet

- [ ] Arvioi DBeaver vasta, kun konkreettinen tietokantatyö sitä edellyttää. Selvitä silloin käyttötarve ja sopiva asennustapa.
- [ ] Arvioi GIMP vasta, kun kuvankäsittelytehtävä sitä edellyttää. Tarkista silloin myös vanhojen `linux/gimp`-asetusten soveltuvuus.

Nämä sovellukset eivät kuulu nykyiseen oletusasennukseen.


## Neovimin healthcheck-korjaukset (17.10.2026)

- [x] Simuloitu väliaikaisella HOMElla: bootstrap asentaa puuttuvan LikeC4 CLI:n käyttäjäprefiksiin, ohittaa olemassa olevan ja päivittää sen --update-ajossa. Bootstrapin offline-testit ja Bash-syntaksi läpäisty.
- [x] Eristetty Neovim-testi simuloiduilla plugineilla: puuttuvien parserien asennus, uusinta-ajon ohitus, työkalujen puuttuminen, Sidekickin statuskäsittelijä ja Tabin expr sekä Roslynin tiedostorajaportti. Lua-syntaksi tarkistettu.
- [x] Tällä koneella LikeC4 CLI asennettu npm:llä ~/.local-prefiksiin. Vanha fork-plugin siirretty varmuuskopioksi ~/.local/share/nvim/likec4.nvim.backup-20261017; sen commit vastasi lockfilea.
- [ ] Käynnistä Neovim uudelleen: vim.pack asentaa puuttuvan LikeC4-pluginin upstreamista. Varmenna lähde ja LikeC4 LSP oikeassa .c4-projektissa.
- [ ] Varmenna uudella koneella parserien oikea lataus/käännös sekä Markdown-renderöinti. Simuloitu testi ei varmista verkkolatauksia.
- [ ] Avaa uusi terminaali ja varmista ulimit -Sn >= 8192. Testaa C#/Razor-projektissa Roslynin tiedostoseuranta, täydennykset ja sisennys sekä Copilot/Sidekick ja kohdennetut healthcheckit.
- [ ] Varmenna LikeC4 CLI:n Node-yhteensopivuus Mint/Fedora/WSL-asennuksissa. npm --engine-strict hylkää liian vanhan Noden; bootstrap käyttää jakelun Node-pakettia.

## Terminaalien Gruvbox

- [ ] Tarkista Windowsissa ja Linuxissa WezTermin läpinäkyvyyden vaihto ja Windows Terminalin profiilit. Kokeile myös muuta kuin mustaa taustaa: tarkista Neovim, OpenCode, Starship, fzf/PSFzf, bat, Yazi, LazyGit ja Herdr sekä valintojen ja ponnahdusikkunoiden kontrasti.

## Dokumentaation tarkistuksessa löydetyt rajat (3.11.2026)

- [ ] Korjaa KDE-kutsuketjun puuttuva `configure-shortcuts.sh` ja vanhat Kitty-/`kwriteconfig5`-oletukset ennen käyttöönottoa. Rajaa `restore_kde.sh` asetustiedostoihin: nykyinen silmukka kopioi myös README:n. Tarkista tämän jälkeen oikealla käytettävällä Plasma-versiolla. Skriptejä ei ajettu dokumentaatiotyössä.
- [ ] Varmenna Neovimin parserien ja Mason-työkalujen ensiasennus Windowsissa ja WSL/Linuxissa sekä Roslynin C#/Razor-täydennys, diagnostiikka ja formatointi oikealla solutionilla. Aiempi headless-testi ohitti asennukset.
- [ ] Varmenna Neovimin DLL-debuggaus ja Roslynin test-CodeLensin ajo/debuggaus oikealla .NET-projektilla. Arvioi Neotestin tarve vasta tämän jälkeen.
