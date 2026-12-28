import Levine.ChartWalshData.SignedPivot5_950Parts.Part150

namespace Levine.ChartWalshPrice.SignedPivot5_950

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok57 :
    LocalDoubleCut.Six.test grid5.rotate 950 six57 ps57 entry57
      (pool.extend plan 57) guard 57 = true := by
  apply LocalDoubleCut.Six.test_of_sparse
  kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_950


namespace Levine.ChartWalshPrice.SignedPivot5_950

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem resolved57 : Star.Resolved 5 950 (pool.extend plan 57) guard 57 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six57 ps57
    entry57 (pool.extend plan 57) guard 57 ok57

end Levine.ChartWalshPrice.SignedPivot5_950


namespace Levine.ChartWalshPrice.SignedPivot5_950

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def six56 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨1, ![0, 0, 1, 0, 2, 0, 12, 0, 4, 24, 0, 0, 0, 8, 16], ![true, false, true, true, false, true, false, true, false, true, false, false, true, false, true], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]]⟩
def ps56 : List LocalDoubleCut.Six.Pivot := [(2, 4), (1, 9), (2, 13), (6, 14), (8, 9), (5, 7), (11, 14), (3, 9), (8, 14), (3, 10), (0, 5), (2, 9), (2, 3), (4, 9)]
def entry56 : Sparse.Entry 15 := ⟨scheme56, [0, 8, 1, 17, 22, 18, 10], addr56⟩

end Levine.ChartWalshPrice.SignedPivot5_950
