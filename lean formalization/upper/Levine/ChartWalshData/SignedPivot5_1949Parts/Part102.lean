import Levine.ChartWalshData.SignedPivot5_1949Parts.Part100

namespace Levine.ChartWalshPrice.SignedPivot5_1949

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet20_ok : packet20.valid 5 1949 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 1949 ledger0.rates packet20 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1949


namespace Levine.ChartWalshPrice.SignedPivot5_1949

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block20 : Section.Block 5 1949 := ⟨ledger0, packet20, ⟨packet20_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1949
