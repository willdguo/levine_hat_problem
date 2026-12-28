import Levine.ChartWalshData.SignedPivot5_383Parts.Part145

namespace Levine.ChartWalshPrice.SignedPivot5_383

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok55 :
    LocalDoubleCut.Six.test grid5.rotate 383 six55 ps55 entry55
      (pool.extend plan 55) guard 55 = true := by
  apply LocalDoubleCut.Six.test_of_sparse
  kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_383


namespace Levine.ChartWalshPrice.SignedPivot5_383

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem resolved55 : Star.Resolved 5 383 (pool.extend plan 55) guard 55 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six55 ps55
    entry55 (pool.extend plan 55) guard 55 ok55

end Levine.ChartWalshPrice.SignedPivot5_383


namespace Levine.ChartWalshPrice.SignedPivot5_383

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def six54 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨2, ![0, 0, 1, 0, 2, 4, 4, 0, 8, 16, 8, 0, 0, 16, 0], ![false, true, true, true, true, false, false, true, true, false, false, false, false, true, true], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [2], [0, 2], [2], [0, 2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2]]⟩
def ps54 : List LocalDoubleCut.Six.Pivot := [(2, 4), (4, 7), (2, 8), (4, 14), (4, 10), (8, 14), (2, 6), (0, 4), (2, 7), (4, 6), (5, 7), (4, 11), (4, 13), (2, 14)]
def entry54 : Sparse.Entry 15 := ⟨scheme54, [0, 37, 2, 13, 14, 38, 33, 36, 39, 40, 41, 42], addr54⟩

end Levine.ChartWalshPrice.SignedPivot5_383
