import Levine.ChartWalshData.SignedPivot5_1661Parts.Part125

namespace Levine.ChartWalshPrice.SignedPivot5_1661

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok52 :
    LocalDoubleCut.Six.test grid5.rotate 1661 six52 ps52 entry52
      (pool.extend plan 52) guard 52 = true := by
  apply LocalDoubleCut.Six.test_of_sparse
  kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1661


namespace Levine.ChartWalshPrice.SignedPivot5_1661

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem resolved52 : Star.Resolved 5 1661 (pool.extend plan 52) guard 52 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six52 ps52
    entry52 (pool.extend plan 52) guard 52 ok52

end Levine.ChartWalshPrice.SignedPivot5_1661


namespace Levine.ChartWalshPrice.SignedPivot5_1661

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def six51 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨8, ![0, 0, 1, 0, 22, 24, 2, 0, 4, 8, 8, 0, 16, 0, 0], ![false, false, false, false, false, false, false, true, true, true, true, true, true, true, true], ![[0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2], [], [0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2]]⟩
def ps51 : List LocalDoubleCut.Six.Pivot := [(6, 8), (2, 7), (1, 8), (12, 14), (3, 8), (7, 9), (4, 7), (6, 9), (8, 11), (6, 7), (8, 12), (2, 11), (1, 14), (2, 9), (3, 10)]
def entry51 : Sparse.Entry 15 := ⟨scheme51, [0, 1, 2, 3, 4, 5, 6, 35], addr51⟩

end Levine.ChartWalshPrice.SignedPivot5_1661
