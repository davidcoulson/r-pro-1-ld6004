"""Drop the LD2450 from Apollo's R_PRO-1 Core.yaml: its uart, its ld2450: block and every
'- platform: ld2450' list entry. Text-level so the vendor's comments and order survive."""
import re, sys
src = open(sys.argv[1]).read().splitlines(keepends=True)
out, i = [], 0
def indent(l): return len(l) - len(l.lstrip())
while i < len(src):
    l = src[i]
    s = l.strip()
    if s in ("- platform: ld2450", "- id: uart_ld2450") or l.startswith("ld2450:"):
        base = indent(l)
        top = l.startswith("ld2450:")
        i += 1
        # skip the entry: lines indented deeper than its dash (or than column 0 for the top block)
        while i < len(src) and (not src[i].strip() or indent(src[i]) > base or (not top and indent(src[i]) == base + 2 and not src[i].lstrip().startswith("-"))):
            i += 1
        continue
    out.append(l); i += 1
txt = "".join(out)
assert "2450" not in txt, [l for l in txt.splitlines() if "2450" in l][:5]
open(sys.argv[2], "w").write(txt)
