import Levine.ChartWalshData.SignedPivot5_2072Parts.Part175

namespace Levine.ChartWalshPrice.SignedPivot5_2072

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok61 :
    LocalDoubleCut.Six.test grid5.rotate 2072 six61 ps61 entry61
      (pool.extend plan 61) guard 61 = true := by
  apply LocalDoubleCut.Six.test_of_sparse
  kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_2072


namespace Levine.ChartWalshPrice.SignedPivot5_2072

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem resolved61 : Star.Resolved 5 2072 (pool.extend plan 61) guard 61 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six61 ps61
    entry61 (pool.extend plan 61) guard 61 ok61

end Levine.ChartWalshPrice.SignedPivot5_2072


namespace Levine.ChartWalshPrice.SignedPivot5_2072

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def six60 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨1, ![0, 0, 1, 0, 10, 20, 2, 0, 4, 8, 8, 0, 16, 16, 16], ![true, true, false, false, true, true, false, false, true, true, false, false, true, true, false], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]]⟩
def ps60 : List LocalDoubleCut.Six.Pivot := [(6, 13), (2, 9), (4, 5), (4, 10), (8, 13), (7, 13), (4, 12), (5, 9), (0, 11), (9, 13), (1, 8), (2, 4), (1, 6), (1, 9), (3, 13), (4, 9), (1, 2), (4, 13), (0, 3), (5, 7), (5, 12)]
def entry60 : Sparse.Entry 15 := ⟨scheme60, [0, 2, 1, 57, 12, 3, 5, 15, 17, 9], addr60⟩

end Levine.ChartWalshPrice.SignedPivot5_2072
