"""
Empirical test bench of the pilot (options 1 and 3).
Run:  python3 bench/bench.py   -> writes bench/results.json and PNG figures.
"""
import json, math, random, time
from itertools import combinations
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

random.seed(20261216)
OUT = {}

# ---------------------------------------------------------------- Option 1
def is_sidon(S):
    d = set()
    S = sorted(S)
    for i in range(len(S)):
        for j in range(i):
            x = S[i] - S[j]
            if x in d:
                return False
            d.add(x)
    return True

def maximal_sidon(N, order):
    """Extends in the given order until nothing else fits (maximal Sidon set in [1,N])."""
    A, diffs = [], set()
    for x in order:
        nd = [abs(x - a) for a in A]
        if len(set(nd)) == len(nd) and not (set(nd) & diffs):
            A.append(x); diffs.update(nd)
    return sorted(A), diffs

def greedy_disjoint(N, forbidden, restarts=30):
    """Largest Sidon B in [1,N] with (B-B)∩forbidden=∅ by randomized greedy with restarts."""
    best = []
    for r in range(restarts):
        order = list(range(1, N + 1))
        if r: random.shuffle(order)
        B, dB = [], set()
        for x in order:
            nd = [abs(x - b) for b in B]
            if len(set(nd)) == len(nd) and not (set(nd) & dB) and not (set(nd) & forbidden):
                B.append(x); dB.update(nd)
        if len(B) > len(best):
            best = sorted(B)
    return best

def max_crosscorr(A, B):
    """max_t |A ∩ (B+t)| over all integer shifts (aperiodic)."""
    SA = set(A); m = 0
    for t in range(-max(B) - 1, max(A) + 2):
        m = max(m, sum((b + t) in SA for b in B))
    return m

def max_autocorr(A):
    SA = set(A); m = 0
    for t in range(1, max(A) + 1):
        m = max(m, sum((a + t) in SA for a in A))
    return m

op1 = []
for N in [100, 200, 500, 1000, 2000, 5000]:
    for kind in ["mian-chowla", "aleatorio"]:
        order = list(range(1, N + 1))
        if kind == "aleatorio": random.shuffle(order)
        A, dA = maximal_sidon(N, order)
        t0 = time.time()
        B = greedy_disjoint(N, dA, restarts=10 if N >= 2000 else 30)
        dt = time.time() - t0
        assert is_sidon(A) and is_sidon(B)
        cc = max_crosscorr(A, B); ac = max_autocorr(B)
        L = math.log(math.log(N)); bound = math.sqrt(L / math.log(L)) if L > math.e else float("nan")
        op1.append(dict(N=N, tipo_A=kind, tam_A=len(A), sqrtN=round(math.sqrt(N), 1),
                        tam_B_greedy=len(B), cota_teorica_orden=round(bound, 2),
                        max_corr_cruzada=cc, max_autocorr_B=ac, segundos=round(dt, 2),
                        B_ejemplo=B[:12]))
        print("op1", op1[-1])
OUT["opcion1_sidon"] = op1

# ---------------------------------------------------------------- Option 3
def is_prime(n):
    if n < 2: return False
    for q in [2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37]:
        if n % q == 0: return n == q
    d, s = n - 1, 0
    while d % 2 == 0: d //= 2; s += 1
    for a in [2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41]:
        x = pow(a, d, n)
        if x in (1, n - 1): continue
        for _ in range(s - 1):
            x = x * x % n
            if x == n - 1: break
        else: return False
    return True

