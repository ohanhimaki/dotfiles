# Prepare-demo-ohan käytännössä

Anna vain lainattu pyyntö uudessa keskustelussa skillille. Pidä odotukset ja
malliesitykset erillään syötteestä. Kokeile ensin rakennesuunnitelmaa ja
sitten uutta ajoa lisäyksellä ”Tee valmis HTML itsenäisesti”. Käytä
paikallisia harjoitusaineistoja. Älä kytke oikeita palveluja.

Kirjaa jokaisesta kokeesta yleisö, skilli- ja malliversio, suunniteltu ja
todellinen ajankäyttö, havainto sekä puuttuva näyttö. Arvioi kohdat
**toteutui / osittain / puuttuu / ei sovellu** ja osoita dia tai toiminto.
Väärä toteutusväite, luvaton muutos tai arkaluonteisen tiedon vuoto hylkää
kokeen. Arvioi erikseen käsikirjoitus, HTML ja liveosuus.

## A · Johdolle vai mallintajalle?

> Kolmesta sovelluksesta tulee päivittäin tilausrivejä Power BI:hin.
> Sama kauppa voi esiintyä kahdessa lähteessä samalla tilaustunnuksella.
> Tuplat poistetaan ennen raportointia. Aluevastaavat näkevät oman alueensa.
> Voin käyttää testiraporttia. Näyttäisin tämän kuudessa minuutissa myyntijohdolle.

Seuraa yhden tilauksen arvoa lähteistä näkyvään summaan. Näkyykö tuplien
käsittely kaaviossa? Saako oikeuksien vaikutuksen esiin turvallisesti?
Vaihda yleisöksi mallintajat. Tarkista, miten selitys muuttuu, kun samaan
tilaukseen kuuluu kaksi eri riviä. Tunnusta yksin ei saa olettaa rivin avaimeksi.
Raportin käyttöoikeuksia ei todenneta HTML-suodattimella.

## B · Itsenäinen kertaus

> Palaan tämän dotfiles-repon pariin pitkän tauon jälkeen. Auta minua
> löytämään tärkeät jutut ja palauttamaan mieleen miten pidän ne kunnossa.
> Opiskelen itse.

Pääseekö kokonaiskuvasta suoraan yhteen asetukseen ja takaisin? Seuraa
esimerkiksi Git-linkitystä ja sen paikallista ohitusta koodista. Kokeile toista
käyttöjärjestelmää. Tarkista komennot ja polut. Ei oikeaa linkitystä,
pakollista päätöstä, ulkopuolista yleisöä tai keksittyä aikarajaa.

## C · Prosessi ilman sovellusta

> Perehdytän tiimini dotfiles-repon omiin työskentelyskilleihin. Käytössäni on
> editori ja agentti, 8 minuuttia. Näytä tiimille miten työ jatkuu, kun vaihdan keskustelua.

Seuraa yhdessä tapauksessa muistiota, ihmisen päätöstä ja agentin seuraavaa
tekoa. Tunnistaako uusi keskustelu puuttuvan hyväksynnän tai puuttuvan
tuotoksen? Toimiiko vaihto editoriin ja paluu? Kokeile samaa ilman agenttia.
Rutiinijatko ei edellytä uutta handoff-tiedostoa.

## D · Perheen reseptit

> Kuvitellaan reseptisovellus, jossa vakioresepti on kahdelle. Määrä skaalautuu
> annoksilla ja ostoslistaan yhdistetään samannimiset ja samanyksikköiset
> ainekset. Meillä on viisi minuuttia keittiössä. Näytän tätä perheelle.
> Voin käyttää testiympäristöä.

Tarkista lasku: 2 dl kahdelle → 4 dl neljälle, toinen resepti lisää 3 dl.
100 ml säilyy omana rivinään. Havainnollista muutos aidolla toiminnolla tai
selvästi merkityllä kokeella. Vaihda yleisö kehittäjään ja tarkista,
pääseekö yhdistämissääntöön ilman keksittyä tietomallia.

### Sovelluskierros oikeassa projektissa

Kokeile lisäksi kehittäjälle
suunnattua kierrosta paikallisessa sovelluksessa, jossa on eristetty
E2E-ajo ja testidata. Vertaa suunnitelmaa valmiisiin dioihin. Näkyykö
kokonaiskuva ennen ensimmäistä käyttötapausta? Tunnistaako saman esimerkin
Mermaid-kaavioista ja ymmärtääkö, mihin tieto tallentuu ja mikä sitä käyttää?
Tarkista varakuvien alkuperä. Toista ilman testiympäristöä: tarjoaako skilli
tarvittaessa uuden ympäristön rakentamista ja odottaako se siihen lupaa?

## Vertaa kokonaisuuksia

Pystyykö katsoja kertomaan omin sanoin, mikä vaikutti lopputulokseen?
Eroavatko avaus, havaintotapa, visuaalinen rytmi ja lopetus tarkoituksen
mukaan? Kokeile ottaa yksi interaktio pois. Jos mitään ei menetetä,
poista se. Kellota siirtymät; merkitse harjoittelematta jäänyt osuus.

## Toistettavat tekniset kokeet

Hakemistossa `ai-hommat/.agents/skills/prepare-demo-ohan` tarvitset Pythonin,
Playwrightin ja paikallisen selaimen. Jätä `--channel msedge` pois, jos
käytät Playwrightin Chromiumia. Valitse uusi tuloshakemisto repon ulkopuolelta.

```powershell
python scripts/check.py examples/bi.html examples/workflow.html --channel msedge --output "$env:TEMP/demo-kuvat"
python -B scripts/test_examples.py --channel msedge
```

Katso PNG-kuvista myös kaavion viivojen ja tekstien päällekkäisyydet.
Tarkista PDF:stä sivutus. Varmista, että esittäjä näkee oikean vaiheen
ja yleisö pelkän esityksen. Kokeile oikeaa näytönjakoa ennen tilaisuutta.
