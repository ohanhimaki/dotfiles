# Agentic engineering: siirrettävä muutostyö

## Tilannekuva

Teknisesti valmis 19.12.2026. Riippumaton uusintakatselmointi: R01–R08 suljettu.
Ei julkaistu. Julkisen materiaalin hyväksyntä kuuluu käyttäjälle.
Seuraava kokeilu: aja `ai-hommat/evals/README.md`:n luovutuskoe tuoreessa sessiossa.

## Riippumaton katselmointi · Astra High

| ID | Korjattava asia |
|---|---|
| R01 | Skillien lataaminen Codexin omalla mekanismilla |
| R02 | Claude Coden asennuspolut ja projektikopiot |
| R03 | Yritysten määrä saman vian korjauksissa yli sessiorajojen |
| R04 | Muuttuneen vaatimuksen vaikutukset speksiin ja näyttöön |
| R05 | Arkistoinnin molempiin suuntiin osoittavat linkit |
| R06 | Luovutuskokeen täsmälliset polut ja työkalunäyttö |
| R07 | Tavallisen jatkamisen erottaminen erillisestä handoffista |
| R08 | Tehtäväjaon hyväksyntä oppaan esimerkissä |

Ensimmäinen uusintakatselmointi hyväksyi seitsemän korjausta. R03:ssa session
katkeaminen ennen tuloskirjausta saattoi sallia ylimääräisen yrityksen.
Toisella kierroksella lisättiin pysyvä varaus ennen delegointia ja keskeytyksen
vastakoe. Riippumaton tarkistus hyväksyi korjauksen staattisesti.
Rakenteet, linkit ja Codexin listaus tarkistettiin. Käyttäytymiskokeita ei ajettu.

## Yhteinen ymmärrys

Käyttäjä vahvisti yhteisen näkemyksen ja valtuutti orkestroinnin 19.12.2026.
Kehittäjän pitää voida vaihtaa sessiota, työkalua tai toteuttajaa ilman keskusteluhistoriaa.
Pieni korjaus pysyy kevyenä. Työn laatu ja ennakoitava kustannus ohittavat nopeuden.
Ihminen voi ohjata vaihe kerrallaan tai delegoida rajatun kokonaisuuden. Uudet
tuotepäätökset, julkaisu ja ulkoiset kirjoitukset eivät kuulu valtuutukseen.

## Speksi ja hyväksymiskriteerit

Johdettu vahvistetusta rajauksesta orkestrointivaltuudella. Tämä dokumentti on yhteinen
dotfiles- ja ohanhimaki-repoille. Kohteet tunnistetaan repon nimellä ja suhteellisella polulla.

1. Dotfiles: yksi muutoksen tila, päätökset, speksi, tehtävät, näyttö ja kopioitava
   jatko-ohje. Projekti voi määrätä Jiran ensisijaiseksi ja säilytyksen erikseen.
2. Ohjattu ja orkestroitu työ käyttävät samoja kyvykkyyksiä. Katkaise eteneminen
   päätösrajalla, pidä katselmointi erillään korjauksista ja erottele hyväksyntä julkaisusta.
3. Projektin voi alustaa, tarkistaa ja sovittaa tiimille ilman riippuvuutta henkilökohtaisesta
   asennuksesta. Asiakkaan ympäristön reunaehdot ohjaavat teknisiä suosituksia.
4. Ohanhimaki: aloittelijan polku, oma esimerkki, pohjat, tiimityö ja neljä muokattavaa
   kaaviota esikatseluineen toimivat ilman skillien asentamista.
5. Todellinen näyttö, simulaatiot ja myöhemmin kokeiltavat asiat erotetaan toisistaan.

## Tehtävät ja riippuvuudet

| ID | Repo ja tulos | Edellyttää | Tila |
|---|---|---|---|
| T01 | dotfiles: aktivointiselvitys ja suunnittelu | – | valmis |
| T02 | dotfiles: yhteinen muutoskäytäntö ja ohjatut vaiheet | T01 | valmis |
| T03 | dotfiles: viimeistely, retro ja orkestrointi | T02 | valmis |
| T04 | dotfiles: kontekstin tarkistus ja tekninen kartoitus | T02 | valmis |
| T05 | ohanhimaki: oppimateriaali, pohjat ja kuvat | T03, T04 | valmis |
| T06 | molemmat: evalit, katselmointi, retro ja tapauskuvaus | T05 | valmis |

## Päätökset

Matt Pocockin `.agents/invocation.md` ja `CHANGELOG.md` erottavat käyttäjän komennot
ja kutsuttavat kyvykkyydet. Erillisiä komentokuoria ei tarvita. Yhteinen kyvykkyys
omistaa pohjan. Käyttäjä käynnistää orkestroinnin; muu aktivointi ei anna valtuuksia.
OpenCode V2:ssa listalta piilotettu skilli voi silti olla ladattavissa tunnisteella.
Katso työkalukohtaiset lähteet ja tarkistukset: `ai-hommat/README.md`.

## Katselmointi ja näyttö

- Itsekatselmointi. Speksin ohjeet olivat ristiriidassa tehtävien uudelleenavauksesta.
  Speksi osoittaa vaikutukset, tehtäväjako päivittää tehtävät. Paikallisen
  hyväksynnän ja delegoinnin ero täsmennetty. Ulkoiset kirjoitukset pysyvät erillään.
- OpenCode 2.4.3: `change-management-ohan`, `finalize-ohan` ja `retro-ohan`
  ladattiin tässä sessiossa. Orkestrointia sovellettiin käsin sovitun mallin mukaan.
- Codex CLI 0.177.3: `skills/list` löysi kaikki henkilökohtaiset `-ohan`-skillit
  ja väliaikaisen Git-repon `-demo`-kopiot. Ei listausvirheitä. Tämä ei testaa
  mallin valintaa eikä eristettyä asennusta ilman henkilökohtaisia skillejä.
- Pysyvät ohjeet: `ai-hommat/README.md`, `ai-hommat/evals/README.md` sekä
  ohanhimaki-repon `playbook/agentic-engineering/` ja `resources/agentic-engineering/`.

## Retro ja jatko

Aktivoinnin käytännöt erosivat työkaluittain. Jatkossa vertaa nimen näkymistä,
työkalukutsua ja käyttäytymistä erillisinä havaintoina. Ensimmäinen linkkitarkistus
tunnisti vielä puuttuvan esimerkin 07. Tarkista molempien repojen paikalliset
linkit aina kokonaisuuden valmistuttua.

Claude Code ei ollut PATHissa. Käyttäytymiskokeet tuoreissa sessioissa
ja toisen kehittäjän luovutus jäivät myöhemmäksi.
Evalien jatko on kirjattu juuren `BACKLOG.md`:hen.
