import Levine.ChartWalshData.SignedPivot5_1949Parts.Part146

namespace Levine.ChartWalshPrice.SignedPivot5_1949

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok54 :
    LocalDoubleCut.Six.test grid5.rotate 1949 six54 ps54 entry54
      (pool.extend plan 54) guard 54 = true := by
  apply LocalDoubleCut.Six.test_of_sparse
  kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1949


namespace Levine.ChartWalshPrice.SignedPivot5_1949

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem resolved54 : Star.Resolved 5 1949 (pool.extend plan 54) guard 54 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six54 ps54
    entry54 (pool.extend plan 54) guard 54 ok54

end Levine.ChartWalshPrice.SignedPivot5_1949


namespace Levine.ChartWalshPrice.SignedPivot5_1949

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def six53 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨2, ![0, 0, 1, 0, 30, 16, 2, 0, 4, 0, 24, 0, 8, 0, 16], ![false, true, true, false, false, true, true, false, false, true, true, false, false, true, true], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [2], [0, 2], [2], [0, 2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2]]⟩
def ps53 : List LocalDoubleCut.Six.Pivot := [(2, 14), (2, 11), (5, 10), (0, 6), (8, 14), (5, 6), (7, 13), (13, 14), (9, 11), (4, 13), (1, 5), (2, 8), (1, 3), (9, 14), (0, 1), (6, 9), (0, 14), (1, 6)]
def entry53 : Sparse.Entry 15 := ⟨scheme53, [0, 1, 6, 16, 12, 3, 22, 23, 24, 25, 15, 8, 55], addr53⟩

end Levine.ChartWalshPrice.SignedPivot5_1949
