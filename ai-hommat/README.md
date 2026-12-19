# AI-hommat

Yhteiset agenttiohjeet ja henkilökohtaiset skillit Codexille, Claude Codelle ja
Copilotille sekä OpenCodelle.

- [`shared-instructions.md`](shared-instructions.md) sisältää työkaluille linkitettävät
  yhteiset ohjeet.
- [`.agents/skills`](.agents/skills) sisältää henkilökohtaiset skillit.

## Inspiraatio ja attribuutio

`*-ohan`-skillit ovat henkilökohtaisia, itsenäisesti ylläpidettyjä työnkulkuja.
Useat niistä ovat saaneet vahvaa inspiraatiota
[Matt Pocockin skills-reposta](https://github.com/mattpocock/skills), mutta ne eivät
ole Matt Pocockin virallisia skillejä.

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
Claude Codea varten linkitä tai kopioi tarvittavat skillihakemistot riippuvuuksineen
erikseen `~/.claude/skills/`- tai projektin `.claude/skills/`-hakemistoon.
Säilytä olemassa olevat skillit. OpenCode lukee myös Claude-polkuja, joten
varmista, etteivät saman tunnisteen eri kopiot poikkea toisistaan.

OpenCodessa ja Claude Codessa agentti käyttää skill-työkalua.
[Codex CLI 0.177.3](https://github.com/openai/codex/blob/rust-v0.177.3/codex-rs/ext/skills/src/catalog_prompt.rs#L26-L32)
ohjaa lukemaan luettelon osoittaman `SKILL.md`:n kokonaan. Erota tarkistuksissa
listautuminen, lataaminen ja ohjeen toteutuminen.

Käynnistä orkestrointi, context doctor, tekninen kartoitus ja erillinen handoff itse.
Muut toimitusvaiheet ovat kutsuttavia kyvykkyyksiä. Lataus ei anna työvaltuuksia.
Projektikohtaisen kopion voi valmistella `context-doctor-ohan`-skillillä.

`writing-for-agents-ohan` on lähes suora adaptaatio Matt Pocockin
`writing-for-agents`-skillistä. `teach-ohan` on lähes suora kopio ja
`handoff-ohan`, `retro-ohan` sekä `to-questionnaire-ohan` ovat omia kopioita
vastaavista Matt Pocockin skilleistä pienillä paikallisilla sovituksilla.
`domain-modeling-ohan` säilyttää upstreamin menetelmän, mutta sovittaa artifactien
sijainnit, kielet ja formaatit kohdeprojektin käytäntöihin. Kolmannen osapuolen lähteet
ja lisenssit on kirjattu
[`.agents/THIRD_PARTY_NOTICES.md`](.agents/THIRD_PARTY_NOTICES.md)-tiedostoon.
