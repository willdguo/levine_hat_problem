import Levine.ChartWalshData.SignedPivot4_620Parts.Part267

namespace Levine.ChartWalshPrice.SignedPivot4_620

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok62 :
    LocalDoubleCut.Five.test grid4.rotate 620 five62 entry62 (pool.extend plan 62) guard 62 = true :=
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
theorem resolved62 : Star.Resolved 4 620 (pool.extend plan 62) guard 62 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five62
    entry62 (pool.extend plan 62) guard 62 ok62

end Levine.ChartWalshPrice.SignedPivot4_620


namespace Levine.ChartWalshPrice.SignedPivot4_620

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def five61 : LocalDoubleCut.Five.Table 12 := ⟨1, ![0, 0, 1, 0, 10, 4, 2, 0, 4, 8, 8, 0, 0, 0, 0], ![true, false, true, true, false, true, false, false, true, false, true, true, false, true, false], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], [(2, 4), (8, 4), (5, 4), (3, 4), (14, 3)]⟩
def entry61 : Sparse.Entry 12 := ⟨scheme61, [1, 3, 0, 13, 6, 23, 16, 27, 12, 42, 43], addr61⟩

end Levine.ChartWalshPrice.SignedPivot4_620
