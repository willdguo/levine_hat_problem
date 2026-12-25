import Levine.ChartWalshData.SignedPivot4_4817Parts.Part045

namespace Levine.ChartWalshPrice.SignedPivot4_4817

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet7_ok : packet7.valid 4 4817 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4817 ledger0.rates packet7 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4817
