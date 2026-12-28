import Levine.ChartWalshData.SignedPivot5_1959Parts.Part070

namespace Levine.ChartWalshPrice.SignedPivot5_1959

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet13_ok : packet13.valid 5 1959 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 1959 ledger0.rates packet13 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1959


namespace Levine.ChartWalshPrice.SignedPivot5_1959

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block13 : Section.Block 5 1959 := ⟨ledger0, packet13, ⟨packet13_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1959
