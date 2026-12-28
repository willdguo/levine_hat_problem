import Levine.ChartWalshData.SignedPivot5_788Parts.Part165

namespace Levine.ChartWalshPrice.SignedPivot5_788

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok54 :
    LocalDoubleCut.Six.test grid5.rotate 788 six54 ps54 entry54
      (pool.extend plan 54) guard 54 = true := by
  apply LocalDoubleCut.Six.test_of_sparse
  kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_788


namespace Levine.ChartWalshPrice.SignedPivot5_788

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem resolved54 : Star.Resolved 5 788 (pool.extend plan 54) guard 54 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six54 ps54
    entry54 (pool.extend plan 54) guard 54 ok54

end Levine.ChartWalshPrice.SignedPivot5_788


namespace Levine.ChartWalshPrice.SignedPivot5_788

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def six53 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨2, ![0, 0, 1, 0, 2, 16, 20, 0, 4, 8, 16, 8, 0, 16, 16], ![false, true, true, false, false, true, true, false, false, true, true, false, false, true, true], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [2], [0, 2], [2], [0, 2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2]]⟩
def ps53 : List LocalDoubleCut.Six.Pivot := [(4, 6), (1, 6), (2, 8), (2, 3), (2, 11), (0, 10), (12, 14), (7, 9), (7, 10), (6, 11), (1, 9), (2, 6), (0, 5)]
def entry53 : Sparse.Entry 15 := ⟨scheme53, [3, 0, 2, 6, 7], addr53⟩

end Levine.ChartWalshPrice.SignedPivot5_788
