import Levine.ChartWalshData.SignedPivot6_186Parts.Part015

namespace Levine.ChartWalshPrice.SignedPivot6_186

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 6 186 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 6 186 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot6_186
