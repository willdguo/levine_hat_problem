import Levine.RankSevenLiftBatch.Gain
import Levine.ChartLinearColumns
import Levine.ChartWalshPrice
import Levine.PhysicalChartPredicate

/-! When each field represents an exterior price, coverage of all
syndrome images suffices without a separate restriction on cut rank. -/
namespace Levine.RankSeven.LiftBatch
open Anchor CutSpace QuotientBridge SpaceCensus PhysicalChartRanks
open PhysicalCutMasks.Exterior ChartWalshPrice
open private image_exists from Levine.PhysicalFourierBounds

theorem exterior (k : ℕ) (hk : k < Archive.count 7)
    (bank : PriceBank) (model : Fin 7 → Certificate) (lower : Fin 7 → ℕ → ℤ)
    (read : Reads bank lower)
    (cache : ∀ j, ChartWalsh.cacheOK 7 (profit (model j)) (lower j) = true)
    (columns : ChartPackedColumns.Linear.matchesChart 7 k = true)
    (prices : ∀ j, shape 7 (ChartPackedColumns.Linear.column 7 k) (model j) = true)
    (all : ∀ p, covered bank p = true) : Checked (Archive.basis 7 k) := by
  intro n i j distinct odd image f high
  have rank := Archive.dim_of_rank (Archive.dims7 k (Nat.zero_le _) hk)
  let T := Ambient.physicalSpace (r:=7) (k:=k) (LinearMap.range (cutMap i j))
  obtain ⟨p, hp⟩ := image_exists T
  obtain ⟨a, paid⟩ := gain_on bank (fun j => profit (model j)) lower read cache T
    (Ambient.covers i j image rank) p hp (all p)
  rw [ChartPackedColumns.Linear.columns_eq 7 k columns] at prices
  exact (rejects_of_sum image rank (model a) _ (ChartPackedColumns.columns_read 7 k)
    (prices a) paid f high).elim

end Levine.RankSeven.LiftBatch
