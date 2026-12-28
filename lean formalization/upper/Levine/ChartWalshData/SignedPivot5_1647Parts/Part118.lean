import Levine.ChartWalshData.SignedPivot5_1647Parts.Part115

namespace Levine.ChartWalshPrice.SignedPivot5_1647

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok62 :
    LocalDoubleCut.Six.test grid5.rotate 1647 six62 ps62 entry62
      (pool.extend plan 62) guard 62 = true := by
  apply LocalDoubleCut.Six.test_of_sparse
  kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1647


namespace Levine.ChartWalshPrice.SignedPivot5_1647

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem resolved62 : Star.Resolved 5 1647 (pool.extend plan 62) guard 62 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six62 ps62
    entry62 (pool.extend plan 62) guard 62 ok62

end Levine.ChartWalshPrice.SignedPivot5_1647


namespace Levine.ChartWalshPrice.SignedPivot5_1647

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def six61 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨1, ![0, 0, 1, 0, 14, 8, 2, 0, 4, 0, 8, 0, 0, 16, 16], ![true, false, true, true, false, true, false, false, true, false, true, true, false, true, false], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]]⟩
def ps61 : List LocalDoubleCut.Six.Pivot := [(2, 4), (5, 6), (2, 8), (3, 5), (2, 10), (5, 8), (2, 3), (3, 12), (3, 4), (2, 12), (0, 10), (2, 11), (3, 10), (5, 9), (3, 14), (1, 5)]
def entry61 : Sparse.Entry 15 := ⟨scheme61, [0, 25, 32, 3, 4, 7, 1, 50], addr61⟩

end Levine.ChartWalshPrice.SignedPivot5_1647
