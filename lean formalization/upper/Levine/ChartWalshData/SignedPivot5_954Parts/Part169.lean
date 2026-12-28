import Levine.ChartWalshData.SignedPivot5_954Parts.Part166

namespace Levine.ChartWalshPrice.SignedPivot5_954

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok64 :
    LocalDoubleCut.Six.test grid5.rotate 954 six64 ps64 entry64
      (pool.extend plan 64) guard 64 = true := by
  apply LocalDoubleCut.Six.test_of_sparse
  kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_954


namespace Levine.ChartWalshPrice.SignedPivot5_954

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem resolved64 : Star.Resolved 5 954 (pool.extend plan 64) guard 64 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six64 ps64
    entry64 (pool.extend plan 64) guard 64 ok64

end Levine.ChartWalshPrice.SignedPivot5_954


namespace Levine.ChartWalshPrice.SignedPivot5_954

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def six63 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨2, ![0, 0, 1, 0, 2, 0, 12, 0, 4, 8, 0, 16, 16, 8, 16], ![false, true, true, true, true, false, false, false, false, true, true, true, true, false, false], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [2], [0, 2], [2], [0, 2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2]]⟩
def ps63 : List LocalDoubleCut.Six.Pivot := [(4, 10), (5, 9), (0, 4), (2, 8), (9, 11), (2, 7), (4, 12), (6, 9), (8, 9), (2, 12), (2, 5), (4, 13), (2, 13), (6, 10), (8, 11), (10, 11), (10, 12), (1, 4), (2, 9), (4, 7), (4, 5)]
def entry63 : Sparse.Entry 15 := ⟨scheme63, [0, 1, 15, 7, 24, 32, 9, 6, 5, 35], addr63⟩

end Levine.ChartWalshPrice.SignedPivot5_954
