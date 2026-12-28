import Levine.ChartWalshData.SignedPivot5_422Parts.Part137

namespace Levine.ChartWalshPrice.SignedPivot5_422

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok63 :
    LocalDoubleCut.Six.test grid5.rotate 422 six63 ps63 entry63
      (pool.extend plan 63) guard 63 = true := by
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
theorem resolved63 : Star.Resolved 5 422 (pool.extend plan 63) guard 63 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six63 ps63
    entry63 (pool.extend plan 63) guard 63 ok63

end Levine.ChartWalshPrice.SignedPivot5_422


namespace Levine.ChartWalshPrice.SignedPivot5_422

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def six62 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨1, ![0, 0, 1, 0, 2, 12, 4, 0, 8, 16, 8, 0, 0, 16, 16], ![true, false, true, false, true, false, true, true, false, true, false, true, false, true, false], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]]⟩
def ps62 : List LocalDoubleCut.Six.Pivot := [(5, 6), (2, 6), (4, 8), (4, 10), (2, 9), (0, 11), (2, 11), (6, 8), (0, 13), (1, 4), (0, 6), (3, 6), (4, 9), (5, 11), (1, 6)]
def entry62 : Sparse.Entry 15 := ⟨scheme62, [0, 2, 4, 23, 71, 1, 9, 25, 24, 11, 18, 12, 31, 36, 42, 43], addr62⟩

end Levine.ChartWalshPrice.SignedPivot5_422
