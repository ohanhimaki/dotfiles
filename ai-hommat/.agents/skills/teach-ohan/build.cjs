const fs = require('node:fs')
const path = require('node:path')
const local = require('node:module').createRequire(path.resolve('package.json'))
const { chromium } = local('playwright-core')
const read = file => fs.readFileSync(file, 'utf8')
const create = (file, text) => fs.writeFileSync(file, text, { flag: 'wx' })

async function build(page, article, folder) {
  const body = read(article)
  const title = body.match(/<h1>([^<]+)<\/h1>/)?.[1]
  if (!title) throw Error('Expected a plain h1')
  const diagrams = path.join(folder, 'diagrams')
  const scenes = new Map()
  let html = body
  if (body.includes('.mmd}}')) {
    await page.addScriptTag({path: path.resolve('node_modules/mermaid/dist/mermaid.min.js')})
    await page.evaluate(() => mermaid.initialize({startOnLoad:false, securityLevel:'strict',
      flowchart:{htmlLabels:false}, theme:'neutral'}))
  }
  if (body.includes('.excalidraw}}')) {
    const bundle = local('esbuild').buildSync({
      stdin: {resolveDir:process.cwd(), contents:`
        import {convertToExcalidrawElements, exportToSvg, serializeAsJSON} from '@excalidraw/excalidraw'
        window.draw = {convertToExcalidrawElements, exportToSvg, serializeAsJSON}`},
      bundle:true, write:false, define:{'process.env.NODE_ENV':'"production"', 'import.meta.env':'{}'}
    })
    await page.addScriptTag({content:bundle.outputFiles[0].text})
  }
  let id = 0
  for (const [marker, name, ext] of body.matchAll(/\{\{diagram:([\w-]+)\.(mmd|excalidraw)\}\}/g)) {
    const file = path.join(diagrams, `${name}.${ext}`)
    let svg
    if (ext === 'mmd') {
      svg = await page.evaluate(async ([id, code]) => (await mermaid.render(id, code)).svg,
        [`diagram${++id}`, read(file)])
    } else {
      const input = JSON.parse(read(path.join(path.dirname(article), `${name}.json`)))
      const result = await page.evaluate(async input => {
        const elements = draw.convertToExcalidrawElements(input)
        const output = await draw.exportToSvg({elements, appState:{}, files:{}, skipInliningFonts:true})
        return {svg:output.outerHTML, scene:draw.serializeAsJSON(elements, {}, {}, 'local')}
      }, input)
      scenes.set(file, result.scene)
      svg = result.svg
    }
    html = html.replace(marker, () => `<button type="button" aria-label="Suurenna kaavio">${svg}</button>`)
  }
  if (html.includes('{{diagram:')) throw Error('Invalid diagram marker')
  const template = read(path.join(__dirname, 'template.html'))
  if (scenes.size) fs.mkdirSync(diagrams, {recursive:true})
  for (const [file, scene] of scenes) create(file, scene + '\n')
  create(path.join(folder, 'index.html'), template.replace('{{title}}', () => title).replace('{{body}}', () => html))
}

async function main() {
  const exe = process.env.TEACH_BROWSER
  const browser = await chromium.launch(exe ? {executablePath:exe} : {channel:'msedge'})
  try {
    await build(await browser.newPage({offline:true}), ...process.argv.slice(2))
  } finally {
    await browser.close()
  }
}
main().catch(error => { console.error(error.message); process.exitCode = 1 })
