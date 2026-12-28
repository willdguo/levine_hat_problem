import Levine.ChartWalshData.SignedPivot4_620Parts.Part261

namespace Levine.ChartWalshPrice.SignedPivot4_620

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok64 :
    LocalDoubleCut.Five.test grid4.rotate 620 five64 entry64 (pool.extend plan 64) guard 64 = true :=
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
theorem resolved64 : Star.Resolved 4 620 (pool.extend plan 64) guard 64 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five64
    entry64 (pool.extend plan 64) guard 64 ok64

end Levine.ChartWalshPrice.SignedPivot4_620


namespace Levine.ChartWalshPrice.SignedPivot4_620

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def five63 : LocalDoubleCut.Five.Table 12 := ⟨2, ![0, 0, 1, 0, 10, 4, 2, 0, 4, 8, 8, 0, 0, 0, 0], ![false, true, true, true, true, false, false, false, false, true, true, true, true, false, false], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [2], [0, 2], [2], [0, 2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2]], [(10, 4), (9, 4), (3, 4), (2, 4), (7, 3)]⟩
def entry63 : Sparse.Entry 12 := ⟨scheme63, [0, 2, 1, 14, 20, 29, 39, 45], addr63⟩

end Levine.ChartWalshPrice.SignedPivot4_620
