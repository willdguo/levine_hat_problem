import Levine.ChartWalshData.SignedPivot5_2060Parts.Part268

namespace Levine.ChartWalshPrice.SignedPivot5_2060

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok54 :
    LocalDoubleCut.Six.test grid5.rotate 2060 six54 ps54 entry54
      (pool.extend plan 54) guard 54 = true := by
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
theorem resolved54 : Star.Resolved 5 2060 (pool.extend plan 54) guard 54 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six54 ps54
    entry54 (pool.extend plan 54) guard 54 ok54

end Levine.ChartWalshPrice.SignedPivot5_2060


namespace Levine.ChartWalshPrice.SignedPivot5_2060

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def six53 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨2, ![0, 0, 1, 0, 10, 20, 2, 0, 4, 8, 8, 0, 16, 0, 16], ![false, true, true, false, false, true, true, false, false, true, true, false, false, true, true], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [2], [0, 2], [2], [0, 2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2]]⟩
def ps53 : List LocalDoubleCut.Six.Pivot := [(2, 6), (2, 4), (2, 5), (0, 13), (6, 8), (3, 13), (6, 10), (2, 9), (6, 12), (1, 5), (2, 7), (5, 9), (4, 13), (5, 12), (5, 7), (0, 6), (4, 6), (5, 10), (1, 4), (1, 2), (1, 6), (2, 3), (5, 11), (6, 13), (7, 10), (3, 5), (3, 9), (4, 10), (13, 14)]
def entry53 : Sparse.Entry 15 := ⟨scheme53, [0, 8, 27, 11, 4, 15, 28, 88, 20, 6, 3, 77, 29, 30, 31, 23, 32, 33, 10, 7, 34, 35, 89, 90, 91], addr53⟩

end Levine.ChartWalshPrice.SignedPivot5_2060
