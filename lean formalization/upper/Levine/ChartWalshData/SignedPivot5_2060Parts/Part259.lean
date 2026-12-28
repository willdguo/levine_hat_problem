import Levine.ChartWalshData.SignedPivot5_2060Parts.Part256

namespace Levine.ChartWalshPrice.SignedPivot5_2060

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok58 :
    LocalDoubleCut.Six.test grid5.rotate 2060 six58 ps58 entry58
      (pool.extend plan 58) guard 58 = true := by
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
theorem resolved58 : Star.Resolved 5 2060 (pool.extend plan 58) guard 58 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six58 ps58
    entry58 (pool.extend plan 58) guard 58 ok58

end Levine.ChartWalshPrice.SignedPivot5_2060


namespace Levine.ChartWalshPrice.SignedPivot5_2060

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def six57 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨1, ![0, 0, 1, 0, 10, 20, 2, 0, 4, 8, 8, 0, 16, 0, 16], ![true, true, false, false, true, true, false, true, false, false, true, true, false, false, true], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]]⟩
def ps57 : List LocalDoubleCut.Six.Pivot := [(2, 4), (4, 5), (6, 10), (2, 7), (1, 11), (0, 9), (7, 12), (0, 6), (3, 4), (0, 5), (10, 13), (1, 6), (4, 11), (2, 5), (8, 11), (10, 12), (3, 7), (0, 8), (0, 3), (0, 12), (4, 7), (0, 2), (1, 2), (4, 9), (5, 9)]
def entry57 : Sparse.Entry 15 := ⟨scheme57, [0, 29, 49, 17, 19, 50, 2, 1, 44, 95, 5, 38, 28, 10, 25, 93, 96, 6, 20, 24, 46, 47, 77, 80, 51, 52, 53, 97, 98], addr57⟩

end Levine.ChartWalshPrice.SignedPivot5_2060
