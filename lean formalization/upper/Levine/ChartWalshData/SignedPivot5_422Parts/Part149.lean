import Levine.ChartWalshData.SignedPivot5_422Parts.Part146

namespace Levine.ChartWalshPrice.SignedPivot5_422

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok60 :
    LocalDoubleCut.Six.test grid5.rotate 422 six60 ps60 entry60
      (pool.extend plan 60) guard 60 = true := by
  apply LocalDoubleCut.Six.test_of_sparse
  kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_422


namespace Levine.ChartWalshPrice.SignedPivot5_422

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem resolved60 : Star.Resolved 5 422 (pool.extend plan 60) guard 60 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six60 ps60
    entry60 (pool.extend plan 60) guard 60 ok60

end Levine.ChartWalshPrice.SignedPivot5_422


namespace Levine.ChartWalshPrice.SignedPivot5_422

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def six59 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨1, ![0, 0, 1, 0, 2, 12, 4, 0, 8, 16, 8, 0, 0, 16, 16], ![true, true, false, true, false, false, true, true, false, false, true, false, true, true, false], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]]⟩
def ps59 : List LocalDoubleCut.Six.Pivot := [(5, 6), (4, 7), (1, 8), (6, 14), (0, 2), (6, 12), (2, 10), (0, 5), (6, 8), (1, 2), (3, 14), (0, 9), (1, 6), (5, 13), (3, 7), (0, 3), (1, 7)]
def entry59 : Sparse.Entry 15 := ⟨scheme59, [0, 3, 1, 30, 68, 69, 13, 27, 8, 36, 2, 22, 29, 25, 18], addr59⟩

end Levine.ChartWalshPrice.SignedPivot5_422
