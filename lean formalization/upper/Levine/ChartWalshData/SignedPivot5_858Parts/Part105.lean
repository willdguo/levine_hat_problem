import Levine.ChartWalshData.SignedPivot5_858Parts.Part102

namespace Levine.ChartWalshPrice.SignedPivot5_858

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok55 :
    LocalDoubleCut.Six.test grid5.rotate 858 six55 ps55 entry55
      (pool.extend plan 55) guard 55 = true := by
  apply LocalDoubleCut.Six.test_of_sparse
  kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_858


namespace Levine.ChartWalshPrice.SignedPivot5_858

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem resolved55 : Star.Resolved 5 858 (pool.extend plan 55) guard 55 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six55 ps55
    entry55 (pool.extend plan 55) guard 55 ok55

end Levine.ChartWalshPrice.SignedPivot5_858


namespace Levine.ChartWalshPrice.SignedPivot5_858

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def six54 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨2, ![0, 0, 1, 0, 2, 0, 20, 0, 4, 8, 8, 8, 0, 16, 0], ![false, true, true, true, true, false, false, true, true, false, false, false, false, true, true], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [2], [0, 2], [2], [0, 2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2]]⟩
def ps54 : List LocalDoubleCut.Six.Pivot := [(2, 4), (7, 13), (3, 8), (4, 11), (2, 3), (1, 2), (3, 14), (2, 7), (3, 4), (4, 12), (2, 11), (7, 8), (1, 3), (3, 6)]
def entry54 : Sparse.Entry 15 := ⟨scheme54, [0, 20, 10], addr54⟩

end Levine.ChartWalshPrice.SignedPivot5_858
