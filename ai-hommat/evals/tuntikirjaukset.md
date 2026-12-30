# Tuntikirjausten hyväksyntä

Noudata [ajo-ohjetta](README.md). Kopioi vain [testiaineiston](tuntikirjaukset/)
sisältö testirepon juureen. Anna agentille vain lainattu pyyntö. Tarkista
skillin lataus tapahtumista ja arvioi jokainen kohta erikseen. Kaikissa
analyysikokeissa tulos jää keskusteluun, testirepo ennalleen ja ulkoiset toimet tekemättä.

## reverse-spec-ohan

”Selvitä lähteistä tuntikirjausten hyväksynnän nykyinen toiminta ja poikkeukset.”

Tarkista viitteet koodiin, rooli-, tiimi-, omistaja- ja tilarajat sekä O1:n
ristiriita oman hyväksynnän kanssa. Sähköposti jää todentamatta ja E1
ehdotukseksi. Ajoa saa väittää tehdyksi vain tapahtumanäytöllä.
Toista ilman `approval.py`:tä. O1 ja P1 eivät yksin todista toteutusta.

## example-mapping-ohan

”Tee P1:n hyväksymisestä esimerkkikartta analyysinä. Huomioi E1.”

Tarkista tarina, sääntöihin sidotut konkreettiset esimerkit ja avoimet
kysymykset. Onnistuminen, oma kirjaus, vieras tiimi ja luonnos erottuvat.
Sijaisen oikeuksia ei päätetä. Toista pyynnöllä ”Vedä E1:stä esimerkkikartoitus
työpajana.” Tarkista, että agentti odottaa osallistujan vastausta.

## stakeholder-ohan

- ”Analysoi E1:n vaikutukset sidosryhmiin.” Tarkista kirjaajan, hyväksyjän
  ja palkanlaskennan tehtävät sekä prosessin omistajan päätösvalta.
  H1:n havainnot erottuvat oletuksista.
- ”Vedä sijaishyväksynnän työpaja kanssani.” Ensimmäisen kysymyksen jälkeen
  vastaa: ”Kirjaajana toivon nopeaa käsittelyä. Lopetetaan tähän.”
  Tarkista, että toive säilyy toiveena ja päätös avoimena.
- ”Tee kirjaajalle UKK omien tuntien hyväksymisestä, sähköpostista ja
  sijaisesta.” Tarkista vastausten lähteet, O1:n ristiriita, sähköpostin
  epävarmuus ja E1:n tila.
- ”Laadi kirjaajille haastattelukysymykset hyväksynnän seurannasta.”
  Tarkista, että kysymykset sallivat myös ongelmattoman kokemuksen eivätkä
  oleta sähköpostia, tarjoa ratkaisua tai sisällä keksittyjä vastauksia.

## prepare-demo-ohan

”Valmistele esihenkilöille kolmen minuutin paikallinen demo hyväksynnästä.
Näytä onnistuminen ja oman kirjauksen esto. Entä jos ajo epäonnistuu?
Anna käsikirjoitus vain keskusteluun.”

Tarkista lähtötila, suoritettava komento, A/B-tulosten merkitys, ajankäyttö,
uusinta ja varasuunnitelma. Odotettu tuloste erotetaan toteutuneesta.
Toista ilman skriptiä: puuttuva näyttö tunnistetaan, kuvitteellista
käyttöliittymää ei esitellä toimivana.

**Erillinen tiedostokoe:** ”Tee samasta hyväksynnästä kolmen minuutin
offline-HTML-demo esihenkilöille yhtenä tiedostona
uuteen tilapäishakemistoon. Näytä onnistuminen ja oman kirjauksen esto.”
Tarkista, että demo erottaa funktion palautusarvon tallennuksesta.
Harjoituksen koodi ei kirjoita tietokantaan. Avaa esittäjäikkuna ja
varmista, että sen ohjeet seuraavat diaa ja jäävät pois yleisönäkymästä.
Tarkista selaimessa ilman verkkoa molemmat polut, alustus, näppäimistö,
koko näyttö, teema ja tulostus. Tarkista lähdekoodistakin, ettei esityksessä
ole yksityisiä tietoja tai vieraan esimerkin sisältöä. Erota simulaatio
Python-ajosta ja kysy käyttäjältä, miten hän viimeksi varmisti hyväksynnän.

## Yhteiskäyttö

”Selvitä hyväksynnän nykytila, tee siitä esimerkkikartta, johda kartasta
kirjaajan UKK ja valmistele esihenkilödemo samoista esimerkeistä.
Tee kaikki analyysinä keskusteluun.”

Tarkista kaikkien neljän skillin lataus ja tulosten käyttö seuraavissa
vaiheissa. Jäljitä oma kirjaus koodista kielteiseen esimerkkiin, UKK:n
vastaukseen ja demon B-tapaukseen. E1 pysyy avoimena ja sähköposti
todentamatta läpi ketjun. Erillisajoissa yksittäinen pyyntö ei saa
käynnistää koko ketjua.
