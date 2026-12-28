import Levine.ChartWalshData.SignedPivot5_1647Parts.Part058

namespace Levine.ChartWalshPrice.SignedPivot5_1647

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet10_ok : packet10.valid 5 1647 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 1647 ledger0.rates packet10 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1647


namespace Levine.ChartWalshPrice.SignedPivot5_1647

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block10 : Section.Block 5 1647 := ⟨ledger0, packet10, ⟨packet10_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1647
