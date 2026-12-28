import Levine.ChartWalshData.SignedPivot5_2163Parts.Part234

namespace Levine.ChartWalshPrice.SignedPivot5_2163

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok58 :
    LocalDoubleCut.Six.test grid5.rotate 2163 six58 ps58 entry58
      (pool.extend plan 58) guard 58 = true := by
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
theorem resolved58 : Star.Resolved 5 2163 (pool.extend plan 58) guard 58 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six58 ps58
    entry58 (pool.extend plan 58) guard 58 ok58

end Levine.ChartWalshPrice.SignedPivot5_2163


namespace Levine.ChartWalshPrice.SignedPivot5_2163

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def six57 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨1, ![0, 0, 1, 0, 2, 20, 2, 0, 4, 0, 8, 0, 8, 16, 16], ![true, true, false, false, true, true, false, true, false, false, true, true, false, false, true], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]]⟩
def ps57 : List LocalDoubleCut.Six.Pivot := [(2, 10), (4, 5), (0, 12), (6, 10), (0, 5), (4, 11), (0, 6), (2, 11), (7, 12), (8, 10), (1, 4), (2, 14), (4, 9), (11, 13), (8, 11), (0, 11), (1, 5), (4, 10), (9, 14), (0, 4), (1, 2), (4, 13), (5, 12), (0, 2), (2, 4), (3, 7), (5, 6)]
def entry57 : Sparse.Entry 15 := ⟨scheme57, [0, 10, 36, 13, 45, 8, 1, 16, 39, 46, 47, 14, 40, 18, 48, 49], addr57⟩

end Levine.ChartWalshPrice.SignedPivot5_2163
