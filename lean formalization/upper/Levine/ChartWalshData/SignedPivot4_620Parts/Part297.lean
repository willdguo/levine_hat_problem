import Levine.ChartWalshData.SignedPivot4_620Parts.Part294

namespace Levine.ChartWalshPrice.SignedPivot4_620

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok53 :
    LocalDoubleCut.Five.test grid4.rotate 620 five53 entry53 (pool.extend plan 53) guard 53 = true :=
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
theorem resolved53 : Star.Resolved 4 620 (pool.extend plan 53) guard 53 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five53
    entry53 (pool.extend plan 53) guard 53 ok53

end Levine.ChartWalshPrice.SignedPivot4_620


namespace Levine.ChartWalshPrice.SignedPivot4_620

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def five52 : LocalDoubleCut.Five.Table 12 := ⟨4, ![0, 0, 1, 0, 10, 4, 2, 0, 4, 8, 8, 0, 0, 0, 0], ![false, false, false, true, true, true, true, false, false, false, false, true, true, true, true], ![[0], [1], [0, 1], [], [0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2], [2], [0, 2], [1, 2], [0, 1, 2]], [(6, 4), (13, 4), (4, 4), (10, 2), (10, 1), (14, 4)]⟩
def entry52 : Sparse.Entry 12 := ⟨scheme52, [0, 3, 6, 12, 1, 13, 4, 11, 14, 15], addr52⟩

end Levine.ChartWalshPrice.SignedPivot4_620
