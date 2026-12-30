"""Wrap editable slide slots in the current engine. Optional offline Mermaid rendering."""
import argparse
import base64
import os
import re
from pathlib import Path

ENGINE = Path(__file__).resolve().parents[1] / "assets" / "engine.html"
PLOT = re.compile(r'(<script type="text/plain" data-mermaid>(.*?)</script>\s*'
                  r'<img alt="[^"]+")(?: src="data:image/svg\+xml;base64,[^"]*")?>', re.S)


def diagrams(html, bundle, channel):
    from playwright.sync_api import sync_playwright

    with sync_playwright() as pw:
        browser = pw.chromium.launch(channel=channel)
        page = browser.new_page(offline=True)
        page.add_script_tag(path=bundle)
        page.evaluate("""mermaid.initialize({
          startOnLoad:false, securityLevel:'strict', deterministicIds:true,
          deterministicIDSeed:'demo', theme:'base', fontFamily:'Arial',
          themeVariables:{fontSize:'24px',primaryColor:'#edf4fa',primaryTextColor:'#10263c',
            primaryBorderColor:'#174d76',lineColor:'#174d76',secondaryColor:'#fff2d6'},
          flowchart:{htmlLabels:false,curve:'linear',nodeSpacing:28,rankSpacing:48}
        })""")

        def render(match):
            source = match[2].strip()
            if re.search(r'%%\{|^---|^\s*click\b', source, re.M | re.I):
                raise ValueError("Use plain diagram syntax without directives, links or frontmatter")
            svg = page.evaluate("""async source => {
              const {svg}=await mermaid.render('diagram',source);
              const root=new DOMParser().parseFromString(svg,'image/svg+xml').documentElement;
              if(root.localName!=='svg'||!root.hasAttribute('viewBox')||
                 root.querySelector('foreignObject,script,image,a')) throw Error('Expected static SVG');
              root.removeAttribute('style');
              root.removeAttribute('width');
              root.removeAttribute('height');
              // Keep connector lines behind labels, including on dark slides.
              for (const rect of root.querySelectorAll('.edgeLabel rect')) {
                rect.style.setProperty('opacity','1','important');
                rect.style.setProperty('fill','#edf4fa','important');
              }
              return new XMLSerializer().serializeToString(root);
            }""", source)
            data = base64.b64encode(svg.encode()).decode()
            return f'{match[1]} src="data:image/svg+xml;base64,{data}">'

        return PLOT.sub(render, html)


def assemble(source, bundle=None, channel=None):
    shell = ENGINE.read_text(encoding="utf-8")
    for pattern in [r'<html lang="[^"]+">', r'<title>.*?</title>',
                    r'<style id="design">.*?</style>', r'<main>.*?</main>',
                    r'<script id="interactions">.*?</script>']:
        matches = re.findall(pattern, source, re.S)
        if len(matches) != 1:
            raise ValueError(f"Expected one slot: {pattern}")
        shell = re.sub(pattern, lambda _: matches[0], shell, count=1, flags=re.S)
    if '<title></title>' in shell or not re.search(r'<section[ >]', shell):
        raise ValueError("Missing title or slides")
    plots = list(PLOT.finditer(shell))
    if shell.count(' data-mermaid>') != len(plots):
        raise ValueError('Check Mermaid syntax and adjacent <img alt="...">')
    if bundle:
        shell = diagrams(shell, bundle, channel)
    elif any(' src="' not in m[0] for m in plots):
        raise ValueError("Missing diagram: supply --mermaid-js or use an inline SVG")
    return shell


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source", type=Path)
    dest = parser.add_mutually_exclusive_group(required=True)
    dest.add_argument("--out", type=Path)
    dest.add_argument("--refresh", action="store_true", help="Update this authored deck in place")
    parser.add_argument("--mermaid-js", type=Path, help="Local trusted Mermaid browser bundle")
    parser.add_argument("--channel", help="Playwright Chromium channel, e.g. msedge")
    args = parser.parse_args()
    target = args.out or args.source
    if target.resolve() == ENGINE or (args.out and target.exists()):
        parser.error("Choose a fresh output path or --refresh an authored deck")
    source = args.source.read_text(encoding="utf-8")
    bundle = args.mermaid_js or (os.getenv("MERMAID_JS") if PLOT.search(source) else None)
    result = assemble(source, bundle, args.channel)
    target.write_text(result, encoding="utf-8", newline="\n")
