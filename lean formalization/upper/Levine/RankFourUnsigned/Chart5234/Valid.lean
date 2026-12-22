import Levine.RankFourUnsigned.Chart5234.Data
import Levine.GraphSpanUnsigned
import Levine.Quotient.Archive.Dims4

namespace Levine.RankFourUnsigned.Chart5234
open GraphCutSpan GraphCutSpan.Kernel
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false
open SpaceCensus

theorem valid : table.chart.valid 5234 = true := by kernel_check_true

theorem of_search (proof : Segment (table.fastSlot stop) 0 128) :
    PhysicalChartRanks.Checked (Archive.basis 4 5234) := by
  exact table.unsigned (by decide) (Archive.dims4 5234 (by decide) (by decide)) valid tags
    formed (n:=128) (by decide) proof

end Levine.RankFourUnsigned.Chart5234
