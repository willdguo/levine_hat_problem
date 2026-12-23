import Levine.ChartWalshData.SignedPivot5_1819Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot5_1819

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
theorem guard_ok : Pivot.Spaces.Safe 5 1819 guard := by
  intro n i j _ _ _ _ a m _ h
  contradiction


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1819
