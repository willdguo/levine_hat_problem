import Levine.ChartWalshData.SignedPivot5_2163Parts.Part243

namespace Levine.ChartWalshPrice.SignedPivot5_2163

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok55 :
    LocalDoubleCut.Six.test grid5.rotate 2163 six55 ps55 entry55
      (pool.extend plan 55) guard 55 = true := by
  apply LocalDoubleCut.Six.test_of_sparse
  kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_2163


namespace Levine.ChartWalshPrice.SignedPivot5_2163

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem resolved55 : Star.Resolved 5 2163 (pool.extend plan 55) guard 55 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six55 ps55
    entry55 (pool.extend plan 55) guard 55 ok55

end Levine.ChartWalshPrice.SignedPivot5_2163


namespace Levine.ChartWalshPrice.SignedPivot5_2163

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def six54 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨2, ![0, 0, 1, 0, 2, 20, 2, 0, 4, 0, 8, 0, 8, 16, 16], ![false, true, true, true, true, false, false, true, true, false, false, false, false, true, true], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [2], [0, 2], [2], [0, 2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2]]⟩
def ps54 : List LocalDoubleCut.Six.Pivot := [(2, 12), (2, 13), (4, 10), (4, 13), (0, 3), (2, 6), (4, 7), (3, 9), (3, 13), (0, 13), (2, 7), (6, 14), (4, 11), (9, 14), (12, 13), (2, 5), (6, 7), (2, 14), (2, 3), (2, 11)]
def entry54 : Sparse.Entry 15 := ⟨scheme54, [0, 3, 2, 10, 39, 7, 11, 9, 5, 37, 15, 41, 42], addr54⟩

end Levine.ChartWalshPrice.SignedPivot5_2163