def least_nonresidue(p):
    a = 2
    while pow(a, (p - 1) // 2, p) != p - 1: a += 1
    return a

PRIMES = {
    "P-256 (NIST)": 2**256 - 2**224 + 2**192 + 2**96 - 1,
    "secp256k1 (Bitcoin)": 2**256 - 2**32 - 977,
    "Curve25519 / Ed25519": 2**255 - 19,
    "P-384 (NIST)": 2**384 - 2**128 - 2**96 + 2**32 - 1,
    "P-521 (NIST)": 2**521 - 1,
    "BN254 (base)": 21888242871839275222246405745257275088696311157297823662689037894645226208583,
    "BLS12-381 (base)": int("1a0111ea397fe69a4b1ba7b6434bacd764774b84f38512bf6730d2a0f6b0f6241eabfffeb153ffffb9feffffffffaaab", 16),
    "Goldilocks (2^64-2^32+1)": 2**64 - 2**32 + 1,
    "BabyBear (15·2^27+1)": 15 * 2**27 + 1,
    "Mersenne-31 (2^31-1)": 2**31 - 1,
}
op3 = []
for name, p in PRIMES.items():
    assert is_prime(p), name
    n = least_nonresidue(p); B = int(math.log(p) ** 2)
    op3.append(dict(primo=name, bits=p.bit_length(), p_mod_8=p % 8, n_p=n,
                    presupuesto_LLS=B, holgura=round(B / n, 1)))
    print("op3", op3[-1])

# random 256-bit primes: observed worst case
worst = (0, None); hist = {}
for _ in range(2000):
    while True:
        p = random.getrandbits(256) | (1 << 255) | 1
        if is_prime(p): break
    n = least_nonresidue(p); hist[n] = hist.get(n, 0) + 1
    if n > worst[0]: worst = (n, p)
OUT["opcion3_curvas"] = op3
OUT["opcion3_aleatorios_256b"] = dict(muestras=2000, histograma=dict(sorted(hist.items())),
    peor_n_p=worst[0], presupuesto_LLS=int(math.log(2**256) ** 2))
print("op3 random", OUT["opcion3_aleatorios_256b"])

# NTT: least prime p ≡ 1 (mod 2^k) against the Bach–Sorenson bound 2(q ln q)^2
ntt = []
for k in [10, 12, 16, 20, 24, 28, 32]:
    q = 2 ** k; m = 1
    while not is_prime(m * q + 1): m += 1
    p = m * q + 1; bs = 2 * (q * math.log(q)) ** 2
    ntt.append(dict(k=k, menor_primo=p, bits=p.bit_length(), cota_BS_bits=round(math.log2(bs), 1)))
OUT["opcion3_ntt"] = ntt
print("ntt", ntt)

json.dump(OUT, open("bench/results.json", "w"), indent=1, ensure_ascii=False)

# ---------------------------------------------------------------- Figures
fig, ax = plt.subplots(figsize=(7, 4))
kind_label = {"mian-chowla": "Mian–Chowla", "aleatorio": "random"}
for kind, mk in [("mian-chowla", "o-"), ("aleatorio", "s--")]:
    rows = [r for r in op1 if r["tipo_A"] == kind]
    ax.plot([r["N"] for r in rows], [r["tam_B_greedy"] for r in rows], mk, label=f"|B| greedy (A {kind_label[kind]})")
ax.axhline(2, color="k", ls=":", label="practical theoretical guarantee (≈ constant at these scales)")
ax.set_xscale("log"); ax.set_xlabel("N (range of positions)"); ax.set_ylabel("size of the new word B")
ax.set_title("Option 1 · new word with no shared differences")
ax.legend(fontsize=8); ax.grid(alpha=.3); fig.tight_layout(); fig.savefig("bench/op1.png", dpi=150)

fig, ax = plt.subplots(figsize=(7, 4))
names = [r["primo"] for r in op3]
ax.barh(names, [r["presupuesto_LLS"] for r in op3], color="#cfd8e3", label="guaranteed budget floor((ln p)^2)")
ax.barh(names, [r["n_p"] for r in op3], color="#1f5fa8", label="actual n_p")
ax.set_xscale("log"); ax.set_xlabel("tested candidates (log scale)")
ax.set_title("Option 3 · least nonresidue vs guaranteed bound")
ax.legend(fontsize=8, loc="lower right"); fig.tight_layout(); fig.savefig("bench/op3.png", dpi=150)
print("ok")
