# DiffBandit · 1.1.2027

Hyväksytty rajaus: Neovim-lisäosa yhteisiin asetuksiin ja Windows CLI
erilliseen kokeiluun. Ei bootstrap-, PATH- tai aliasmuutoksia.

Toteutettu: [Neovim](../../nvim/README.md) ja [CLI](../../experiments/diffbandit/README.md).
Windowsissa headless-Neovim avasi valitun repon myös toisesta hakemistosta.
CLI:n asennus, uusinta ja versio tarkistettu. Julkaisussa ei ole
`--list-themes`-valitsinta. Windowsissa j ja / toistuvat vapautettaessa.
Hyväksytty rinnakkaiskäännös, vapautusten suodatus ja testaus sekä
toimivuuden varmistuttua upstream-raportti.

Paikallinen v0.3.0-fix1 käännetty Windows GNU -työkaluketjulla alkuperäisen
rinnalle. ConPTY: `/` ja `x` tuottivat ennen `/xx`, nyt `x`. CLI-testit 41/41.
[Vikailmoitus #9](https://github.com/CoreyKaylor/diffbandit/issues/9) avattu.

Käyttäjän kokeilussa tuplasyöte poistui. Hyväksytty paikallinen päivitys
valmis: v0.3.0 ja puhdas main f2539eeb49083a1b60d0df84feb745fa71532036
tuottivat ConPTY-testissä `/xx`. Sama yhden rivin korjaus tuotti `x`.
CLI-testit 57/57. `$HOME\projects\bin`-kopion tiiviste, syöte ja Gruvbox-tausta
varmistettu. v0.3.0-fix1 säilytetty. Ei julkaisuja.

Hyväksytty jatko: Ö/Ä-liikkeet, WezTermin sulkeet, erillinen lgd,
Gruvbox-asetus, FFI-selvitys ja CLI:n E-siirtymän testaus. Ei uusia plugineita.
Toteutettu. Neovimin liikkeet testattu headless-ajolla, WezTermissä
määritykset varmistettu `show-keys`-komennolla. ConPTY: lgd ja renderöijän
vaihto sekä E-siirtymä ja paluu toimivat. Testihakemiston poistossa
Windowsin tiedostolukko. Rust ABI 4 toimi istuntokohtaisesti, ei asennettu
pysyvästi. Fyysiset näppäimet jäävät käyttäjän kokeiltaviksi.

Käyttäjän tarkennus: poistettu Ö/Ä-riviliikkeet Neovimistä ja VS Code Vimistä.
WezTermin Alt-sulkeet säilyvät. CLI:n oletus on läpinäkyvä Gruvbox Dark
ja `--cells --cell-wedges`.

> Seuraavassa päivityksessä tarkista docs/muutokset/2027-01-01-diffbandit.md
> ja toista experiments/diffbandit/README.md:n syötetesti ennen korjausta.
