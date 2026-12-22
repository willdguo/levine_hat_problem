import Levine.ChartWalshMixed

/-! Retain the original checked certificate, but evaluate the Walsh
spectra once per price, rather than inside every syndrome bound.
A supplied table is accepted only after exact kernel equality checking. -/
namespace Levine.ChartWalshPrice.Adaptive.Pivot.Mixed.Cached

open ChartWalsh Quotient PhysicalCutMasks.Exterior
open private force force_eq add labels from Levine.ChartWalshSparse
open PhysicalCutMasks RankSeven
open ChartWalshPrice

def tableDecEq : (d : ℕ) → DecidableEq (Table d)
  | 0 => inferInstanceAs (DecidableEq ℤ)
  | d+1 => by
    letI := tableDecEq d
    exact inferInstanceAs (DecidableEq (Table d × Table d))

def spectra (r : ℕ) (w : Plan) : List (Table (r+4)) :=
  w.prices.map fun c => ChartWalsh.spectrum r (profit c)

def fastBound (r : ℕ) (t : Table (r+4)) (m : State) (s : Fin 16) : ℤ :=
  if s = 0 then entry (r+4) t 0 else force (m s) (bandMin (r+4) t s r 0)

def fastPay (r : ℕ) (ts : List (Table (r+4))) (p : FourSubspaces.Index)
    (m : State) (j : ℕ) :=
  ts[j]?.any fun t => decide (0 ≤ add (fastBound r t m) (labels p))

theorem fastPay_eq (r : ℕ) (w : Plan) (p : FourSubspaces.Index) (m : State) (j : ℕ) :
    fastPay r (spectra r w) p m j = pay r w p m j := by
  simp only [fastPay, spectra, List.getElem?_map, pay]
  cases w.prices[j]? <;> rfl

def fastLeaf {r : ℕ} (ts : List (Table (r+4))) (xs : List (Minor r))
    (p : FourSubspaces.Index) (m : State) (j : ℕ) :=
  if j < 256 then fastPay r ts p m j else xs[j/256-1]?.any (fun v => v.blocks p m)

def fastWalk {r : ℕ} (ts : List (Table (r+4))) (xs : List (Minor r))
    (g : Guide) (p : FourSubspaces.Index) : ℕ → State → ℕ → Bool
  | 0, m, i => force (readGuide g i) (fastLeaf ts xs p m)
  | n+1, m, i =>
    force (readGuide g i) fun j =>
      if j < 256 ∨ j % 256 = 0 then fastLeaf ts xs p m j else
        (choices p).all fun a =>
          fastWalk ts xs g p n (branch r (j%256) m a) (j/256 + (choices p).idxOf a)

theorem fastLeaf_eq {r : ℕ} (w : Plan) (xs : List (Minor r))
    (p : FourSubspaces.Index) (m : State) (j : ℕ) :
    fastLeaf (spectra r w) xs p m j = Mixed.leaf w xs p m j := by
  simp only [fastLeaf, Mixed.leaf, fastPay_eq]

theorem fastWalk_eq {r : ℕ} (w : Plan) (xs : List (Minor r)) (g : Guide)
    (p : FourSubspaces.Index) (n : ℕ) (m : State) (i : ℕ) :
    fastWalk (spectra r w) xs g p n m i = Mixed.walk w xs g p n m i := by
  induction n generalizing m i with
  | zero => simp only [fastWalk, Mixed.walk, force_eq, fastLeaf_eq]
  | succ n ih => simp only [fastWalk, Mixed.walk, force_eq, fastLeaf_eq, ih]

def fastTest {r : ℕ} (lower : ℕ) (ts : List (Table (r+4)))
    (xs : List (Minor r)) (g : Guide) (p : FourSubspaces.Index) :=
  !allowed r lower (FourSubspaces.basis p).length ||
    fastWalk ts xs g p r (start r) p.val

theorem fastTest_eq {r : ℕ} (w : Plan) (ts : List (Table (r+4)))
    (xs : List (Minor r)) (g : Guide) (p : FourSubspaces.Index)
    (h : ts = spectra r w) :
    fastTest w.lower ts xs g p = Mixed.test w xs g p := by
  subst ts
  simp only [fastTest, Mixed.test, fastWalk_eq]

end Levine.ChartWalshPrice.Adaptive.Pivot.Mixed.Cached
