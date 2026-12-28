import Levine.ChartWalshData.SignedPivot4_620Parts.Part199

namespace Levine.ChartWalshPrice.SignedPivot4_620

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet44_ok : packet44.valid 4 620 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 620 ledger0.rates packet44 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_620


namespace Levine.ChartWalshPrice.SignedPivot4_620

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block44 : Section.Block 4 620 := ⟨ledger0, packet44, ⟨packet44_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_620
