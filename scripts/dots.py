"""Daily dotfiles sync and local Git overview. Requires Python 3.10+."""

import os
import subprocess
import sys
from concurrent.futures import ThreadPoolExecutor
from datetime import datetime
from pathlib import Path

HOME = Path.home()
ROOT = HOME / "dotfiles"
WINDOWS = os.name == "nt"
WSL = bool(os.getenv("WSL_DISTRO_NAME")) and not WINDOWS
LABEL = "Windows" if WINDOWS else "WSL" if WSL else "Linux"


def run(command, timeout=5):
    return subprocess.run(
        command, stdin=subprocess.DEVNULL, capture_output=True, check=True,
        encoding="utf-8", errors="replace", timeout=timeout,
        env={**os.environ, "GIT_TERMINAL_PROMPT": "0", "GCM_INTERACTIVE": "never"},
    ).stdout.strip()


def git(repo, *args):
    return run(["git", "--no-optional-locks", "-C", str(repo), *args])


def changes(repo):
    return git(repo, "status", "--porcelain", "--untracked-files=normal").splitlines()


def fast_forward(repo, target):
    head = git(repo, "rev-parse", "HEAD")

    def paths(*args):
        names = subprocess.check_output([
            "git", "-C", str(repo), "diff", "--no-renames", "--name-only", "-z", *args, "--"
        ], timeout=5)
        return set(names.split(b"\0")) - {b""}

    # Git accepts identical incoming changes in the index, but not unstaged ones.
    overlap = paths(head, target) & paths()
    if overlap:
        if overlap & (paths(target) | paths("--cached")):
            return False
        files = [os.fsdecode(name) for name in overlap]
        git(repo, "--literal-pathspecs", "restore", "--staged", f"--source={target}", "--", *files)
    try:
        git(repo, "merge", "--ff-only", "--no-autostash", "--no-overwrite-ignore", target)
    except subprocess.SubprocessError:
        if overlap and git(repo, "rev-parse", "HEAD") == head:
            git(repo, "--literal-pathspecs", "restore", "--staged", f"--source={head}", "--", *files)
        return False
    return True


def sync(repo, offline):
    if not (repo / ".git").exists():
        return "Klooni puuttuu"
    branch = git(repo, "branch", "--show-current")
    if branch not in ("master", "main"):
        return f"{branch or 'detached HEAD'} – ei päivitystä"
    upstream = git(repo, "for-each-ref", "--format=%(upstream:short)", f"refs/heads/{branch}")
    if upstream != f"origin/{branch}":
        return "Tarkista seurattava haara"
    if not offline:
        try:
            git(repo, "fetch", "--quiet", "--no-tags", "origin", f"refs/heads/{branch}")
        except subprocess.SubprocessError:
            return "Haku epäonnistui – tarkista yhteys ja Git-tunnistautuminen"
    target = git(repo, "rev-parse", "@{u}")
    ahead, behind = map(int, git(repo, "rev-list", "--left-right", "--count", f"HEAD...{target}").split())
    dirty = len(changes(repo))
    notes = []
    if dirty:
        notes.append(f"{dirty} paikallista muutosta")
    if ahead:
        notes.append(f"edellä {ahead}")
    if behind:
        notes.append(f"jäljessä {behind}")
    if offline or ahead or not behind:
        return ", ".join(notes) or "Ajan tasalla"
    gitdir = Path(git(repo, "rev-parse", "--absolute-git-dir"))
    if any((gitdir / name).exists() for name in (
        "MERGE_HEAD", "CHERRY_PICK_HEAD", "REVERT_HEAD", "rebase-merge", "rebase-apply",
        "sequencer", "BISECT_LOG",
    )):
        return "Git-operaatio kesken"
    if not fast_forward(repo, target):
        return "Päivitys estyi – tarkista git status · " + ", ".join(notes)
    remaining = len(changes(repo))
    result = f"Päivitetty: {behind} " + ("commit" if behind == 1 else "commitia")
    return result + (f" · {remaining} paikallista muutosta" if remaining else "")


