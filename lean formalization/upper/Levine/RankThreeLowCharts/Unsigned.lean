import Levine.GraphSpanUnsigned
import Levine.MiddleRankIndex
import Levine.Quotient.Archive.Dims3

/-! If the search accepts no terminal layouts, the classification of
signed layouts is unnecessary. The result for this quotient can be
used independently of other low-mass charts. -/
namespace Levine.RankThreeLowCharts

open GraphCutSpan GraphCutSpan.Kernel SpaceCensus MiddleRankIndex

theorem unsigned (k : ℕ) (bound : k < Archive.count 3) (t : Table 3)
    (valid : t.chart.valid k = true) (tags : t.agrees = true)
    (done : t.run Table.noLeaves = true) :
    PhysicalChartRanks.Checked (Archive.basis 3 k) := by
  have small : 3+4 ≤ 11 := by decide
  intro hats i j
  exact GraphCutSpan.chart small t.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 k (Nat.zero_le _) bound)) valid Table.noLeaves
    (t.sound small tags Table.noLeaves done)
    (by intro m s h; simp [Table.noLeaves] at h) i j

end Levine.RankThreeLowCharts
