import Levine.ChartWalshPartialPrices

/-!
After the price tests, each uncovered index needs *some* accepted pointer.
Packing the index next to its proposed pointer avoids looking up a separate
address table in the kernel. A row contributes its bit only if its pointer
passes the original guard on the mask computed by Lean. No assumption about
the order or uniqueness of the rows is needed.
-/

namespace Levine.ChartWalshPrice.Adaptive.Pivot.Parallel.Bundle.Payments.Pairs

open Anchor CutSpace QuotientBridge SpaceCensus RankSeven LocalDoubleCut.Grid
open PhysicalCutMasks PhysicalCutMasks.Exterior
open Bundle.Sparse LocalDoubleCut.Full
open Quotient GraphicMinor RankEight.Fourier RankSeven.Ambient
open ChartWalsh
open GraphicMinor.Codes (Code fromNat)
open private force force_eq from Levine.ChartWalshSparse
open private zeroSet from Levine.ChartWalshPivotMinor
open private cell_val from Levine.LocalDoubleGrid
open private direct_nonnegative from Levine.ChartWalshPartialPrices

set_option maxHeartbeats 700000
variable {r k d : ℕ} {sc : Scheme d} {rot : List (Move (r+4))} {w : Plan}
  {guard : ℕ → ℕ → Bool}

/-- Normalize each column index before calling the parity table. -/
def columns (r : ℕ) (sc : Scheme d) (a : ℕ) : List ℕ → ℕ
  | [] => 2^(2^(r+4))-1
  | j :: js =>
    force ((labelAt sc.basis j).val + 16 * ((a >>> (j*r)) % 2^r)) (fun v =>
      LocalDoubleCut.Parity.bits v (r+4)) &&& columns r sc a js

private theorem columns_eq (r : ℕ) (sc : Scheme d) (x : Code d) (js : List ℕ) :
    columns r sc x.val js = intersectWords r zeroSet (js.map (Basic.normal r sc x)) := by
  induction js with
  | nil => rfl
  | cons j js ih =>
    simp only [columns, force_eq, List.map_cons, intersectWords, ih,
      zeroSet, Basic.normal, cell_val, fromNat]

def fast (r : ℕ) (sc : Scheme d) (a : ℕ) :=
  if Basic.enough sc then columns r sc a (Basic.slots sc)
  else maskAt r sc (fromNat d a)

theorem fast_eq (patterns : Patterns r) (sc : Scheme d) (x : Code d) :
    fast r sc x.val = maskAt r sc x := by
  have h : fromNat d x.val = x := Fin.ext (Nat.mod_eq_of_lt x.isLt)
  rw [← Basic.reduced_eq patterns sc x]
  simp only [fast, columns_eq, Basic.reduced, h]

/-- Rows store a d-bit index followed by a 32-bit pointer, low row first. -/
def fold (d : ℕ) (cmp : ℕ → ℕ → Bool) : ℕ → ℕ → ℕ
  | 0,_ => 0
  | n+1,z => force (z % 2^d) fun a =>
    force ((z >>> d) % 2^32) fun ptr =>
      if cmp a ptr then (1 <<< a) ||| force (z >>> (d+32)) (fold d cmp n) else 0

private theorem fold_hit (cmp : ℕ → ℕ → Bool) (n z j : ℕ)
    (hit : (fold d cmp n z).testBit j = true) : ∃ ptr, cmp j ptr = true := by
  induction n generalizing z with
  | zero => simp [fold] at hit
  | succ n ih =>
    rw [fold, force_eq, force_eq] at hit
    split at hit
    · rename_i valid
      rw [force_eq, Nat.testBit_or, Bool.or_eq_true] at hit
      rcases hit with bit | tail
      · rw [Nat.shiftLeft_eq, one_mul, Nat.testBit_two_pow, decide_eq_true_eq] at bit
        subst j
        exact ⟨_,valid⟩
      · exact ih _ tail
    · simp at hit

def test (r : ℕ) (sc : Scheme d) (guard : ℕ → ℕ → Bool) (n z : ℕ) :=
  fold d (fun a ptr => force (fast r sc a) (guard ptr)) n z

def Covered (r : ℕ) (sc : Scheme d) (guard : ℕ → ℕ → Bool) (bits : ℕ) :=
  ∀ x : Code d, bits.testBit x.val = true → ∃ ptr, guard ptr (maskAt r sc x) = true

theorem of_test (patterns : Patterns r) (n z : ℕ) {bits : ℕ}
    (eq : (test r sc guard n z == bits) = true) :
    Covered r sc guard bits := by
  intro x hit
  rw [← beq_iff_eq.mp eq] at hit
  obtain ⟨ptr,valid⟩ := fold_hit _ _ _ _ hit
  exact ⟨ptr, by simpa only [force_eq, fast_eq patterns] using valid⟩

theorem merge {a b : ℕ} (left : Covered r sc guard a) (right : Covered r sc guard b) :
    Covered r sc guard (a ||| b) := by
  intro x hit
  rw [Nat.testBit_or,Bool.or_eq_true] at hit
  exact hit.elim (left x) (right x)

theorem resolved (ok : Rotates rot) (patterns : Patterns r) (sc : Scheme d)
    (w : Plan) (guard : ℕ → ℕ → Bool) (p : FourSubspaces.Index)
    {z bits : ℕ} (payment : Paid rot sc w z)
    (sv : sc.valid r p = true)
    (same : (((2^(2^d)-1) ^^^ z) == bits) = true)
    (yes : Covered r sc guard bits) : Star.Resolved r k w guard p := by
  intro n i j distinct _ chart rank T image
  obtain ⟨x,hx⟩ := index_of_valid image sv
  have full := Ambient.covers i j chart rank
  cases hit : z.testBit x.val with
  | true =>
    obtain ⟨c,hc,h⟩ := payment x hit
    exact Or.inl ⟨c,hc,h.elim (nonnegative ok full image sv x hx c)
      (direct_nonnegative full image sv x hx c)⟩
  | false =>
    have bit : bits.testBit x.val = true := by
      rw [← beq_iff_eq.mp same, Nat.testBit_xor,Nat.testBit_two_pow_sub_one,decide_eq_true x.isLt,hit]
      rfl
    obtain ⟨ptr,valid⟩ := yes x bit
    exact Or.inr ⟨ptr,maskAt r sc x,maskAt_iff patterns full image sv x hx,valid⟩

end Levine.ChartWalshPrice.Adaptive.Pivot.Parallel.Bundle.Payments.Pairs
