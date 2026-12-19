import Levine.ChartWalshStarPages

/-! For the last images split the certificate into single-image proofs.
Each may use an extra necessary condition on the actual graph. -/
namespace Levine.ChartWalshPrice.Adaptive.Pivot.Parallel.Bundle.Star

open SpaceCensus PhysicalChartRanks RankSeven LocalDoubleCut.Grid PhysicalCutMasks
open ChartWalsh GraphCutSpan.Kernel

variable {r k : ℕ}

def Tail (P : FourSubspaces.Index → Prop) (a : ℕ) :=
  ∀ p : FourSubspaces.Index, a ≤ p.val → P p

theorem Tail.done {P : FourSubspaces.Index → Prop} : Tail P 67 := by
  intro p h
  omega

theorem Tail.step {P : FourSubspaces.Index → Prop} {a : ℕ} (h : a < 67)
    (first : P ⟨a,h⟩) (rest : Tail P (a+1)) : Tail P a := by
  intro p hp
  by_cases eq : p = ⟨a,h⟩
  · exact eq.symm ▸ first
  · apply rest
    have ne : p.val ≠ a := fun e => eq (Fin.ext e)
    omega

theorem checked_of_tail (rank : Archive.rankTest r k = true)
    (patterns : Patterns r) (w : Plan) (pool : Pool) (guard : ℕ → ℕ → Bool) (g : Guide)
    (zero : cachedField (r:=r) k 0 = 0) (vg : pool.valid r k = true)
    (hv : fastValid r k w = true) (valid : Spaces.Safe r k guard)
    {rot : List (Move (r+4))} (ok : Rotates rot) (bank : Bank)
    (first : Segment (Intervals.atIndex (test rot w pool guard g bank)) 0 51)
    (rest : Tail (fun p => test rot w pool guard g bank p = true ∨
      Resolved r k (pool.extend w p) guard p) 51) :
    Checked (Archive.basis r k) := by
  apply checked_of_alternatives rank patterns w pool guard g zero vg hv valid ok bank
  intro p
  by_cases h : p.val < 51
  · left
    simpa only [Intervals.atIndex, dif_pos p.isLt] using first p.val (Nat.zero_le _) h
  · exact rest p (by omega)

end Levine.ChartWalshPrice.Adaptive.Pivot.Parallel.Bundle.Star
