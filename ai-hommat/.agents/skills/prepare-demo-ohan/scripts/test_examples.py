"""Regression checks for the two reference decks. Run from this skill directory."""
import argparse
import re
from pathlib import Path

from playwright.sync_api import sync_playwright

from build import assemble
from check import BOUNDS, SIZES

ROOT = Path(__file__).resolve().parents[1]


def load(page, name):
    source = ROOT / "examples" / name
    html = source.read_text(encoding="utf-8")
    assert assemble(html) == html, f"Refresh {name} after changing the engine"
    assert "data-mermaid>" in html and "data:image/svg+xml;base64," in html
    page.goto(source.as_uri())


def bi(page):
    load(page, "bi.html")
    page.evaluate("deck.show(4)")
    for role, expected in enumerate([[19000, 13000, 6000], [11000, 7000, 4000], [8000, 6000, 2000]]):
        page.select_option("#role", index=role)
        for group, total in enumerate(expected):
            page.select_option("#group", index=group)
            rows = page.locator("tbody tr").all_inner_texts()
            assert len(rows) == (1 if role else 2) * (1 if group else 2)
            if role:
                assert all(["", "Pohjoinen", "Etelä"][role] in r for r in rows)
            if group:
                assert all(["", "Erä", "Retki"][group] in r for r in rows)
            assert int(re.sub(r"\D", "", page.inner_text("output"))) == total
            assert not page.evaluate(BOUNDS)
    page.focus("#role")
    page.keyboard.press("Home")
    assert page.is_visible("#scope")
    page.click("#restore")
    assert len(page.locator("tbody tr").all()) == 4
    page.select_option("#role", index=1)
    page.click("#next")
    page.click("#prev")
    assert page.input_value("#role") == "Pohjoinen"
    page.keyboard.press("r")
    assert not page.input_value("#role")


def workflow(page):
    load(page, "workflow.html")
    ids = {p.name[:-5] for p in ROOT.parent.glob("*-ohan") if p.is_dir()}
    text = page.locator(".map code").all_text_contents()
    assert all(any(name in part for part in text) for name in ids)
    page.evaluate("deck.show(3)")
    page.click("#rule button:last-of-type")
    assert page.inner_text("output") == "denied"
    page.keyboard.press("ArrowRight")
    assert page.is_visible("#rule")
    page.keyboard.press("Escape")
    page.keyboard.press("r")
    assert page.inner_text("output") == "approved"
    page.keyboard.press("ArrowRight")
    for index, phrase in enumerate(["O1", "Mira", "Lukitse", "implement", "diffi"]):
        assert page.locator(".route button").nth(index).get_attribute("aria-current") == "step"
        assert phrase in page.inner_text(".handover pre")
        assert not page.evaluate(BOUNDS)
        if index < 4:
            page.locator(".bar button").nth(1).click()
    page.click(".bar button:first-child")
    assert "implement" in page.inner_text(".handover pre")
    page.locator(".route button").nth(2).click()
    assert "Lukitse" in page.inner_text(".handover pre")
    page.click(".bar button:last-child")
    assert "O1" in page.inner_text(".handover pre")


def keyboard(page):
    page.evaluate("""() => {
      const box = document.createElement('div');
      box.innerHTML = '<input type="range"><input type="text"><textarea></textarea><div contenteditable>abc</div>';
      document.querySelector('#process').append(box);
    }""")
    for selector in ["input[type=range]", "input[type=text]", "textarea", "[contenteditable]"]:
        page.focus(selector)
        for key in ["ArrowRight", "End", "Home", "Space", "o", "r", "p"]:
            page.keyboard.press(key)
        assert page.is_visible("#process") and not page.is_visible("dialog")
        assert len(page.context.pages) == 1
        assert "O1" in page.inner_text(".handover pre")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--channel")
    args = parser.parse_args()
    with sync_playwright() as pw:
        browser = pw.chromium.launch(channel=args.channel)
        page = browser.new_page(offline=True)
        page.set_default_timeout(4000)
        for width, height in SIZES:
            page.set_viewport_size({"width": width, "height": height})
            bi(page)
            workflow(page)
            keyboard(page)
            print(width, "OK")
