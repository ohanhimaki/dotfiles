# AI-hommat

Yhteiset agenttiohjeet ja henkilökohtaiset skillit Codexille, Claude Codelle ja
Copilotille sekä OpenCodelle.

- [`shared-instructions.md`](shared-instructions.md) sisältää työkaluille linkitettävät
  yhteiset ohjeet.
- [`.agents/skills`](.agents/skills) sisältää henkilökohtaiset skillit.

## Mistä aloitan?

Valitse skilli sen mukaan, mitä tarvitset seuraavaksi. Nuolet näyttävät,
mihin aiemman vaiheen tulosta voi käyttää. Voit aloittaa suoraan demosta.
Kartassa `-ohan` on jätetty nimistä pois.

**Kokeile demoa:** avaa paikallisesti [BI-ratkaisu](.agents/skills/prepare-demo-ohan/examples/bi.html)
tai [AI-avusteinen kehitystyö](.agents/skills/prepare-demo-ohan/examples/workflow.html)
selaimessa. Vertaa alueiden myyntiä tai seuraa yhden säännön matkaa testiksi.
Nuolilla vaihdat vaihetta, `O` avaa sisällön ja ohjeet, `P` avaa esittäjän
ikkunan. Jaa vain yleisöikkuna. Tiedoston vastaanottaja voi lukea myös muistiinpanot.

`prepare-demo-ohan` ehdottaa ensin esityksen rakennetta. Sovelluskierros alkaa
kokonaiskuvasta. Kehittäjälle skilli voi näyttää saman esimerkin arkkitehtuuri-,
tietomalli- ja sekvenssikaavioissa. Se hyödyntää olemassa olevaa eristettyä
E2E-ympäristöä harjoitteluun ja varakuvien ottamiseen. Pyydä erikseen uuden
demokannan tai käynnistimen rakentamista.

Pyydä suoraan valmis esitys, jos haluat sen etenevän itsenäisesti.
Esitykset toimivat ilman verkkoa
yhdestä HTML-tiedostosta. [Rungon ohjeessa](.agents/skills/prepare-demo-ohan/references/engine.md)
on paikallisen Mermaid-renderöinnin ja selaintestien vaatimukset.
[Tuntikirjausharjoituksessa](evals/tuntikirjaukset.md) voit kokeilla kaikkia
neljää skilliä samalla aineistolla. [Demokokeet](evals/prepare-demo.md)
vertaavat eri aiheita ja yleisöjä.

```mermaid
flowchart TD
    subgraph discovery["Miten tämä toimii?"]
        RS[reverse-spec] --> EM[example-mapping]
        DM[domain-modeling] --> EM
    end
    subgraph decisions["Mitä pitää vielä selvittää?"]
        SH[stakeholder] --> Q[to-questionnaire]
        GM[grill-me]
    end
    EM --> SH
    Q -->|Vastaukset| S[to-spec]
    GM --> S
    EM -->|Sovitut säännöt| S
    subgraph delivery["Miten muutos toimitetaan?"]
        S --> T[to-tickets]
        T --> I[implement]
        I --> CR[code-review]
        CR -->|Hyväksytty muutos| F[finalize]
    end
    RS -->|Nykytila| D[prepare-demo]
    SH -->|Kysymykset| D
    I -->|Toteutunut muutos| D
```

### Viisi tapaa käyttää skillejä

| Tilanne | Esimerkkipyyntö OpenCodessa |
|---|---|
| Vanhan sovelluksen haltuunotto | `@reverse-spec-ohan Selvitä, kuka voi korjata hyväksytyn kirjauksen. Vertaa ohjetta koodiin ja näytä lähteet.` |
| Määrittely asiakkaan kanssa | `@example-mapping-ohan Käytä nykytilakuvausta. Etsi tapaus, jossa kaksi kirjausta kohtaavat tasan klo 12. Mikä pitää varmistaa palkanlaskijalta?` |
| Pieni korjaus | `@implement-ohan Korjaa kirjoitusvirhe kirjauksen otsikossa ja tarkista näkymä.` |
| Uusi ominaisuus | `@to-spec-ohan Kirjaa työpajassa sovittu hyväksyntäkierros. Jätä pääkäyttäjän poikkeus avoimeksi.` Hyväksynnän jälkeen voit jakaa työn tehtäviin. |
| Sprinttidemo | `@prepare-demo-ohan Tee viime julkaisutagista HEADiin 15 minuutin demo esihenkilöille. Näytä tavallinen hyväksyntä, hylkäys ja mitä integraatioon välittyy.` |

