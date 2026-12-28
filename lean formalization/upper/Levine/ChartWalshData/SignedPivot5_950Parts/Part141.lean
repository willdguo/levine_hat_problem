import Levine.ChartWalshData.SignedPivot5_950Parts.Part138

namespace Levine.ChartWalshPrice.SignedPivot5_950

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok61 :
    LocalDoubleCut.Six.test grid5.rotate 950 six61 ps61 entry61
      (pool.extend plan 61) guard 61 = true := by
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
theorem resolved61 : Star.Resolved 5 950 (pool.extend plan 61) guard 61 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six61 ps61
    entry61 (pool.extend plan 61) guard 61 ok61

end Levine.ChartWalshPrice.SignedPivot5_950


namespace Levine.ChartWalshPrice.SignedPivot5_950

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def six60 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨1, ![0, 0, 1, 0, 2, 0, 12, 0, 4, 24, 0, 0, 0, 8, 16], ![true, true, false, false, true, true, false, false, true, true, false, false, true, true, false], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]]⟩
def ps60 : List LocalDoubleCut.Six.Pivot := [(2, 4), (6, 8), (0, 13), (9, 11), (4, 10), (5, 7), (3, 9), (2, 9), (8, 9), (0, 5), (1, 4), (9, 12), (0, 4), (0, 11), (11, 13)]
def entry60 : Sparse.Entry 15 := ⟨scheme60, [0, 8, 17, 25, 2, 1, 36, 22, 13, 38, 26], addr60⟩

end Levine.ChartWalshPrice.SignedPivot5_950
