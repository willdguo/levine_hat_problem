import Levine.ChartWalshData.SignedPivot5_2072Parts.Part109

namespace Levine.ChartWalshPrice.SignedPivot5_2072

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet22_ok : packet22.valid 5 2072 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2072 ledger0.rates packet22 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2072


namespace Levine.ChartWalshPrice.SignedPivot5_2072

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block22 : Section.Block 5 2072 := ⟨ledger0, packet22, ⟨packet22_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2072
