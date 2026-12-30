"""Exercise a trusted local deck in Chromium. Optional slide screenshots and PDF."""
import argparse
import re
from pathlib import Path

from playwright.sync_api import sync_playwright

SIZES = [(1280, 720), (1366, 768), (1920, 1080)]
BOUNDS = """() => {
  const stage = document.querySelector('main').getBoundingClientRect();
  const active = document.querySelector('section[data-active]');
  const bad = [];
  for (const el of active.querySelectorAll('*')) {
    const r = el.getBoundingClientRect();
    if (!r.width || !r.height || el.ownerSVGElement) continue;
    if (r.x < stage.x-1 || r.y < stage.y-1 || r.right > stage.right+1 ||
        r.bottom > stage.bottom-48*stage.height/900 ||
        el.scrollWidth > el.clientWidth+2 && el.clientWidth > 0) {
      bad.push(el.tagName + '.' + el.className + ' @ ' + [r.x,r.y,r.right,r.bottom].map(Math.round));
    }
  }
  return bad;
}"""


def check(browser, path, output=None):
    problems = []
    context = browser.new_context(offline=True, reduced_motion="reduce")
    context.on("request", lambda r: problems.append("network request")
               if not r.url.startswith(("file:", "data:", "about:")) else None)
    context.on("weberror", lambda e: problems.append(str(e.error)))
    page = context.new_page()
    page.on("console", lambda m: problems.append(m.text[:160]) if m.type == "error" else None)
    page.set_default_timeout(5000)
    page.goto(path.resolve().as_uri())
    page.evaluate("document.fonts.ready")
    assert page.evaluate("Array.from(document.images).every(i=>i.complete && i.naturalWidth)")
    count = page.locator("main > section").count()
    assert count
    if output:
        output.mkdir(parents=True, exist_ok=True)
    for w, h in SIZES:
        page.set_viewport_size({"width": w, "height": h})
        for i in range(count):
            page.evaluate("i => deck.show(i, Infinity)", i)
            assert page.locator("main > section").nth(i).is_visible()
            bad = page.evaluate(BOUNDS)
            if bad:
                problems.append(f"{w} slide {i+1}: {bad}")
            if output:
                page.screenshot(path=output / f"{path.stem}-{w}-{i+1:02}.png")
    pdf = page.pdf(prefer_css_page_size=True, print_background=True)
    if output:
        (output / (path.stem + ".pdf")).write_bytes(pdf)
    pages = len(re.findall(rb"/Type /Page\b", pdf))
    if pages != count:
        problems.append(f"{pages} PDF pages for {count} slides")
    press = page.keyboard.press
    press("Home")
    with page.expect_popup() as popup:
        press("p")
    remote = popup.value
    remote.wait_for_selector("h1")
    for i in range(count):
        slide = page.locator("main > section").nth(i)
        assert slide.is_visible()
        text = slide.evaluate("s=>s.querySelector('template')?.content.textContent.trim() || '—'")
        assert remote.locator("p").text_content() == text
        if text != "—":
            assert text not in page.locator("body").inner_text()
        steps = slide.evaluate("s=>Math.max(+(s.dataset.stages||1)-1,...Array.from(s.querySelectorAll('[data-step]'),e=>+e.dataset.step))")
        for j in range(steps):
            press("Space")
            assert f"{j+2}/{steps+1}" in remote.locator("h2").inner_text()
            assert not slide.locator(f'[data-step="{j+1}"][data-pending]').count()
        if steps:
            press("ArrowLeft")
            assert f"{steps}/{steps+1}" in remote.locator("h2").inner_text()
            press("r")
            assert f"1/{steps+1}" in remote.locator("h2").inner_text()
            assert slide.locator("[data-pending]").count() == slide.locator("[data-step]").count()
            page.evaluate("i=>deck.show(i, Infinity)", i)
        press("ArrowRight")
    press("Home")
    if count > 1:
        remote.locator("button").last.click()
        assert page.locator("main > section").nth(1).is_visible() or page.locator("[data-active] [data-step], [data-active][data-stages]").count()
    remote.close()
    press("End")
    assert page.locator("main > section").last.is_visible()
    press("?")
    page.locator("dialog li button").first.click()
    assert page.locator("main > section").first.is_visible()
    if count > 1:
        page.click("#next")
        page.click("#prev")
    if page.locator("[data-theme-toggle]").count():
        mode = page.evaluate("document.documentElement.className")
        press("t")
        assert page.evaluate("document.documentElement.className") != mode
        press("t")
    if page.evaluate("document.fullscreenEnabled"):
        press("f")
        page.wait_for_function("!!document.fullscreenElement")
        press("f")
        page.wait_for_function("!document.fullscreenElement")
    context.close()
    print(f"{path.name}: {count} slides, {len(SIZES)} sizes, {pages} pages", flush=True)
    return problems


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("decks", type=Path, nargs="+")
    parser.add_argument("--channel")
    parser.add_argument("--output", type=Path, help="Fresh screenshot directory")
    args = parser.parse_args()
    if args.output and args.output.exists():
        parser.error("Choose a fresh output directory")
    errors = []
    with sync_playwright() as pw:
        chromium = pw.chromium.launch(channel=args.channel)
        for deck in args.decks:
            errors.extend(f"{deck.name}: {msg}" for msg in check(chromium, deck, args.output))
    if errors:
        raise SystemExit("\n".join(errors))
