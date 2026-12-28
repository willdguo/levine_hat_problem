import Levine.ChartWalshData.SignedPivot5_2060Parts.Part274

namespace Levine.ChartWalshPrice.SignedPivot5_2060

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok52 :
    LocalDoubleCut.Six.test grid5.rotate 2060 six52 ps52 entry52
      (pool.extend plan 52) guard 52 = true := by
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
theorem resolved52 : Star.Resolved 5 2060 (pool.extend plan 52) guard 52 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six52 ps52
    entry52 (pool.extend plan 52) guard 52 ok52

end Levine.ChartWalshPrice.SignedPivot5_2060


namespace Levine.ChartWalshPrice.SignedPivot5_2060

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def six51 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨8, ![0, 0, 1, 0, 10, 20, 2, 0, 4, 8, 8, 0, 16, 0, 16], ![false, false, false, false, false, false, false, true, true, true, true, true, true, true, true], ![[0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2], [], [0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2]]⟩
def ps51 : List LocalDoubleCut.Six.Pivot := [(2, 7), (3, 13), (7, 12), (4, 9), (0, 9), (2, 12), (4, 11), (6, 14), (8, 10), (3, 8), (7, 13), (5, 11), (1, 12), (2, 8), (3, 9), (5, 10), (4, 7), (0, 12), (5, 8), (6, 9), (6, 12), (8, 13)]
def entry51 : Sparse.Entry 15 := ⟨scheme51, [0, 1, 2, 76, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86], addr51⟩

end Levine.ChartWalshPrice.SignedPivot5_2060
