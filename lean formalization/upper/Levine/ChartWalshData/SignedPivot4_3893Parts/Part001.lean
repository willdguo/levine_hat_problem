import Levine.ChartWalshData.SignedPivot4_3893Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_3893

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives

def guard (_ _ : ℕ) := false

theorem guard_ok : Pivot.Spaces.Safe 4 3893 guard := by
  intro n i j _ _ _ _ a m _ h
  contradiction


end Representatives
end Levine.ChartWalshPrice.SignedPivot4_3893
