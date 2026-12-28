import Levine.ChartWalshData.SignedPivot4_620Parts.Part282

namespace Levine.ChartWalshPrice.SignedPivot4_620

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok57 :
    LocalDoubleCut.Five.test grid4.rotate 620 five57 entry57 (pool.extend plan 57) guard 57 = true :=
  by
    apply LocalDoubleCut.Five.test_of_sparse
    kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_620


namespace Levine.ChartWalshPrice.SignedPivot4_620

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem resolved57 : Star.Resolved 4 620 (pool.extend plan 57) guard 57 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five57
    entry57 (pool.extend plan 57) guard 57 ok57

end Levine.ChartWalshPrice.SignedPivot4_620


namespace Levine.ChartWalshPrice.SignedPivot4_620

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def five56 : LocalDoubleCut.Five.Table 12 := ⟨1, ![0, 0, 1, 0, 10, 4, 2, 0, 4, 8, 8, 0, 0, 0, 0], ![true, false, true, true, false, true, false, true, false, true, false, false, true, false, true], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], [(2, 4), (12, 4), (6, 2), (10, 3), (8, 3), (13, 3), (10, 2)]⟩
def entry56 : Sparse.Entry 12 := ⟨scheme56, [0, 1, 2, 19, 6, 3, 21, 18, 12, 13, 22, 33], addr56⟩

end Levine.ChartWalshPrice.SignedPivot4_620
