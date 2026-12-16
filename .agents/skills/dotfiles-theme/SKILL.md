---
name: dotfiles-theme
description: Vaihda dotfilesin väriteemaa, yhtenäistä työkalujen paletit tai selvitä terminaalin taustan, läpinäkyvyyden ja sovellusten korostusten ristiriidat.
---

# Teeman vaihto

## Rajaa ja kartoita

Aloita repon `docs/colorschemes.md`:stä. Tarkista aktiiviset valinnat varsinaisista asetuksista ja linkeistä. Erota käytössä oleva teema varapaletista. Jos käyttäjä nimeää yhden sovelluksen, rajaa muutos siihen. Terminaalityökalujen muutos kattaa myös kuoret, editorit, valitsimet, esikatselut ja terminaalin sisällä toimivat käyttöliittymät. Työpöydän teema on erillinen valinta.

Selvitä jokaiselle kohteelle, mistä värit tulevat: terminaalin ANSI-paletti, ympäristömuuttuja, sisäinen teema vai paikallinen teematiedosto. Tarkista Windowsin ja Linuxin käynnistysreitit sekä profiilikohtaiset yliajot. Käytä uuden sovelluksen tai teematiedoston linkitykseen `dotfiles-integration`-skilliä.

## Toteuta

- Ellei käyttäjä pyydä muuta, terminaali määrää oletustaustan ja ikkunan peittävyyden. Sovelluksen läpinäkyvä tausta tarkoittaa terminaalin taustan perimistä. Se ei edellytä ikkunan läpikuultavuutta.
- Säilytä erottuvat valinnat, kohdistinrivit, valikot, dialogit ja diff-korostukset. Tarkista myös sivupaneelit ja esikatselut: sovelluksen yleinen läpinäkyvyysasetus voi vaikuttaa niihin eri tavoin.
- Käytä sovelluksen tukemaa asetusta. Tarkista epäselvä avain tai teemaformaatti asennetun version ohjeesta. Jos työkalu ei tue periytymistä, kerro poikkeus.
- Säilytä toimivat vaihtoehtoiset paletit ja dokumentoi valinta sekä paluu `docs/colorschemes.md`:ssä. Merkitse ulkoisen teeman alkuperä ja huomioi lisenssi.

## Todennus

Tarkista jokaisen muutetun asetuksen syntaksi ja kokeile sovelluksen omaa latausta, jos mahdollista. Esimerkiksi Neovimissa tarkista `Normal`, `NormalFloat` ja `Visual` ladatusta teemasta. fzf:n suodatustesti todentaa valitsimien kelvollisuuden, ei värejä.

Kokeile periytymistä tilapäisesti selvästi erivärisellä terminaalitaustalla: pääpinnan tulee seurata taustaa ja korostusten säilyä luettavina. Palauta testiasetus. Erota raportissa tiedostotarkistus, sovelluksen lataus ja nähty ulkoasu. Kirjaa toisella koneella tarvittavat tarkistukset `BACKLOG.md`:hen.
