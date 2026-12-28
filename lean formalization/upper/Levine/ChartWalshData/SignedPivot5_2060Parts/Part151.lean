import Levine.ChartWalshData.SignedPivot5_2060Parts.Part149

namespace Levine.ChartWalshPrice.SignedPivot5_2060

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet31_ok : packet31.valid 5 2060 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2060 ledger0.rates packet31 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2060


namespace Levine.ChartWalshPrice.SignedPivot5_2060

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block31 : Section.Block 5 2060 := ⟨ledger0, packet31, ⟨packet31_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2060
