import Levine.ChartWalshData.SignedPivot5_383Parts.Part142

namespace Levine.ChartWalshPrice.SignedPivot5_383

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok56 :
    LocalDoubleCut.Six.test grid5.rotate 383 six56 ps56 entry56
      (pool.extend plan 56) guard 56 = true := by
  apply LocalDoubleCut.Six.test_of_sparse
  kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_383


namespace Levine.ChartWalshPrice.SignedPivot5_383

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem resolved56 : Star.Resolved 5 383 (pool.extend plan 56) guard 56 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six56 ps56
    entry56 (pool.extend plan 56) guard 56 ok56

end Levine.ChartWalshPrice.SignedPivot5_383


namespace Levine.ChartWalshPrice.SignedPivot5_383

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def six55 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨1, ![0, 0, 1, 0, 2, 4, 4, 0, 8, 16, 8, 0, 0, 16, 0], ![true, false, true, false, true, false, true, false, true, false, true, false, true, false, true], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]]⟩
def ps55 : List LocalDoubleCut.Six.Pivot := [(2, 4), (4, 14), (4, 6), (7, 14), (4, 10), (2, 14), (2, 8), (0, 5), (8, 9), (2, 7), (10, 14), (0, 4), (1, 2), (8, 14), (0, 2), (4, 11), (8, 12), (0, 14), (2, 6), (4, 13), (0, 9), (1, 4), (1, 8)]
def entry55 : Sparse.Entry 15 := ⟨scheme55, [0, 15, 14, 7, 33, 43, 44, 45, 16, 17, 46, 9, 18, 19, 20, 21, 47], addr55⟩

end Levine.ChartWalshPrice.SignedPivot5_383
