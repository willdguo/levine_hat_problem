import Levine.ChartWalshData.SignedPivot5_788Parts.Part150

namespace Levine.ChartWalshPrice.SignedPivot5_788

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok59 :
    LocalDoubleCut.Six.test grid5.rotate 788 six59 ps59 entry59
      (pool.extend plan 59) guard 59 = true := by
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
theorem resolved59 : Star.Resolved 5 788 (pool.extend plan 59) guard 59 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six59 ps59
    entry59 (pool.extend plan 59) guard 59 ok59

end Levine.ChartWalshPrice.SignedPivot5_788


namespace Levine.ChartWalshPrice.SignedPivot5_788

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def six58 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨1, ![0, 0, 1, 0, 2, 16, 20, 0, 4, 8, 16, 8, 0, 16, 16], ![true, true, false, true, false, false, true, false, true, true, false, true, false, false, true], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]]⟩
def ps58 : List LocalDoubleCut.Six.Pivot := [(4, 8), (1, 6), (0, 11), (6, 11), (0, 8), (1, 7), (1, 8), (3, 6), (12, 14), (2, 3)]
def entry58 : Sparse.Entry 15 := ⟨scheme58, [0, 7, 1, 2, 3, 10], addr58⟩

end Levine.ChartWalshPrice.SignedPivot5_788
