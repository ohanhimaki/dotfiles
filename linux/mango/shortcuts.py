"""Show the searchable Mango shortcut table without executing selections."""

from pathlib import Path
import subprocess


def rows():
    readme = Path(__file__).resolve().with_name("README.md")
    table = readme.read_text().split("| Pikanäppäin | Toiminto |\n", 1)[1]
    for line in table.splitlines()[1:]:
        if not line.startswith("|"):
            break
        keys, description = line.strip("|").split("|")
        yield f"{keys.strip():<26}  {description.strip()}"


if __name__ == "__main__":
    subprocess.run(
        ["rofi", "-dmenu", "-i", "-p", "Pikanäppäimet", "-theme", "gruvbox-black",
         "-theme-str", "window { width: 85%; } listview { lines: 16; }"],
        text=True, input="\n".join(rows()), stdout=subprocess.DEVNULL,
    )
