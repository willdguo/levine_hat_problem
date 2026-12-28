import Levine.ChartWalshData.SignedPivot5_2060Parts.Part265

namespace Levine.ChartWalshPrice.SignedPivot5_2060

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok55 :
    LocalDoubleCut.Six.test grid5.rotate 2060 six55 ps55 entry55
      (pool.extend plan 55) guard 55 = true := by
  apply LocalDoubleCut.Six.test_of_sparse
  kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_2060


namespace Levine.ChartWalshPrice.SignedPivot5_2060

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem resolved55 : Star.Resolved 5 2060 (pool.extend plan 55) guard 55 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six55 ps55
    entry55 (pool.extend plan 55) guard 55 ok55

end Levine.ChartWalshPrice.SignedPivot5_2060


namespace Levine.ChartWalshPrice.SignedPivot5_2060

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def six54 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨2, ![0, 0, 1, 0, 10, 20, 2, 0, 4, 8, 8, 0, 16, 0, 16], ![false, true, true, true, true, false, false, true, true, false, false, false, false, true, true], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [2], [0, 2], [2], [0, 2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2]]⟩
def ps54 : List LocalDoubleCut.Six.Pivot := [(2, 6), (2, 4), (4, 5), (3, 13), (2, 7), (0, 13), (3, 8), (7, 12), (6, 13), (5, 8), (4, 11), (1, 2), (4, 10), (2, 8), (1, 4), (8, 9), (2, 3), (9, 13), (0, 7), (3, 12), (7, 13), (0, 8), (3, 14), (8, 13), (2, 12), (3, 4), (3, 6), (4, 6), (4, 9), (5, 7), (12, 13)]
def entry54 : Sparse.Entry 15 := ⟨scheme54, [0, 8, 1, 28, 27, 36, 7, 18, 9, 37, 38, 25, 39, 40, 11, 5, 41, 42, 43, 92], addr54⟩

end Levine.ChartWalshPrice.SignedPivot5_2060
