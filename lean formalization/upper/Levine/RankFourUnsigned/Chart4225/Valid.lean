import Levine.RankFourUnsigned.Chart4225.Data
import Levine.GraphSpanUnsigned
import Levine.Quotient.Archive.Dims4

namespace Levine.RankFourUnsigned.Chart4225
open GraphCutSpan GraphCutSpan.Kernel
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false
open SpaceCensus

theorem valid : table.chart.valid 4225 = true := by kernel_check_true

theorem of_search (proof : Segment (table.quickSlot4 allowed stop) 0 128) :
    PhysicalChartRanks.Checked (Archive.basis 4 4225) := by
  rw [table.quickSlot4_eq] at proof
  rw [← allowed_ok] at proof
  exact table.unsigned (by decide) (Archive.dims4 4225 (by decide) (by decide)) valid tags
    formed (n:=128) (by decide) proof

end Levine.RankFourUnsigned.Chart4225
