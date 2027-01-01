# Offline lesson build

Use Node 22+ and a local Edge browser (`TEACH_BROWSER` can specify a Chromium
executable). In a dedicated temporary directory outside both repositories,
install the following from the approved npm registry if absent. Respect local
software policy. These dependencies are for generation only. Remove the scratch
directory to uninstall.

```sh
npm install --ignore-scripts --legacy-peer-deps --no-audit --no-fund @excalidraw/excalidraw@0.18.0 react@18.3.1 react-dom@18.3.1 esbuild@0.28.2 mermaid@11.17.2 playwright-core@1.66.1
node "<skill>/build.cjs" "<scratch>/article.html" "<lesson>"
```

Run Node from the dependency directory. Write a trusted UTF-8 article fragment
in scratch: start with `<h1>Title</h1>` (plain text), use semantic HTML, `aside`
for key conclusions and `details` for optional feedback. No external runtime
assets. Use `<figure>{{diagram:flow.mmd}}<figcaption>…</figcaption></figure>`.
For each marker provide one unique, locally authored input:

- `<lesson>/diagrams/flow.mmd`: Mermaid source, no external URLs or directives.
- `<scratch>/map.json` for `{{diagram:map.excalidraw}}`: an array of Excalidraw
  skeletons for `convertToExcalidrawElements`, e.g.
  `[{"type":"rectangle","x":0,"y":0,"width":200,"height":80,"label":{"text":"API","fontFamily":2}}]`.
  Use fontFamily 2 and generous label spacing. The builder writes the editable
  scene to `<lesson>/diagrams/map.excalidraw`.

The builder creates new files exclusively. For requested updates build in a
fresh staging folder and compare before replacing the agreed files. Only use
trusted inputs: HTML and SVG are active content. Never compile fetched markup.
