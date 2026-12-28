import Levine.ChartWalshData.SignedPivot5_950Parts.Part144

namespace Levine.ChartWalshPrice.SignedPivot5_950

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok59 :
    LocalDoubleCut.Six.test grid5.rotate 950 six59 ps59 entry59
      (pool.extend plan 59) guard 59 = true := by
  apply LocalDoubleCut.Six.test_of_sparse
  kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_950


namespace Levine.ChartWalshPrice.SignedPivot5_950

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem resolved59 : Star.Resolved 5 950 (pool.extend plan 59) guard 59 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six59 ps59
    entry59 (pool.extend plan 59) guard 59 ok59

end Levine.ChartWalshPrice.SignedPivot5_950


namespace Levine.ChartWalshPrice.SignedPivot5_950

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def six58 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨1, ![0, 0, 1, 0, 2, 0, 12, 0, 4, 24, 0, 0, 0, 8, 16], ![true, true, false, true, false, false, true, false, true, true, false, true, false, false, true], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]]⟩
def ps58 : List LocalDoubleCut.Six.Pivot := [(2, 9), (6, 7), (4, 9), (6, 8), (3, 7), (1, 11), (2, 14), (3, 4), (9, 12), (7, 14), (5, 6), (1, 4)]
def entry58 : Sparse.Entry 15 := ⟨scheme58, [0, 1, 42, 2, 3, 39, 8, 16, 7], addr58⟩

end Levine.ChartWalshPrice.SignedPivot5_950
