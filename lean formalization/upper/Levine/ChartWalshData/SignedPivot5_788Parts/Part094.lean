import Levine.ChartWalshData.SignedPivot5_788Parts.Part092

namespace Levine.ChartWalshPrice.SignedPivot5_788

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet18_ok : packet18.valid 5 788 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 788 ledger0.rates packet18 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_788


namespace Levine.ChartWalshPrice.SignedPivot5_788

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block18 : Section.Block 5 788 := ⟨ledger0, packet18, ⟨packet18_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_788
