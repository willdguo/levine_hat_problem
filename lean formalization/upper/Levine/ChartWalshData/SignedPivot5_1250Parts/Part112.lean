import Levine.ChartWalshData.SignedPivot5_1250Parts.Part109

namespace Levine.ChartWalshPrice.SignedPivot5_1250

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok56 :
    LocalDoubleCut.Six.test grid5.rotate 1250 six56 ps56 entry56
      (pool.extend plan 56) guard 56 = true := by
  apply LocalDoubleCut.Six.test_of_sparse
  kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1250


namespace Levine.ChartWalshPrice.SignedPivot5_1250

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem resolved56 : Star.Resolved 5 1250 (pool.extend plan 56) guard 56 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six56 ps56
    entry56 (pool.extend plan 56) guard 56 ok56

end Levine.ChartWalshPrice.SignedPivot5_1250


namespace Levine.ChartWalshPrice.SignedPivot5_1250

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def six55 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨1, ![0, 0, 1, 0, 30, 2, 4, 0, 8, 0, 8, 16, 16, 0, 16], ![true, false, true, false, true, false, true, false, true, false, true, false, true, false, true], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]]⟩
def ps55 : List LocalDoubleCut.Six.Pivot := [(4, 6), (0, 2), (7, 14), (6, 14), (2, 4), (2, 5), (10, 14), (4, 5), (0, 10), (3, 10), (0, 4), (5, 10), (8, 14), (0, 3), (2, 10)]
def entry55 : Sparse.Entry 15 := ⟨scheme55, [0, 6, 37, 5, 9, 11, 38, 39], addr55⟩

end Levine.ChartWalshPrice.SignedPivot5_1250
