import Levine.ChartWalshData.SignedPivot5_2163Parts.Part222

namespace Levine.ChartWalshPrice.SignedPivot5_2163

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok62 :
    LocalDoubleCut.Six.test grid5.rotate 2163 six62 ps62 entry62
      (pool.extend plan 62) guard 62 = true := by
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
theorem resolved62 : Star.Resolved 5 2163 (pool.extend plan 62) guard 62 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six62 ps62
    entry62 (pool.extend plan 62) guard 62 ok62

end Levine.ChartWalshPrice.SignedPivot5_2163


namespace Levine.ChartWalshPrice.SignedPivot5_2163

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def six61 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨1, ![0, 0, 1, 0, 2, 20, 2, 0, 4, 0, 8, 0, 8, 16, 16], ![true, false, true, true, false, true, false, false, true, false, true, true, false, true, false], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]]⟩
def ps61 : List LocalDoubleCut.Six.Pivot := [(2, 12), (2, 13), (2, 4), (2, 11), (2, 10), (5, 10), (3, 14), (3, 9), (0, 11), (0, 8), (2, 3), (8, 13), (0, 6), (4, 11), (0, 2), (2, 5), (6, 8), (0, 3), (0, 4), (0, 12), (5, 11), (3, 7), (4, 8), (8, 11)]
def entry61 : Sparse.Entry 15 := ⟨scheme61, [0, 4, 10, 36, 23, 19, 7], addr61⟩

end Levine.ChartWalshPrice.SignedPivot5_2163
