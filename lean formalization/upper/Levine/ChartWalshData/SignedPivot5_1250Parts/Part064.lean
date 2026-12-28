import Levine.ChartWalshData.SignedPivot5_1250Parts.Part062

namespace Levine.ChartWalshPrice.SignedPivot5_1250

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet11_ok : packet11.valid 5 1250 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 1250 ledger0.rates packet11 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1250


namespace Levine.ChartWalshPrice.SignedPivot5_1250

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block11 : Section.Block 5 1250 := ⟨ledger0, packet11, ⟨packet11_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1250
