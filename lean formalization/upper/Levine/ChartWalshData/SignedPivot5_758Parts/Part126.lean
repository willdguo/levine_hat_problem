import Levine.ChartWalshData.SignedPivot5_758Parts.Part124

namespace Levine.ChartWalshPrice.SignedPivot5_758

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet26_ok : packet26.valid 5 758 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 758 ledger0.rates packet26 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_758


namespace Levine.ChartWalshPrice.SignedPivot5_758

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block26 : Section.Block 5 758 := ⟨ledger0, packet26, ⟨packet26_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_758
