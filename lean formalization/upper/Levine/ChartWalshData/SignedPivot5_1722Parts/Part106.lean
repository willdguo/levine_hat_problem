import Levine.ChartWalshData.SignedPivot5_1722Parts.Part103

namespace Levine.ChartWalshPrice.SignedPivot5_1722

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok62 :
    LocalDoubleCut.Six.test grid5.rotate 1722 six62 ps62 entry62
      (pool.extend plan 62) guard 62 = true := by
  apply LocalDoubleCut.Six.test_of_sparse
  kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1722


namespace Levine.ChartWalshPrice.SignedPivot5_1722

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem resolved62 : Star.Resolved 5 1722 (pool.extend plan 62) guard 62 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six62 ps62
    entry62 (pool.extend plan 62) guard 62 ok62

end Levine.ChartWalshPrice.SignedPivot5_1722


namespace Levine.ChartWalshPrice.SignedPivot5_1722

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def six61 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨1, ![0, 0, 1, 0, 14, 24, 2, 0, 4, 8, 8, 0, 16, 16, 16], ![true, false, true, true, false, true, false, false, true, false, true, true, false, true, false], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]]⟩
def ps61 : List LocalDoubleCut.Six.Pivot := [(2, 13), (5, 8), (2, 11), (1, 2), (7, 8), (8, 13), (2, 5), (4, 11), (3, 6), (3, 10), (4, 5), (1, 8), (2, 8), (0, 9), (3, 5)]
def entry61 : Sparse.Entry 15 := ⟨scheme61, [0, 11, 13, 3, 5, 51, 1, 14, 18], addr61⟩

end Levine.ChartWalshPrice.SignedPivot5_1722
