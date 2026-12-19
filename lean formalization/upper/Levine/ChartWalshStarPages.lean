import Levine.ChartWalshStarPacked
import Levine.ChartWalshPageSparse
import Levine.ChartWalshIntervals

/-! The last image can be split into pages independently of the
price and parity checks for dimensions zero through three. -/

namespace Levine.ChartWalshPrice.Adaptive.Pivot.Parallel.Bundle.Star

open PhysicalCutMasks SpaceCensus PhysicalChartRanks RankSeven LocalDoubleCut.Grid
open ChartWalsh GraphCutSpan.Kernel

variable {r k : ℕ}

theorem resolved_of_pages {w : Plan} {guard : ℕ → ℕ → Bool}
    (last : Pages.Covered r w guard 66) : Resolved r k w guard 66 := by
  intro n i j _ _ image dim T hp
  exact last T (Ambient.covers i j image dim) hp

theorem checked_of_resolved (rank : Archive.rankTest r k = true)
    (patterns : Patterns r) (w : Plan) (pool : Pool) (guard : ℕ → ℕ → Bool) (g : Guide)
    (zero : cachedField (r:=r) k 0 = 0) (vg : pool.valid r k = true)
    (hv : fastValid r k w = true) (valid : Spaces.Safe r k guard)
    {rot : List (Move (r+4))} (ok : Rotates rot)
    (bank : Bank)
    (proper : Segment (Intervals.atIndex (test rot w pool guard g bank)) 0 66)
    (last : Resolved r k (pool.extend w 66) guard 66) :
    Checked (Archive.basis r k) := by
  apply checked_of_alternatives rank patterns w pool guard g zero vg hv valid ok bank
  intro p
  by_cases h : p.val < 66
  · left
    simpa only [Intervals.atIndex, dif_pos p.isLt] using proper p.val (Nat.zero_le _) h
  · have eq : p = 66 := by
      apply Fin.ext
      change p.val = 66
      omega
    exact Or.inr (eq.symm ▸ last)

end Levine.ChartWalshPrice.Adaptive.Pivot.Parallel.Bundle.Star
