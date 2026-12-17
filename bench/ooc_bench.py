"""
Option 1 · application to optical orthogonal codes (OOC) with λ = 1.
Operational scenario: a code already deployed (existing users) and a new user arrives.
Question: does a new word of weight w fit without interfering (correlation ≤ 1),
without redesigning? Compared against the Johnson bound for OOC (n, w, 1):
|C| ≤ ⌊(n−1)/(w(w−1))⌋.
Also generates certificates (words) that the Lean formalization itself can check.
"""
import json, random
random.seed(7)

def diffs_cyclic(word, n):
    return {(a - b) % n for a in word for b in word if a != b}

def is_ooc_word(word, n):
    d = [(a - b) % n for a in word for b in word if a != b]
    return len(d) == len(set(d))

def greedy_add_word(n, w, used, tries=4000):
    """Searches for a weight-w word whose cyclic difference set avoids 'used'."""
    for _ in range(tries):
        word = [0]
        dset = set()
        cand = list(range(1, n)); random.shuffle(cand)
        for x in cand:
            nd = set()
            ok = True
            for a in word:
                for d in ((x - a) % n, (a - x) % n):
                    if d in used or d in dset or d in nd:
                        ok = False; break
                    nd.add(d)
                if not ok: break
            if ok:
                word.append(x); dset |= nd
                if len(word) == w: return sorted(word), dset
    return None, None

def max_corr_cyclic(A, B, n):
    SA = set(A)
    return max(sum(((b + t) % n) in SA for b in B) for t in range(n))

def max_auto_cyclic(A, n):
    SA = set(A)
    return max(sum(((a + t) % n) in SA for a in A) for t in range(1, n))

rows = []
for n, w in [(127, 3), (255, 4), (511, 4), (1023, 5), (2047, 5), (4095, 6)]:
    johnson = (n - 1) // (w * (w - 1))
    used, code = set(), []
    while True:
        word, d = greedy_add_word(n, w, used)
        if word is None: break
        code.append(word); used |= d
    # exhaustive verification of the guarantees (what the Lean theorems say)
    auto_ok = all(max_auto_cyclic(c, n) <= 1 for c in code)
    cross_ok = all(max_corr_cyclic(a, b, n) <= 1 for i, a in enumerate(code) for b in code[i+1:])
    rows.append(dict(n=n, w=w, cota_johnson=johnson, usuarios_greedy=len(code),
                     eficiencia=round(len(code) / johnson, 2), autocorr_ok=auto_ok,
                     corrcruzada_ok=cross_ok, ejemplo=code[:3]))
    print(rows[-1])

json.dump(rows, open("bench/ooc_results.json", "w"), indent=1, ensure_ascii=False)

# small certificate to check in Lean (n=127, first words)
cert = rows[0]["ejemplo"][:3]
open("bench/ooc_cert.txt", "w").write(repr(cert))
print("cert", cert)

# Figure 3: users added incrementally vs the Johnson bound
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
import numpy as np
r = rows
fig, ax = plt.subplots(figsize=(7, 4))
lab = [f"n={x['n']}\nw={x['w']}" for x in r]
i = np.arange(len(r))
ax.bar(i - 0.2, [x['cota_johnson'] for x in r], 0.4, label="Johnson bound (theoretical maximum)", color="#cfd8e3")
ax.bar(i + 0.2, [x['usuarios_greedy'] for x in r], 0.4, label="Users added one by one without redesign", color="#1f5fa8")
for k, x in enumerate(r):
    ax.text(k + 0.2, x['usuarios_greedy'] + 2, f"{int(x['eficiencia']*100)}%", ha="center", fontsize=8)
ax.set_xticks(i); ax.set_xticklabels(lab, fontsize=8); ax.set_ylabel("codewords (users)")
ax.set_title("Option 1 · OOC λ=1: capacity reached by adding users incrementally")
ax.legend(fontsize=8); ax.grid(axis="y", alpha=.3); fig.tight_layout(); fig.savefig("bench/ooc.png", dpi=150)
