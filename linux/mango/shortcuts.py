"""Show Mango shortcut help or the separate quick menu."""

from pathlib import Path
import subprocess
import sys


def rows():
    readme = Path(__file__).resolve().with_name("README.md")
    table = readme.read_text().split("| Pikanäppäin | Toiminto |\n", 1)[1]
    for line in table.splitlines()[1:]:
        if not line.startswith("|"):
            break
        keys, description = line.strip("|").split("|")
        yield f"{keys.strip():<26}  {description.strip()}"


def quick_menu():
    root = Path(__file__).resolve().parents[2]
    choices = {"Dotfiles": ".", "Mango": "linux/mango/config.conf"}
    result = subprocess.run(
        ["noctalia", "dmenu", "-p", "Avaa"],
        text=True, input="\n".join(choices) + "\n", stdout=subprocess.PIPE,
    )
    target = choices.get(result.stdout.rstrip())
    if result.returncode or target is None:
        return
    subprocess.run(["wezterm", "start", "--cwd", str(root), "--", "nvim", target])


if __name__ == "__main__" and sys.argv[1:] == ["--quick"]:
    quick_menu()
elif __name__ == "__main__":
    subprocess.run(
        ["rofi", "-dmenu", "-i", "-p", "Pikanäppäimet", "-theme", "gruvbox-black",
         "-theme-str", "window { width: 85%; } listview { lines: 16; }"],
        text=True, input="\n".join(rows()), stdout=subprocess.DEVNULL,
    )
