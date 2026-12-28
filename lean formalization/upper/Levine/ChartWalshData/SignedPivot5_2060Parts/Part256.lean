import Levine.ChartWalshData.SignedPivot5_2060Parts.Part253

namespace Levine.ChartWalshPrice.SignedPivot5_2060

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok59 :
    LocalDoubleCut.Six.test grid5.rotate 2060 six59 ps59 entry59
      (pool.extend plan 59) guard 59 = true := by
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
theorem resolved59 : Star.Resolved 5 2060 (pool.extend plan 59) guard 59 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six59 ps59
    entry59 (pool.extend plan 59) guard 59 ok59

end Levine.ChartWalshPrice.SignedPivot5_2060


namespace Levine.ChartWalshPrice.SignedPivot5_2060

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def six58 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨1, ![0, 0, 1, 0, 10, 20, 2, 0, 4, 8, 8, 0, 16, 0, 16], ![true, true, false, true, false, false, true, false, true, true, false, true, false, false, true], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]]⟩
def ps58 : List LocalDoubleCut.Six.Pivot := [(2, 3), (0, 9), (6, 8), (0, 12), (3, 4), (1, 7), (5, 8), (2, 9), (3, 13), (0, 6), (9, 12), (3, 7), (4, 6), (11, 14), (8, 13), (1, 4), (2, 14), (7, 8), (0, 1), (1, 9), (6, 9), (6, 10), (1, 3), (3, 6), (3, 10), (4, 9), (6, 11), (6, 14), (13, 14)]
def entry58 : Sparse.Entry 15 := ⟨scheme58, [0, 4, 87, 99, 18, 28, 35, 85, 2, 8, 44, 47, 20, 54, 55, 37, 3, 5, 38, 36, 49, 15, 78, 56, 57, 58, 100, 101], addr58⟩

end Levine.ChartWalshPrice.SignedPivot5_2060
