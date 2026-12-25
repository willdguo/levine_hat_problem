import Levine.ChartWalshData.SignedPivot5_3601Parts.Part023

namespace Levine.ChartWalshPrice.SignedPivot5_3601

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 5 3601 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 3601 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3601
