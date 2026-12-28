import Levine.ChartWalshData.SignedPivot5_2072Parts.Part169

namespace Levine.ChartWalshPrice.SignedPivot5_2072

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok63 :
    LocalDoubleCut.Six.test grid5.rotate 2072 six63 ps63 entry63
      (pool.extend plan 63) guard 63 = true := by
  apply LocalDoubleCut.Six.test_of_sparse
  kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_2072


namespace Levine.ChartWalshPrice.SignedPivot5_2072

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem resolved63 : Star.Resolved 5 2072 (pool.extend plan 63) guard 63 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six63 ps63
    entry63 (pool.extend plan 63) guard 63 ok63

end Levine.ChartWalshPrice.SignedPivot5_2072


namespace Levine.ChartWalshPrice.SignedPivot5_2072

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def six62 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨1, ![0, 0, 1, 0, 10, 20, 2, 0, 4, 8, 8, 0, 16, 16, 16], ![true, false, true, false, true, false, true, true, false, true, false, true, false, true, false], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]]⟩
def ps62 : List LocalDoubleCut.Six.Pivot := [(3, 7), (9, 13), (4, 6), (2, 5), (2, 4), (7, 13), (6, 10), (6, 13), (2, 8), (1, 11), (2, 6), (4, 13), (7, 12), (1, 2), (9, 11), (4, 11), (6, 8), (1, 4), (2, 7), (2, 12)]
def entry62 : Sparse.Entry 15 := ⟨scheme62, [0, 12, 7, 5, 6, 8, 3, 24, 58, 28, 29, 59], addr62⟩

end Levine.ChartWalshPrice.SignedPivot5_2072
