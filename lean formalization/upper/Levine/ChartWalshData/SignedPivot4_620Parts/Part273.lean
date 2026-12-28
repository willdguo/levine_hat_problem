import Levine.ChartWalshData.SignedPivot4_620Parts.Part270

namespace Levine.ChartWalshPrice.SignedPivot4_620

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok61 :
    LocalDoubleCut.Five.test grid4.rotate 620 five61 entry61 (pool.extend plan 61) guard 61 = true :=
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
theorem resolved61 : Star.Resolved 4 620 (pool.extend plan 61) guard 61 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five61
    entry61 (pool.extend plan 61) guard 61 ok61

end Levine.ChartWalshPrice.SignedPivot4_620


namespace Levine.ChartWalshPrice.SignedPivot4_620

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def five60 : LocalDoubleCut.Five.Table 12 := ⟨1, ![0, 0, 1, 0, 10, 4, 2, 0, 4, 8, 8, 0, 0, 0, 0], ![true, true, false, false, true, true, false, false, true, true, false, false, true, true, false], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], [(4, 4), (9, 4), (12, 4), (6, 0), (14, 3), (10, 0)]⟩
def entry60 : Sparse.Entry 12 := ⟨scheme60, [1, 3, 2, 12, 21, 0, 14, 7, 6, 4, 36, 20, 23, 37, 35, 33, 10, 34], addr60⟩

end Levine.ChartWalshPrice.SignedPivot4_620
