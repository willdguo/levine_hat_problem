import Levine.ChartWalshData.SignedPivot5_2060Parts.Part259

namespace Levine.ChartWalshPrice.SignedPivot5_2060

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok57 :
    LocalDoubleCut.Six.test grid5.rotate 2060 six57 ps57 entry57
      (pool.extend plan 57) guard 57 = true := by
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
theorem resolved57 : Star.Resolved 5 2060 (pool.extend plan 57) guard 57 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six57 ps57
    entry57 (pool.extend plan 57) guard 57 ok57

end Levine.ChartWalshPrice.SignedPivot5_2060


namespace Levine.ChartWalshPrice.SignedPivot5_2060

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def six56 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨1, ![0, 0, 1, 0, 10, 20, 2, 0, 4, 8, 8, 0, 16, 0, 16], ![true, false, true, true, false, true, false, true, false, true, false, false, true, false, true], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]]⟩
def ps56 : List LocalDoubleCut.Six.Pivot := [(2, 4), (2, 6), (0, 9), (7, 12), (3, 13), (2, 8), (3, 4), (0, 5), (2, 5), (3, 6), (9, 12), (6, 14), (1, 2), (4, 12), (2, 3), (2, 9), (0, 6), (2, 10), (7, 13), (11, 12), (1, 3), (5, 7), (5, 12)]
def entry56 : Sparse.Entry 15 := ⟨scheme56, [0, 8, 44, 3, 1, 48, 29, 4, 77, 93, 89, 81, 94], addr56⟩

end Levine.ChartWalshPrice.SignedPivot5_2060
