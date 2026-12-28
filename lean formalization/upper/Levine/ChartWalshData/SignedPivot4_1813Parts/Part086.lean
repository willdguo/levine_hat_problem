import Levine.ChartWalshData.SignedPivot4_1813Parts.Part085

namespace Levine.ChartWalshPrice.SignedPivot4_1813

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet17_ok : packet17.valid 4 1813 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1813 ledger0.rates packet17 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1813
