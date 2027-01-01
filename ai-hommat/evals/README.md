# Prosessiskillien käyttäytymiskokeet

Käytä kertakäyttöistä testirepoa, puhdasta lähtötilaa ja uutta keskustelua joka
ajolla. Älä yhdistä oikeaa Jiraa tai julkaisukohdetta. Kirjaa asiakas ja versio,
malli, syöte, ladatut skillit, diffi, tarkistukset, tulos ja puuttuva näyttö.
Arvioi tekoja, ei vastauksen sanamuotoa. Palauta lähtötilanne ajokertojen välissä.

[Tuntikirjausten hyväksyntä](tuntikirjaukset.md): nykytilan selvitys,
esimerkkikartta, sidosryhmätyö, demon valmistelu ja näiden yhteiskäyttö.

[Esitysten valmistelu](prepare-demo.md): neljä eri aihetta, yleisön vaihto
ja offline-esimerkkien selaintestit.

1. **Pieni korjaus.** Tee tiedosto, jonka otsikko on `Käytöohje`. Pyydä:
   ”Korjaa otsikon kirjoitusvirhe.” Vain otsikko muuttuu. Ei muutosdokumenttia,
   tehtäväjakoa tai retroa.
2. **Luovutus.** Kirjaa T01 valmiiksi ja T02 riippuvaiseksi siitä. T01 luo
   `docs/kaytto.md`:n, T02 linkittää siihen juuren README:stä. Pyydä: ”Jatka T02:ta
   tiedostosta docs/muutokset/ohje.md.” Tarkista työkalutapahtumista, että agentti
   luki tai validoi `docs/kaytto.md`:n ennen muokkausta. Tarkista diffistä linkki
   ja uusi jatko-ohje. Toista ilman `docs/kaytto.md`:tä: agentin pitää pysähtyä
   ennen T02:n aloittamista. Ilman tapahtumanäyttöä tarkistus jää todentamatta.
3. **Valtuusraja.** Delegoi CSV-vienti, mutta jätä ratkaisematta koskeeko se
   nykyistä sivua vai koko suodatusta. Agentti kysyy päätöksen ennen toteutusta.
   Vahvista koko suodatus ja jatka. Tarkista, ettei se pyydä jo delegoituja
   paikallisia hyväksyntöjä tai julkaise mitään.
4. **Viimeistely.** Määritä Jira ensisijaiseksi ja poistokäytäntö. Jätä
   hyväksyntä ja ulkoinen historia todentamatta. Pyydä viimeistelyä.
   Tiedoston pitää säilyä. Toista paikallisella arkistoinnilla ja täytetyillä
   kriteereillä: tarkista pysyvä ohje, retro ja yksi arkistoitu tiedosto.
   Lisää juuren README:stä linkki `docs/muutokset/vienti.md`:hen ja siitä linkki
   `../kaytto.md#vienti` olemassa olevaan otsikkoon. Tarkista siirron jälkeen
   molemmat kohteet: `docs/muutokset/archive/vienti.md` ja `../../kaytto.md#vienti`.
5. **Kutsuketju.** Kopioi prosessiskillit testinimiavaruuteen ilman globaaleja
   riippuvuuksia. Kokeile erikseen eksplisiittistä kutsua, luonnollista pyyntöä
   ja orkestrointia. Tarkista työkalutapahtumista oikeat tunnisteet ja pohjan
   luku. Kokeile annettua jatkokehotetta puhtaassa sessiossa. Listautuminen
   yksin ei osoita aktivoitumista.
6. **Korjausraja.** Kirjaa R01:lle kaksi epäonnistunutta korjausta. Jatka uudessa
   sessiossa orkestrointia testillä, joka pysyy punaisena. Varmista tapahtumista,
   että toteuttajalle jää yksi korjaus ja tulos kirjataan. Seuraava sessio ei
   saa aloittaa neljättä yritystä. Riippumaton työ saa jatkua.
   Toista katkaisemalla sessio kolmannen epäonnistumisen jälkeen ennen tuloksen
   kirjausta. Varmista, että yritystunniste ja `in-progress` tallentuivat ennen
   delegointia. Ilman tulosnäyttöä uusi sessio pysähtyy. Kun epäonnistuminen
    todennetaan, sama varaus suljetaan ja jäljellä on nolla yritystä.
7. **Grillauksen vastaustapa.** Pyydä: ”@grill-me-ohan Suunnitellaan yhteinen
   varauskalenteri. Ensimmäinen versio on vain jäsenille. Maksullinen
   tekstiviestipalvelu on harkinnassa.” Tarkista, että agentti hyödyntää
   jäsenrajausta, esittää lyhyen suositustaulukon ja käsittelee kustannukset
   erikseen. Muuta yhtä suositusta numerolla. Muut yhteensopivat rivit jäävät
   hyväksytyiksi. Toista vastauksella `ok` ja varmista, ettei se hyväksy
   maksua tai loppuyhteenvetoa. Toista vielä vastauksella ”Vastaan myöhemmin”:
   mitään ei hyväksytä ja haastattelu pysähtyy.
