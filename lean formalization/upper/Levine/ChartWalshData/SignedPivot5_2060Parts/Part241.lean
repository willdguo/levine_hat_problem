import Levine.ChartWalshData.SignedPivot5_2060Parts.Part238

namespace Levine.ChartWalshPrice.SignedPivot5_2060

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok64 :
    LocalDoubleCut.Six.test grid5.rotate 2060 six64 ps64 entry64
      (pool.extend plan 64) guard 64 = true := by
  apply LocalDoubleCut.Six.test_of_sparse
  kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_2060


namespace Levine.ChartWalshPrice.SignedPivot5_2060

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem resolved64 : Star.Resolved 5 2060 (pool.extend plan 64) guard 64 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six64 ps64
    entry64 (pool.extend plan 64) guard 64 ok64

end Levine.ChartWalshPrice.SignedPivot5_2060


namespace Levine.ChartWalshPrice.SignedPivot5_2060

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def six63 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨2, ![0, 0, 1, 0, 10, 20, 2, 0, 4, 8, 8, 0, 16, 0, 16], ![false, true, true, true, true, false, false, false, false, true, true, true, true, false, false], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [2], [0, 2], [2], [0, 2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2]]⟩
def ps63 : List LocalDoubleCut.Six.Pivot := [(2, 6), (2, 7), (4, 12), (0, 9), (9, 12), (1, 4), (3, 13), (2, 9), (3, 4), (3, 6), (2, 10), (11, 12), (1, 10), (7, 12), (0, 4), (1, 12), (7, 10), (2, 12), (4, 11), (0, 3), (2, 3), (4, 13), (5, 12)]
def entry63 : Sparse.Entry 15 := ⟨scheme63, [0, 84, 11, 1, 44, 59, 42, 15, 47, 20, 7, 29, 8, 81, 70, 34, 5, 39, 64, 35, 78, 98, 71, 104, 105], addr63⟩

end Levine.ChartWalshPrice.SignedPivot5_2060
