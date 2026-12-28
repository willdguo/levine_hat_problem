import Levine.ChartWalshData.SignedPivot5_493Parts.Part085

namespace Levine.ChartWalshPrice.SignedPivot5_493

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok64 :
    LocalDoubleCut.Six.test grid5.rotate 493 six64 ps64 entry64
      (pool.extend plan 64) guard 64 = true := by
  apply LocalDoubleCut.Six.test_of_sparse
  kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_493


namespace Levine.ChartWalshPrice.SignedPivot5_493

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem resolved64 : Star.Resolved 5 493 (pool.extend plan 64) guard 64 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six64 ps64
    entry64 (pool.extend plan 64) guard 64 ok64

end Levine.ChartWalshPrice.SignedPivot5_493


namespace Levine.ChartWalshPrice.SignedPivot5_493

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def six63 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨2, ![0, 0, 1, 0, 2, 4, 4, 0, 8, 24, 8, 0, 0, 16, 16], ![false, true, true, true, true, false, false, false, false, true, true, true, true, false, false], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [2], [0, 2], [2], [0, 2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2]]⟩
def ps63 : List LocalDoubleCut.Six.Pivot := [(2, 3), (1, 8), (7, 9), (10, 12), (4, 6), (1, 13), (2, 12), (2, 4), (0, 1)]
def entry63 : Sparse.Entry 15 := ⟨scheme63, [3, 2, 14, 6, 0], addr63⟩

end Levine.ChartWalshPrice.SignedPivot5_493