**Työpaja ilman koodimuutosta:** pyydä `stakeholder-ohan`-skilliä etsimään
nykytilakuvauksesta kysymykset, joihin tarvitaan käyttäjän kokemus. Anna
kysymykset ja esimerkit `prepare-demo-ohan`-skillille. Aloita työpaja pyytämällä
käyttäjää kuvaamaan viimeisin oikea tapaus ennen järjestelmän toiminnan näyttämistä.
Kirjaa erikseen, mitä osallistuja teki ja mitä hän haluaisi muuttaa.

## Skillikatalogi

| Tarve | Skilli | Tuotos tai tehtävä |
|---|---|---|
| Nykytila | [reverse-spec-ohan](.agents/skills/reverse-spec-ohan/SKILL.md) | Lähteistetty kuvaus toiminnasta ja ristiriidoista |
| Käsitteet | [domain-modeling-ohan](.agents/skills/domain-modeling-ohan/SKILL.md) | Sanasto ja arkkitehtuuripäätökset |
| Säännöt | [example-mapping-ohan](.agents/skills/example-mapping-ohan/SKILL.md) | Liiketoimintasäännöt, esimerkit ja avoimet kysymykset |
| Sidosryhmät | [stakeholder-ohan](.agents/skills/stakeholder-ohan/SKILL.md) | Näkökulmat, harjoituspalaveri ja kysymykset |
| Omat päätökset | [grill-me-ohan](.agents/skills/grill-me-ohan/SKILL.md) | Haastattelu, joka paljastaa oletukset |
| Tieto toiselta ihmiseltä | [to-questionnaire-ohan](.agents/skills/to-questionnaire-ohan/SKILL.md) | Vastattava kysely |
| Teknologiavalinnat | [technical-discovery-ohan](.agents/skills/technical-discovery-ohan/SKILL.md) | Teknologioiden ja ajoympäristön kartoitus |
| Määrittely | [to-spec-ohan](.agents/skills/to-spec-ohan/SKILL.md) | Muutosspeksi tai pysyvän ohjeen päivitys |
| Suunnittelu | [to-tickets-ohan](.agents/skills/to-tickets-ohan/SKILL.md) | Hyväksytyn rajauksen tehtäväjako |
| Toteutus | [implement-ohan](.agents/skills/implement-ohan/SKILL.md) | Muutos ja tarkistusten tulokset |
| Katselmointi | [code-review-ohan](.agents/skills/code-review-ohan/SKILL.md) | Riippumattomat havainnot toteutuksesta |
| Esittely | [prepare-demo-ohan](.agents/skills/prepare-demo-ohan/SKILL.md) | Offline-HTML, demopolut ja esittäjän ohjeet |
| Viimeistely | [finalize-ohan](.agents/skills/finalize-ohan/SKILL.md) | Hyväksytyn työn sulkeminen |
| Parantaminen | [retro-ohan](.agents/skills/retro-ohan/SKILL.md) | Työn aikana havaittu kitka ja korjausehdotukset |
| Delegointi | [orchestrate-ohan](.agents/skills/orchestrate-ohan/SKILL.md) | Vahvistetun työn koordinointi |
| Tauon ajaksi | [coffee-break-ohan](.agents/skills/coffee-break-ohan/SKILL.md) | Itsenäinen jatko, kysymykset koottuna yhteen raporttiin |
| Jatkaminen | [change-management-ohan](.agents/skills/change-management-ohan/SKILL.md) | Muutoksen tila, päätökset ja jatkokehote |
| Luovutus | [handoff-ohan](.agents/skills/handoff-ohan/SKILL.md) | Keskustelun tiivistelmä seuraajalle |
| Projektin valmius | [context-doctor-ohan](.agents/skills/context-doctor-ohan/SKILL.md) | Agenttiohjeiden ja projektikopioiden kartoitus |
| Ohjeiden kirjoittaminen | [writing-for-agents-ohan](.agents/skills/writing-for-agents-ohan/SKILL.md) | Skillien ja agenttiohjeiden laadinta |
| Oppiminen | [teach-ohan](.agents/skills/teach-ohan/SKILL.md) | Opetus oman projektin esimerkein |
| Arkkitehtuurikuvaus | [likec4-arkkitehtuurimalli](.agents/skills/likec4-arkkitehtuurimalli/SKILL.md) | LikeC4-mallin ylläpito |
| Konsolisovellukset | [razorconsole-skill](.agents/skills/razorconsole-skill/SKILL.md) | RazorConsolen käyttö |

