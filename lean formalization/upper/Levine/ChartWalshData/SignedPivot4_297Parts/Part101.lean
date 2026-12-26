import Levine.ChartWalshData.SignedPivot4_297Parts.Part100

namespace Levine.ChartWalshPrice.SignedPivot4_297

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet15_ok : packet15.valid 4 297 ledger2.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 297 ledger2.rates packet15 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_297
