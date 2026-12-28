import Levine.ChartWalshData.SignedPivot5_2060Parts.Part241

namespace Levine.ChartWalshPrice.SignedPivot5_2060

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok63 :
    LocalDoubleCut.Six.test grid5.rotate 2060 six63 ps63 entry63
      (pool.extend plan 63) guard 63 = true := by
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
theorem resolved63 : Star.Resolved 5 2060 (pool.extend plan 63) guard 63 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six63 ps63
    entry63 (pool.extend plan 63) guard 63 ok63

end Levine.ChartWalshPrice.SignedPivot5_2060


namespace Levine.ChartWalshPrice.SignedPivot5_2060

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def six62 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨1, ![0, 0, 1, 0, 10, 20, 2, 0, 4, 8, 8, 0, 16, 0, 16], ![true, false, true, false, true, false, true, true, false, true, false, true, false, true, false], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]]⟩
def ps62 : List LocalDoubleCut.Six.Pivot := [(2, 6), (0, 9), (2, 13), (7, 12), (4, 6), (3, 4), (6, 8), (7, 13), (4, 5), (2, 4), (0, 6), (3, 13), (7, 9), (12, 13), (1, 6), (2, 7), (4, 11), (6, 9), (6, 12), (0, 3), (0, 13), (1, 4), (2, 8), (4, 14), (10, 13)]
def entry62 : Sparse.Entry 15 := ⟨scheme62, [0, 3, 59, 8, 39, 64, 96, 29, 28, 38, 7, 16, 37, 36, 65, 5, 19, 49, 54, 33, 61, 86, 66, 67, 68, 69, 103], addr62⟩

end Levine.ChartWalshPrice.SignedPivot5_2060