Taustaa: [Agentic engineering -playbook](https://github.com/ohanhimaki/ohanhimaki/tree/main/playbook/agentic-engineering)
ja [pohjat ja esimerkit](https://github.com/ohanhimaki/ohanhimaki/tree/main/resources/agentic-engineering).

## Käyttö

`@grill-me-ohan` aloittaa tavoitteesta ja rajauksesta. Vastaa suositustaulukkoon
vain poikkeuksilla tai tarkennuksilla, esimerkiksi `3: vain ylläpitäjät`.
Muut rivit hyväksytään samalla. `ok` hyväksyy koko taulukon. Erillisiin
päätöksiin ja loppuyhteenvetoon vastataan erikseen.

[orchestrate-ohan](.agents/skills/orchestrate-ohan/SKILL.md) vie vahvistetun
tarpeen tai hyväksytyt tehtävät viimeistelyyn. Oletus on peräkkäinen suoritus.
Ohjatussa työssä käynnistä yksi vaihe kerrallaan. [Muutoskäytäntö](.agents/skills/change-management-ohan/SKILL.md)
kertoo, miten jatkat toisessa sessiossa. Katso [käyttäytymiskokeet](evals/README.md).

Esimerkki: `@orchestrate-ohan Lue docs/muutokset/vienti.md ja toteuta vahvistettu rajaus viimeistelyyn asti.`

### Aktivointi

| Ympäristö | Käyttäjän kutsu | Agentin valinnan rajoitus |
|---|---|---|
| [OpenCode V2](https://opencode.ai/docs/skills) | `@nimi` | `disable-model-invocation` piilottaa listalta; tunnisteella lataaminen voi onnistua |
| [Claude Code](https://code.claude.com/docs/en/skills) | `/nimi` | `disable-model-invocation: true` |
| [Codex CLI](https://developers.openai.com/codex/skills/) | `$nimi` | `agents/openai.yaml`: `policy.allow_implicit_invocation: false` |

Dotfiles linkittää `~/.agents/skills/`-polun osana `.agents`-hakemistoa.
Codex ja OpenCode löytävät myös projektin `.agents/skills/`-hakemiston.
Claude Code ei lue `~/.agents/skills/`-polkua, joten linkitys linkittää jokaisen
skillin erikseen `~/.claude/skills/`-hakemistoon. Koko hakemistoa ei linkitetä, koska
siellä ovat myös Clauden omat `synced/`- ja `.trash/`-hakemistot. Vanhat kopiot
siirretään hakemistoon `~/.claude/skills-backup-<aika>/`. Uusi skilli näkyy
Claude Codessa, kun linkitys ajetaan uudelleen. Projektikohtaiset skillit kuuluvat
projektin `.claude/skills/`-hakemistoon. OpenCode lukee myös Claude-polkuja, joten
varmista, etteivät saman tunnisteen eri kopiot poikkea toisistaan.

OpenCodessa ja Claude Codessa agentti käyttää skill-työkalua.
[Codex CLI 0.177.3](https://github.com/openai/codex/blob/rust-v0.177.3/codex-rs/ext/skills/src/catalog_prompt.rs#L26-L32)
ohjaa lukemaan luettelon osoittaman `SKILL.md`:n kokonaan. Erota tarkistuksissa
listautuminen, lataaminen ja ohjeen toteutuminen.

Käynnistä orkestrointi, kahvitauko, context doctor, tekninen kartoitus ja erillinen handoff itse.
Muut toimitusvaiheet ovat kutsuttavia kyvykkyyksiä. Lataus ei anna työvaltuuksia.
Projektikohtaisen kopion voi valmistella `context-doctor-ohan`-skillillä.

## Inspiraatio ja attribuutio

`*-ohan`-skillit ovat henkilökohtaisia, itsenäisesti ylläpidettyjä työnkulkuja.
Useat niistä ovat saaneet vahvaa inspiraatiota
[Matt Pocockin skills-reposta](https://github.com/mattpocock/skills), mutta ne eivät
ole Matt Pocockin virallisia skillejä.

`writing-for-agents-ohan` on lähes suora adaptaatio Matt Pocockin
`writing-for-agents`-skillistä. `teach-ohan` sovittaa opetusidean Brainiin:
taustalla syntyy itsenäinen `~/brain/learn-lessons/YYYY-MM-DD-aihe/index.html`.
Kaavioiden teko vaatii [paikalliset työkalut](.agents/skills/teach-ohan/BUILD.md).
Lukemiseen riittää selain.
`handoff-ohan`, `retro-ohan` sekä `to-questionnaire-ohan` ovat omia kopioita
vastaavista Matt Pocockin skilleistä pienillä paikallisilla sovituksilla.
`domain-modeling-ohan` säilyttää upstreamin menetelmän, mutta sovittaa artifactien
sijainnit, kielet ja formaatit kohdeprojektin käytäntöihin. Kolmannen osapuolen lähteet
ja lisenssit on kirjattu
[`.agents/THIRD_PARTY_NOTICES.md`](.agents/THIRD_PARTY_NOTICES.md)-tiedostoon.