def local(offline):
    try:
        return sync(ROOT, offline)
    except subprocess.SubprocessError:
        return "Git-tarkistus tai päivitys epäonnistui – tarkista git status"


def peer(offline):
    mode = "--local-status" if offline else "--local-sync"
    if WINDOWS:
        try:
            running = run(["wsl.exe", "--list", "--running", "--quiet"])
        except (OSError, subprocess.SubprocessError):
            return "Ohitettu – WSL:n tilaa ei saatu"
        if "Ubuntu" not in running.replace("\0", "").lstrip("\ufeff").splitlines():
            return "Ohitettu – Ubuntu ei ole käynnissä"
        command = ["wsl.exe", "-d", "Ubuntu", "--cd", "~", "--exec",
                   "python3", "dotfiles/scripts/dots.py", mode]
    else:
        command = ["/mnt/c/Windows/System32/WindowsPowerShell/v1.0/powershell.exe",
                   "-NoProfile", "-NonInteractive", "-Command",
                   f'python "$HOME/dotfiles/scripts/dots.py" {mode}; exit $LASTEXITCODE']
    try:
        return run(command, timeout=12)
    except (OSError, subprocess.SubprocessError):
        return "Ei tavoitettu – tarkista klooni ja Python"


def repositories():
    yield ROOT
    projects = HOME / "projects"
    if projects.is_dir():
        for folder in projects.iterdir():
            if not folder.is_dir() or folder.name.startswith(".") or folder.is_symlink():
                continue
            if (folder / ".git").exists():
                yield folder
            else:
                yield from (p.parent for p in folder.glob("*/.git"))


def inspect(repo):
    try:
        status = git(repo, "status", "--porcelain", "--branch").splitlines()
        branch = status[0][3:].split("...")[0]
        last = git(repo, "reflog", "-1", "--format=%gd%x09%s", "--date=unix", "HEAD")
        stamp, subject = last.split("\t", 1)
        return int(stamp.removeprefix("HEAD@{").removesuffix("}")), subject, branch, len(status) - 1
    except (ValueError, subprocess.SubprocessError):
        try:
            return 0, "", git(repo, "branch", "--show-current"), len(changes(repo))
        except subprocess.SubprocessError:
            return 0, "", "Tarkistus epäonnistui", None


def dashboard(offline, only_sync):
    with ThreadPoolExecutor(max_workers=8) as pool:
        current = pool.submit(local, offline)
        other = pool.submit(peer, offline) if WINDOWS or WSL else None
        jobs = {} if only_sync else {
            repo: pool.submit(inspect, repo) for repo in repositories() if repo != ROOT
        }
        print("DOTFILES" + (" · paikallinen tilanne" if offline else ""))
        print(f"  {LABEL:9} {current.result()}")
        if other:
            print(f"  {'WSL' if WINDOWS else 'Windows':9} {other.result()}")
        if only_sync:
            return
        jobs[ROOT] = pool.submit(inspect, ROOT)
        rows = [(job.result(), str(path.relative_to(HOME))) for path, job in jobs.items()]
    print(f"\nVIIMEKSI TYÖN ALLA · {LABEL}")
    for (stamp, subject, _, _), name in sorted(rows, reverse=True)[:5]:
        if stamp:
            date = datetime.fromtimestamp(stamp).strftime("%d.%m. %H:%M")
            print(f"  {date}  {name}  {subject[:72]}")
    pending = [f"  {name}  {branch}  {count if count else '?'}"
               for (_, _, branch, count), name in rows if count != 0]
    if pending:
        print("\nKESKEN · repo / haara / muutoksia")
        print(*sorted(pending), sep="\n")


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    args = sys.argv[1:]
    if args in (["--local-sync"], ["--local-status"]):
        print(local(args == ["--local-status"]))
    elif args in ([], ["sync"], ["status"]):
        dashboard(args == ["status"], args == ["sync"])
    else:
        sys.exit("dots [sync | status]")
