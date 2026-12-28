import Levine.ChartWalshData.SignedPivot5_392Parts.Part094

namespace Levine.ChartWalshPrice.SignedPivot5_392

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok61 :
    LocalDoubleCut.Six.test grid5.rotate 392 six61 ps61 entry61
      (pool.extend plan 61) guard 61 = true := by
  apply LocalDoubleCut.Six.test_of_sparse
  kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_392


namespace Levine.ChartWalshPrice.SignedPivot5_392

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem resolved61 : Star.Resolved 5 392 (pool.extend plan 61) guard 61 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six61 ps61
    entry61 (pool.extend plan 61) guard 61 ok61

end Levine.ChartWalshPrice.SignedPivot5_392


namespace Levine.ChartWalshPrice.SignedPivot5_392

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def six60 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨1, ![0, 0, 1, 0, 2, 4, 4, 0, 8, 0, 8, 16, 16, 16, 0], ![true, true, false, false, true, true, false, false, true, true, false, false, true, true, false], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]]⟩
def ps60 : List LocalDoubleCut.Six.Pivot := [(8, 14), (3, 8), (2, 4), (9, 13), (5, 7), (5, 14), (8, 13), (4, 7), (0, 10), (6, 9), (4, 5), (0, 1), (0, 11)]
def entry60 : Sparse.Entry 15 := ⟨scheme60, [0, 8, 40, 44, 1, 13, 4, 14], addr60⟩

end Levine.ChartWalshPrice.SignedPivot5_392
