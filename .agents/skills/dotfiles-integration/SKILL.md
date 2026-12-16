---
name: dotfiles-integration
description: Lisää työkalu dotfilesiin pelkän nimen perusteella, tuo paikalliset asetukset versionhallintaan tai päivitä tai poista sovelluksen linkitykset Windowsissa ja Linuxissa.
---

# Sovelluksen integrointi

Pelkkä sovelluksen nimi tarkoittaa asetusten tuontia ja linkitystä kaikille tuetuille alustoille. Lisää ohjelma oletusasennuksiin vain erillisestä pyynnöstä. Lue repon juuren `AGENTS.md` ja tarkista työpuun lähtötilanne.

## 1. Selvitä käytössä oleva konfiguraatio

- Etsi sovelluksen nykyiset viittaukset reposta, asennettu versio ja paikallisten asetusten todelliset linkkikohteet. Tarkista sovelluksen oma asetushaku ja polkuja muuttavat ympäristömuuttujat näyttämättä salaisuuksia.
- Selvitä Windowsin, Linuxin ja WSL:n polut erikseen. Jos polku, versiotuki tai symlinkkien toiminta on epäselvä, tarkista verkosta kyseisen version virallinen ohje tai lähdekoodi. Kerro lähde ja erota dokumentoitu polku koneella todennetusta.
- Jos sovellusta ei löydy paikallisesti, käytä olemassa olevaa repokonffia tai pyydä puuttuva lähde. Jos kaksi eri asetusta kilpailee samasta kohteesta, selvitä erot ennen korvaamista. Jatka muilla varmennetuilla alustoilla.

## 2. Rajaa siirrettävä sisältö

Tee jokaisesta pysyvästä asetuksesta päätös: yhteinen tiedosto, alustakohtainen tiedosto tai paikalliseksi jäävä tieto. Huomioi teemat, näppäimet, skriptit ja lisäosien määritykset.

- Tarkista sisältö ennen kopiointia. Jätä tunnukset, salasanat, tokenit, istunnot, historia, lokit ja välimuistit koneelle. Jos sama tiedosto sisältää myös salaisuuksia, käytä sovelluksen tukemaa paikallista lisäasetusta tai ympäristömuuttujaa. Ellei erottelu onnistu, jätä tiedosto linkittämättä ja kerro este.
- Linkitä koko hakemisto vain, jos sovellus ei kirjoita sinne konekohtaista tilaa. Muuten linkitä tiedostot yksitellen. Tarkista tarvittavat `.gitignore`-rajaukset myös uusille tiedostoille.
- Kopioi hyväksytyt asetukset repoon ennen linkitystä. Säilytä alkuperäiset käyttöönottoon asti. Jos sovellus korvaa symlinkin tallennuksessa, selvitä tuettu vaihtoehto.

## 3. Kytke ja tarkista

- Windows: lisää `Create-SymlinkSafe`-kutsut tiedostoon `makesymlinks.ps1`. Tarkista syntaksi PowerShellin parserilla. Käyttäjä ajaa skriptin itse.
- Linux ja WSL: käytä `bootstrap.sh`:n `link_config`-funktiota. Tarkista `bash -n bootstrap.sh` ja aja `bash scripts/test-bootstrap.sh` Linuxissa tai WSL:ssä. Varmenna uusien linkkien kohteet ja varmuuskopiot väliaikaisessa HOMEssa. Jos ympäristö puuttuu, ilmoita tarkistuksen rajaus.
- Poistossa pura vanhat linkitysmääritykset ja niitä käyttävät aliakset. Tarkista ennen lähteen poistoa, jäisikö koneelle rikkinäinen linkki. Anna tarvittaessa ohje paikallisen kopion palauttamiseen.
- Päivitä soveltuvat käyttöohjeet ja `docs/tools.md`. Tarkista asetusten rakenne, linkkilähteiden olemassaolo ja Git-muutokset, myös uudet tiedostot.

Kerro lopuksi, mitä linkitetään milläkin alustalla, mitä jäi paikalliseksi ja mitä testattiin. Anna tarvittavat käyttöönottokomennot nykyisen repon täydellä polulla. Käytä Linuxissa käyttäjän omaa profiilia ja `--symlinks-only`-valintaa.
