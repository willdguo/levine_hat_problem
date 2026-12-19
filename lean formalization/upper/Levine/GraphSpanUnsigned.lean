import Levine.GraphSpanFlatGrow
import Levine.GraphSpanKernelSound
import Levine.GraphSpanChart
import Levine.MarkedCutTests
import Levine.PhysicalChartPredicate

/-! If every leaf is excluded before signs are chosen, the table is a
proof for every orientation and every ambient strategy on that chart. -/
namespace Levine.GraphCutSpan.Kernel.Table

open SpaceCensus PhysicalChartRanks

def noLeaves (_ : Nat) (_ : List Nat) : Bool := false

theorem unsigned {r k n : Nat} (hd : r+4 ≤ 8) (rank : Archive.rankTest r k = true)
    (t : Table r) (valid : t.chart.valid k = true) (tags : t.agrees = true)
    (formed : t.wellFormed = true) (size : (t.bucket 0).length ≤ n)
    (search : Segment (t.fastSlot noLeaves) 0 n) :
    Checked (Archive.basis r k) := by
  have small : r+4 ≤ 11 := by omega
  have run := t.run_of_fast_segment hd noLeaves size formed search
  intro hats i j
  exact GraphCutSpan.chart small t.chart MarkedCutTable.all_words
    (Archive.dim_of_rank rank) valid noLeaves (t.sound small tags noLeaves run)
    (by intro m s h; simp [noLeaves] at h) i j

end Levine.GraphCutSpan.Kernel.Table
