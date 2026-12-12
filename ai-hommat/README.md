# AI-hommat

Yhteiset agenttiohjeet ja henkilökohtaiset skillit Codexille, Claude Codelle ja
Copilotille.

- [`shared-instructions.md`](shared-instructions.md) sisältää työkaluille linkitettävät
  yhteiset ohjeet.
- [`.agents/skills`](.agents/skills) sisältää henkilökohtaiset skillit.

## Inspiraatio ja attribuutio

`*-ohan`-skillit ovat henkilökohtaisia, itsenäisesti ylläpidettyjä työnkulkuja.
Useat niistä ovat saaneet vahvaa inspiraatiota
[Matt Pocockin skills-reposta](https://github.com/mattpocock/skills), mutta ne eivät
ole Matt Pocockin virallisia skillejä.

[orchestrate-ohan](.agents/skills/orchestrate-ohan/SKILL.md) koordinoi hyväksytyt
tehtävät toteutuksesta katselmointiin, korjauksiin, yhteisvarmennukseen ja retroon.
Esimerkki: `Käytä orchestrate-ohan-skilliä ja toteuta hyväksytyt tehtävät subagenteilla.`

`writing-for-agents-ohan` on lähes suora adaptaatio Matt Pocockin
`writing-for-agents`-skillistä. `teach-ohan` on lähes suora kopio ja
`handoff-ohan`, `retro-ohan` sekä `to-questionnaire-ohan` ovat omia kopioita
vastaavista Matt Pocockin skilleistä pienillä paikallisilla sovituksilla.
`domain-modeling-ohan` säilyttää upstreamin menetelmän, mutta sovittaa artifactien
sijainnit, kielet ja formaatit kohdeprojektin käytäntöihin. Kolmannen osapuolen lähteet
ja lisenssit on kirjattu
[`.agents/THIRD_PARTY_NOTICES.md`](.agents/THIRD_PARTY_NOTICES.md)-tiedostoon.
