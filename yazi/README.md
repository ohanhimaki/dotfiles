# Yazin paikalliset teemat

Aktiivinen käyttöliittymäteema on `config/theme.toml`. Teemat eivät tarvitse
`ya pkg` -asennusta. Molemmat vaihtoehdot säilytetään `config/themes/`-kansiossa.

Tokyo Night (night), repositorion juuresta:

```bash
cp yazi/config/themes/tokyo-night.toml yazi/config/theme.toml
```

Paluu oletusteemaan (Gruvbox, musta tausta):

```bash
cp yazi/config/themes/gruvbox.toml yazi/config/theme.toml
```

Käynnistä Yazi uudelleen vaihdon jälkeen. PowerShellissä vastaava kopiointi
onnistuu `Copy-Item`-komennolla.

Tiedostoesikatselu käyttää Yazin oletussyntaksiteemaa.

Tokyo Night kopioitiin paketista `BennyOe/tokyo-night`, revisio `8e6296f`
(`https://github.com/BennyOe/tokyo-night.yazi`). Alkuperäiset lisenssit ovat
`config/themes/tokyo-night.LICENSE` ja `config/themes/tokyo-night.LICENSE-tmtheme`.
Paketin README, esikatselukuva ja pakettirekisterin riippuvuudet poistettiin;
paikalliset kopiot eivät päivity `ya pkg` -komennolla.
