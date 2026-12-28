import Levine.ChartWalshData.SignedPivot5_2163Parts.Part240

namespace Levine.ChartWalshPrice.SignedPivot5_2163

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok56 :
    LocalDoubleCut.Six.test grid5.rotate 2163 six56 ps56 entry56
      (pool.extend plan 56) guard 56 = true := by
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
theorem resolved56 : Star.Resolved 5 2163 (pool.extend plan 56) guard 56 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six56 ps56
    entry56 (pool.extend plan 56) guard 56 ok56

end Levine.ChartWalshPrice.SignedPivot5_2163


namespace Levine.ChartWalshPrice.SignedPivot5_2163

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def six55 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨1, ![0, 0, 1, 0, 2, 20, 2, 0, 4, 0, 8, 0, 8, 16, 16], ![true, false, true, false, true, false, true, false, true, false, true, false, true, false, true], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]]⟩
def ps55 : List LocalDoubleCut.Six.Pivot := [(2, 12), (12, 13), (2, 10), (0, 3), (4, 10), (6, 14), (4, 8), (6, 9), (4, 7), (5, 10), (0, 6), (3, 14), (0, 4), (0, 2), (5, 8), (9, 14), (2, 11), (0, 13), (5, 6), (1, 10), (2, 6), (0, 11), (2, 8), (3, 4), (4, 11)]
def entry55 : Sparse.Entry 15 := ⟨scheme55, [0, 16, 4, 39, 3, 11, 43], addr55⟩

end Levine.ChartWalshPrice.SignedPivot5_2163
