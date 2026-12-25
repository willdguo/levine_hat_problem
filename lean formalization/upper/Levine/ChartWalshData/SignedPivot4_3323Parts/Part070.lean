import Levine.ChartWalshData.SignedPivot4_3323Parts.Part069

namespace Levine.ChartWalshPrice.SignedPivot4_3323

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet13_ok : packet13.valid 4 3323 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3323 ledger0.rates packet13 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3323
