/-
  Executable: uses EXACTLY the verified definitions `findNonresidue` and
  `tonelliShanks` (ErdosPilot.*) as run by Lean.
  Decompresses points of real curves and checks y² = x³ + a·x + b.
  Output: one CSV line per case (field names kept as first published;
  see AI_DISCLOSURE.md).
-/
import ErdosPilot.FastPow

open ErdosPilot.Nonresidue ErdosPilot.TonelliShanks ErdosPilot.FastPow

/-- p − 1 = 2^S · Q -/
def split2 (n : Nat) : Nat × Nat := Id.run do
  let mut s := 0
  let mut q := n
  for _ in [0:n.log2 + 1] do
    if q % 2 == 0 && q != 0 then
      s := s + 1; q := q / 2
  return (s, q)

-- Fast versions PROVEN equal to the verified ones (ErdosPilot.FastPow):
--   tonelliShanksFast_eq, findNonresidueFast_eq, fpow_eq
def fastPow {p : Nat} (b : ZMod p) (e : Nat) : ZMod p := fpow b e
def tsFast {p : Nat} (S Q : Nat) (z n : ZMod p) : ZMod p := tonelliShanksFast S Q z n
def findNRFast (p B : Nat) : Option Nat := findNonresidueFast p B

structure Curve where
  name : String
  p : Nat
  a : Int
  b : Nat
  gx : Nat
  gy : Nat

def curves : List Curve := [
  ⟨"P-256", 0xffffffff00000001000000000000000000000000ffffffffffffffffffffffff, -3,
    0x5ac635d8aa3a93e7b3ebbd55769886bc651d06b0cc53b0f63bce3c3e27d2604b,
    0x6b17d1f2e12c4247f8bce6e563a440f277037d812deb33a0f4a13945d898c296,
    0x4fe342e2fe1a7f9b8ee7eb4a7c0f9e162bce33576b315ececbb6406837bf51f5⟩,
  ⟨"secp256k1", 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffefffffc2f, 0, 7,
    0x79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f81798,
    0x483ada7726a3c4655da4fbfc0e1108a8fd17b448a68554199c47d08ffb10d4b8⟩,
  ⟨"P-384", 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffeffffffff0000000000000000ffffffff, -3,
    0xb3312fa7e23ee7e4988e056be3f82d19181d9c6efe8141120314088f5013875ac656398d8a2ed19d2a85c8edd3ec2aef,
    0xaa87ca22be8b05378eb1c71ef320ad746e1d3b628ba79b9859f741e082542a385502f25dbf55296c3a545e3872760ab7,
    0x3617de4a96262c6f5d9e98bf9292dc29f8f41dbd289a147ce9da3113b5f0b8c00a60b1ce1d7e819d7a431d7c90ea0e5f⟩,
  -- Curve25519 in short Weierstrass form (Wei25519); constants derived from A=486662, u=9
  ⟨"Wei25519", 2^255 - 19,
    19298681539552699237261830834781317975544997444273427339909597334573241639236,
    55751746669818908907645289078257140818241103727901012315294400837956729358436,
    19298681539552699237261830834781317975544997444273427339909597334652188435546,
    14781619447589544791020593568409986887264606134616475288964881837755586237401⟩
]

/-- Checks `decompress` on the generator and on arbitrary x (on the curve). -/
def checkCurve (c : Curve) : IO Unit := do
  let p := c.p
  let (S, Q) := split2 (p - 1)
  let B := (Nat.log2 p * 7 / 10 + 1) ^ 2   -- ≥ ⌊(ln p)²⌋ (ln 2 ≈ 0.693)
  match findNRFast p B with
  | none => IO.println s!"{c.name},FALLO_NO_RESIDUO"
  | some z =>
    let zp : ZMod p := (z : ZMod p)
    let a : ZMod p := (c.a : ZMod p)
    let bb : ZMod p := (c.b : ZMod p)
    let x : ZMod p := (c.gx : ZMod p)
    let rhs := x * x * x + a * x + bb
    let y := tsFast S Q zp rhs
    let ok := y * y == rhs
    let yG : ZMod p := (c.gy : ZMod p)
    let matchG := y == yG || y == -yG
    IO.println s!"{c.name},S={S},n_p={z},presupuesto={B},raiz_ok={ok},coincide_Gy={matchG}"
    -- 200 pseudo-random abscissas: the valid ones are decompressed
    let mut valid := 0
    let mut good := 0
    let mut seed : Nat := 0x1234567
    for _ in [0:200] do
      seed := (seed * 6364136223846793005 + 1442695040888963407) % 2^64
      let xr : ZMod p := (seed * 2^128 + seed * 7919 : Nat)
      let r := xr * xr * xr + a * xr + bb
      if fastPow r (p / 2) == 1 then
        valid := valid + 1
        let yr := tsFast S Q zp r
        if yr * yr == r then good := good + 1
    IO.println s!"{c.name},aleatorios_validos={valid},descomprimidos_ok={good}"

/-- Cross-check on a small prime: verified version (`tonelliShanks`, `findNonresidue`)
against the fast one, for all squares of ZMod p. -/
def crossCheck (p : Nat) : IO Unit := do
  let (S, Q) := split2 (p - 1)
  match findNonresidue p 200, findNRFast p 200 with
  | some z, some z' =>
    let mut agree := 0
    let mut total := 0
    for i in [1:p] do
      let n : ZMod p := (i * i : Nat)
      total := total + 1
      let r1 := tonelliShanks S Q (z : ZMod p) n
      let r2 := tsFast S Q (z' : ZMod p) n
      if r1 == r2 && r1 * r1 == n then agree := agree + 1
    IO.println s!"crosscheck p={p},z_verificado={z},z_rapido={z'},coinciden={agree}/{total}"
  | _, _ => IO.println s!"crosscheck p={p},FALLO"

def main : IO Unit := do
  for p in [17, 97, 257, 7681, 12289] do crossCheck p
  for c in curves do checkCurve c
