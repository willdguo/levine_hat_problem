import Levine.ChartWalshParallelSearch
import Mathlib.Tactic.Eval

/-! Recover the index of the single set bit in a completed frequency
mask. The table is a hint. Check the proposed index by exponentiation
and use the original definition whenever it is wrong. -/

namespace Levine.ChartWalshPrice.Adaptive.Pivot.Parallel.Quick

open SpaceCensus PhysicalChartRanks PhysicalCutMasks ChartWalsh
open private force force_eq labels from Levine.ChartWalshSparse
open private zeroSet from Levine.ChartWalshPivotMinor
open private pick intersect from Levine.ChartWalshResolved
open GraphicMinor.Codes (fromNat)

private def positions : ℕ := eval%
  (List.range 1024).foldl (fun t j => t ||| (j <<< (10 * (2^j % 1061)))) 0

private def locate (v : ℕ) :=
  let i := (positions >>> (10 * (v % 1061))) % 1024
  if 2^i == v then i else v.log2

theorem locate_eq (v : ℕ) : locate v = v.log2 := by
  unfold locate
  dsimp only
  split
  · rename_i h
    exact Nat.log2_two_pow.symm.trans (congrArg Nat.log2 (beq_iff_eq.mp h))
  · rfl

variable {r : ℕ}

private def single (r : ℕ) (p : FourSubspaces.Index) (m : State) :=
  (labels p).all fun s => force (m s) fun v => v == 2^(fromNat (r+4) (locate v)).val

private def mask (r : ℕ) (m : State) : List (Fin 16) → ℕ
  | [] => 2^(2^(r+4)) - 1
  | s :: ss => (force (m s) fun v => zeroSet (r:=r) (fromNat (r+4) (locate v))) &&&
      mask r m ss

private theorem mask_eq (r : ℕ) (m : State) (ss : List (Fin 16)) :
    mask r m ss = intersect r m ss := by
  induction ss with
  | nil => rfl
  | cons s ss ih => simp only [mask, intersect, force_eq, ih, locate_eq, pick]

def leaf (w : Plan) (guard : ℕ → ℕ → Bool) (p : FourSubspaces.Index)
    (m : State) (keep j : ℕ) (r : ℕ) :=
  if j < 256 then price r w p keep j else
    single r p m && force (mask r m (labels p)) (guard (j/256-1))

private theorem leaf_eq (w : Plan) (guard : ℕ → ℕ → Bool) (p : FourSubspaces.Index)
    (m : State) (keep j r : ℕ) :
    leaf w guard p m keep j r = Parallel.leaf w (.spaces (r:=r) guard) p m keep j := by
  simp only [leaf, Parallel.leaf, Alternative.test, single, resolved, force_eq,
    locate_eq, pick, mask_eq, cutMask]

def walk (r : ℕ) (w : Plan) (guard : ℕ → ℕ → Bool) (g : Guide) (p : FourSubspaces.Index) :
    ℕ → State → ℕ → ℕ → Bool
  | 0, m, keep, i => force (readGuide g i) (fun j => leaf w guard p m keep j r)
  | n+1, m, keep, i =>
    force (readGuide g i) fun j =>
      if j < 256 ∨ j % 256 = 0 then leaf w guard p m keep j r else
        (choices p).all fun b =>
          walk r w guard g p n (branch r (j%256) m b)
            (update r (j%256) keep b) (j/256 + (choices p).idxOf b)

theorem walk_eq (r : ℕ) (w : Plan) (guard : ℕ → ℕ → Bool) (g : Guide)
    (p : FourSubspaces.Index) (n : ℕ) (m : State) (keep i : ℕ) :
    walk r w guard g p n m keep i = Parallel.walk w (.spaces (r:=r) guard) g p n m keep i := by
  induction n generalizing m keep i with
  | zero => simp only [walk, Parallel.walk, force_eq, leaf_eq]
  | succ n ih => simp only [walk, Parallel.walk, force_eq, leaf_eq, ih]

def test (r : ℕ) (w : Plan) (guard : ℕ → ℕ → Bool) (g : Guide) (p : FourSubspaces.Index) :=
  !allowed r w.lower (FourSubspaces.basis p).length ||
    walk r w guard g p r (start r) (allExceptZero r) p.val

theorem checked_of_tests {k : ℕ} (rank : Archive.rankTest r k = true)
    (patterns : Patterns r) (w : Plan) (guard : ℕ → ℕ → Bool) (g : Guide)
    (hv : fastValid r k w = true) (valid : Spaces.Safe r k guard)
    (ht : ∀ p, test r w guard g p = true) :
    Checked (Archive.basis r k) := by
  apply Parallel.checked_of_tests rank patterns w (.spaces guard) g hv valid
  intro p
  simpa only [test, Parallel.test, walk_eq] using ht p

end Levine.ChartWalshPrice.Adaptive.Pivot.Parallel.Quick
