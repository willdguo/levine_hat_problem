import Levine.ChartWalshData.SignedPivot6_408TinyBatched.Batch007

namespace Levine.ChartWalshPrice.SignedPivot6_408

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 6 408 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 6 408 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot6_408


namespace Levine.ChartWalshPrice.SignedPivot6_408

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 6 408 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot6_408
