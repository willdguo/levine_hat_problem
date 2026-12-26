import Levine.ChartWalshData.SignedPivot4_297Parts.Part104

namespace Levine.ChartWalshPrice.SignedPivot4_297

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet16_ok : packet16.valid 4 297 ledger3.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 297 ledger3.rates packet16 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_297
