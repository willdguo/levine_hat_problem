import Levine.ChartWalshData.SignedPivot6_8Parts.Part080

namespace Levine.ChartWalshPrice.SignedPivot6_8

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem resolved19 : Star.Resolved 6 8 (pool.extend plan 19) guard 19 :=
  LocalDoubleCut.SixFrameProposal.resolved (rot:=rotation6) rotation6_ok patterns6
    frames19 entry19 (pool.extend plan 19) guard 19 ok19

end Levine.ChartWalshPrice.SignedPivot6_8
