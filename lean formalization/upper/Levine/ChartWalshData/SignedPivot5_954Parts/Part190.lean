import Levine.ChartWalshData.SignedPivot5_954Parts.Part187

namespace Levine.ChartWalshPrice.SignedPivot5_954

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok57 :
    LocalDoubleCut.Six.test grid5.rotate 954 six57 ps57 entry57
      (pool.extend plan 57) guard 57 = true := by
  apply LocalDoubleCut.Six.test_of_sparse
  kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_954


namespace Levine.ChartWalshPrice.SignedPivot5_954

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem resolved57 : Star.Resolved 5 954 (pool.extend plan 57) guard 57 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six57 ps57
    entry57 (pool.extend plan 57) guard 57 ok57

end Levine.ChartWalshPrice.SignedPivot5_954


namespace Levine.ChartWalshPrice.SignedPivot5_954

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def six56 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨1, ![0, 0, 1, 0, 2, 0, 12, 0, 4, 8, 0, 16, 16, 8, 16], ![true, false, true, true, false, true, false, true, false, true, false, false, true, false, true], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]]⟩
def ps56 : List LocalDoubleCut.Six.Pivot := [(4, 7), (2, 10), (5, 9), (5, 11), (6, 7), (5, 8), (2, 12), (8, 9), (5, 13), (7, 11), (9, 14), (5, 6), (6, 9), (7, 12), (0, 7), (2, 11), (2, 13), (2, 5), (4, 9), (8, 14)]
def entry56 : Sparse.Entry 15 := ⟨scheme56, [0, 1, 15, 7, 9, 6, 20, 8, 17, 24, 51, 52, 28, 58], addr56⟩

end Levine.ChartWalshPrice.SignedPivot5_954
