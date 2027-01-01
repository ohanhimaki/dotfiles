# DiffBandit CLI · Windows x64

## LazyGit ja Neovim

PowerShellin `lgd` käynnistää LazyGitin (0.64+) [lisäasetuksilla](lazygit.yml).
`|` vaihtaa renderöijää (`pager` / `ext-diff`). Jos CLI tai asetustiedosto
puuttuu, `lgd` avaa tavallisen LazyGitin. `lg` säilyy ennallaan.
Kirjoita paikalliset katselmointikommentit itsenäisessä CLI:ssä.

CLI:n `E` avaa vertailun uudessa Neovimissä. Sulje se komennolla `:qa`
palataksesi CLI:hin. Käytä luotetuissa repoissa: testattu CLI-versio
sijoittaa tiedostopolun suoraan Neovim-komentoon.

Neovim toimii ilman CLI:tä ja käyttää oletuksena Luaa. Valinnaisen Rust-
kirjaston voi kokeilla lähdepuussa kääntämisen jälkeen yhdessä PowerShell-
istunnossa. Aloita alla kuvatusta kloonista, jossa on jo `Cargo.lock`.

```powershell
cargo +stable-x86_64-pc-windows-gnu build --release --locked -p diffbandit-ffi
$env:DIFFBANDIT_FFI_LIB = (Resolve-Path .\target\release\diffbandit_ffi.dll).Path
nvim
```

Tarkista `:lua print(require("diffbandit.native").backend())`.
Poista kokeilu istunnosta komennolla `Remove-Item Env:DIFFBANDIT_FFI_LIB`.

## Virallinen Windows-julkaisu

Asenna PowerShell 7:ssä dotfilesin juuresta käyttäjän oikeuksilla.
Tarkista hallitulla työasemalla lupa käyttää GitHubin julkaisutiedostoja.
Skripti tarkistaa [v0.3.0-julkaisun](https://github.com/CoreyKaylor/diffbandit/releases/tag/v0.3.0)
ZIP-paketin SHA256-summan ennen purkua ja tulostaa ohjelman polun.

```powershell
.\experiments\diffbandit\install.ps1
```

Käynnistä haluamassasi Git-repossa. Jälkimmäinen komento näyttää vain
committiin valitut muutokset.

```powershell
$db = "$env:LOCALAPPDATA\dotfiles-experiments\diffbandit\v0.3.0\diffbandit.exe"
& $db
& $db --staged
```

### Paikallinen Windows-korjaus

Jos näppäimet toistuvat vapautettaessa ([#9](https://github.com/CoreyKaylor/diffbandit/issues/9)),
paikallisesti käännetyn rinnakkaisversion voi käynnistää näin:

```powershell
& "$env:LOCALAPPDATA\dotfiles-experiments\diffbandit\v0.3.0-fix1\diffbandit.exe"
```

Asennusskripti asentaa vain virallisen version. Rinnakkaisversion voi poistaa
alla olevilla komennoilla vaihtamalla hakemiston nimeksi `v0.3.0-fix1`.

### Kehitysversion kääntäminen ja päivittäminen

Aja PowerShellissä uudessa työhakemistossa. Tarvitset Gitin, MinGW-w64:n
ja Rustin GNU-työkaluketjun (`rustup toolchain install stable-x86_64-pc-windows-gnu --profile minimal`).

```powershell
git clone --depth 1 https://github.com/CoreyKaylor/diffbandit.git
Set-Location diffbandit
git rev-parse HEAD
cargo +stable-x86_64-pc-windows-gnu build --release --bin diffbandit
```

Käynnistä `target\release\diffbandit.exe --cells` täydellä polulla
repossa, jossa on muutoksia. Paina tiedostopaneelissa `/` ja `x` kerran.
Jos suodatin näyttää `/xx` eikä `x`, lisää tiedoston
`crates/diffbandit-tui/src/main.rs` tapahtumasilmukkaan juuri ennen
`Event::Key(key) => {` -haaraa:

```rust
Event::Key(key) if key.kind == crossterm::event::KeyEventKind::Release => {}
```

```powershell
cargo +stable-x86_64-pc-windows-gnu build --release --locked --bin diffbandit
cargo +stable-x86_64-pc-windows-gnu test --release --locked --bin diffbandit
```

Toista syötetesti. Säilytä toimiva vanha versio erillään ja kopioi vasta
testattu `target\release\diffbandit.exe` hakemistoon `$HOME\projects\bin`.
Kirjaa lähdekoodin commit, sillä `--version` ei yksilöi kehitysversiota.
Pelkkä `diffbandit` vastaa komentoa
`diffbandit --cells --cell-wedges --theme gruvbox-dark --transparent`.
Kopioi kehitysversion [config.toml](config.toml) polkuun
`$env:APPDATA\diffbandit\config.toml`, ellei asetusten polkua ole ohitettu.
Yhdistä asetukset käsin, jos tiedosto on jo olemassa. Julkaisu 0.3.0
ei vielä tue teemavalintaa.

### Virallisen version päivitys ja poisto

Päivitä vaihtamalla skriptin versio ja tarkistettu Windows ZIP -tiiviste
sekä tämän ohjeen polku. Aja skripti uudelleen. Versiot asennetaan rinnakkain.
Poista yksittäinen versio suljettuasi ohjelman:

```powershell
Remove-Item -LiteralPath "$env:LOCALAPPDATA\dotfiles-experiments\diffbandit\v0.3.0\diffbandit.exe"
Remove-Item -LiteralPath "$env:LOCALAPPDATA\dotfiles-experiments\diffbandit\v0.3.0"
```
