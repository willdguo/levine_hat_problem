import Levine.ChartWalshData.SignedPivot5_2163Parts.Part078

namespace Levine.ChartWalshPrice.SignedPivot5_2163

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet15_ok : packet15.valid 5 2163 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2163 ledger0.rates packet15 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2163


namespace Levine.ChartWalshPrice.SignedPivot5_2163

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block15 : Section.Block 5 2163 := ⟨ledger0, packet15, ⟨packet15_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2163
