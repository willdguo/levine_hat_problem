import Levine.ChartWalshData.SignedPivot4_1121Parts.Part061

namespace Levine.ChartWalshPrice.SignedPivot4_1121

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet11_ok : packet11.valid 4 1121 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1121 ledger0.rates packet11 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1121
