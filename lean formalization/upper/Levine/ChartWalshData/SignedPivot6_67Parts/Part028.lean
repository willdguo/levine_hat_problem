import Levine.ChartWalshData.SignedPivot6_67Parts.Part027

namespace Levine.ChartWalshPrice.SignedPivot6_67

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 6 67 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 6 67 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot6_67
