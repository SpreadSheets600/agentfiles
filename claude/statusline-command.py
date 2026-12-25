import json
import os
import subprocess
import sys

try:
    d = json.load(sys.stdin)
except ValueError:
    d = {}


def get(obj, *path):
    for key in path:
        if not isinstance(obj, dict):
            return None
        obj = obj.get(key)
    return obj


def tok(n):
    return f"{n / 1000:.0f}k" if n >= 1000 else str(n)


def dim(s):
    return f"\033[2m{s}\033[0m"


parts = []

model = get(d, "model", "display_name")
effort = get(d, "effort", "level")
if model:
    seg = f"\033[38;5;111m{model}\033[0m"
    if isinstance(effort, str) and effort:
        seg += dim(f" ({effort})")
    parts.append(seg)

used = get(d, "context_window", "used_percentage")
if used is not None:
    left = get(d, "context_window", "remaining_percentage")
    size = get(d, "context_window", "context_window_size")
    ctx = f"ctx {used:.0f}% used"
    if left is not None:
        ctx += f" / {left:.0f}% left"
    if size:
        ctx += f" ({tok(max(size * (100 - used) / 100, 0))} tokens left)"
    parts.append(ctx)

cwd = get(d, "workspace", "current_dir") or get(d, "cwd")
if cwd:
    home = os.path.expanduser("~")
    shown = "~" + cwd[len(home):] if cwd == home or cwd.startswith(home + "/") else cwd
    seg = f"\033[38;5;183m{shown}\033[0m"
    try:
        branch = subprocess.run(
            ["git", "--no-optional-locks", "-C", cwd, "branch", "--show-current"],
            capture_output=True, text=True, timeout=1,
        ).stdout.strip()
    except (OSError, subprocess.SubprocessError):
        branch = ""
    if branch:
        seg += f" \033[38;5;150m({branch})\033[0m"
    parts.append(seg)

cost = get(d, "cost", "total_cost_usd")
if cost is not None:
    parts.append(f"${cost:.2f}")

limits = []
for label, key in (("5h", "five_hour"), ("7d", "seven_day")):
    pct = get(d, "rate_limits", key, "used_percentage")
    if pct is not None:
        limits.append(f"{label} {pct:.0f}%")
pct = get(d, "rate_limits", "spend_limit", "used_percentage")
if pct is not None:
    limits.append(f"spend {pct:.0f}%")
if limits:
    parts.append(" ".join(limits))

print(dim(" | ").join(parts), end="")
