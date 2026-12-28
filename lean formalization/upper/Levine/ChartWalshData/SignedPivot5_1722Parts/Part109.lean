import Levine.ChartWalshData.SignedPivot5_1722Parts.Part106

namespace Levine.ChartWalshPrice.SignedPivot5_1722

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok61 :
    LocalDoubleCut.Six.test grid5.rotate 1722 six61 ps61 entry61
      (pool.extend plan 61) guard 61 = true := by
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
theorem resolved61 : Star.Resolved 5 1722 (pool.extend plan 61) guard 61 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six61 ps61
    entry61 (pool.extend plan 61) guard 61 ok61

end Levine.ChartWalshPrice.SignedPivot5_1722


namespace Levine.ChartWalshPrice.SignedPivot5_1722

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def six60 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨1, ![0, 0, 1, 0, 14, 24, 2, 0, 4, 8, 8, 0, 16, 16, 16], ![true, true, false, false, true, true, false, false, true, true, false, false, true, true, false], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]]⟩
def ps60 : List LocalDoubleCut.Six.Pivot := [(1, 6), (4, 8), (1, 2), (8, 13), (6, 9), (5, 7), (4, 13), (1, 8), (3, 4), (5, 8), (3, 8), (4, 11), (0, 5), (2, 4), (5, 14)]
def entry60 : Sparse.Entry 15 := ⟨scheme60, [0, 6, 1, 10, 3, 13, 4, 11, 37, 47, 38, 50], addr60⟩

end Levine.ChartWalshPrice.SignedPivot5_1722
