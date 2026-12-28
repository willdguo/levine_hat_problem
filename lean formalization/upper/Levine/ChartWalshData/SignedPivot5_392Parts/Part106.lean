import Levine.ChartWalshData.SignedPivot5_392Parts.Part103

namespace Levine.ChartWalshPrice.SignedPivot5_392

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok58 :
    LocalDoubleCut.Six.test grid5.rotate 392 six58 ps58 entry58
      (pool.extend plan 58) guard 58 = true := by
  apply LocalDoubleCut.Six.test_of_sparse
  kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_392


namespace Levine.ChartWalshPrice.SignedPivot5_392

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem resolved58 : Star.Resolved 5 392 (pool.extend plan 58) guard 58 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six58 ps58
    entry58 (pool.extend plan 58) guard 58 ok58

end Levine.ChartWalshPrice.SignedPivot5_392


namespace Levine.ChartWalshPrice.SignedPivot5_392

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def six57 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨1, ![0, 0, 1, 0, 2, 4, 4, 0, 8, 0, 8, 16, 16, 16, 0], ![true, true, false, false, true, true, false, true, false, false, true, true, false, false, true], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]]⟩
def ps57 : List LocalDoubleCut.Six.Pivot := [(10, 14), (2, 4), (7, 8), (7, 12), (4, 7), (4, 12), (5, 10), (6, 14), (4, 14), (3, 10), (2, 5), (4, 8), (6, 7), (8, 14)]
def entry57 : Sparse.Entry 15 := ⟨scheme57, [2, 0, 8, 40, 9, 11, 41], addr57⟩

end Levine.ChartWalshPrice.SignedPivot5_392
