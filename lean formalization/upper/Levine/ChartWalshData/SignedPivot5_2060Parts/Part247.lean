import Levine.ChartWalshData.SignedPivot5_2060Parts.Part244

namespace Levine.ChartWalshPrice.SignedPivot5_2060

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok62 :
    LocalDoubleCut.Six.test grid5.rotate 2060 six62 ps62 entry62
      (pool.extend plan 62) guard 62 = true := by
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
theorem resolved62 : Star.Resolved 5 2060 (pool.extend plan 62) guard 62 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six62 ps62
    entry62 (pool.extend plan 62) guard 62 ok62

end Levine.ChartWalshPrice.SignedPivot5_2060


namespace Levine.ChartWalshPrice.SignedPivot5_2060

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def six61 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨1, ![0, 0, 1, 0, 10, 20, 2, 0, 4, 8, 8, 0, 16, 0, 16], ![true, false, true, true, false, true, false, false, true, false, true, true, false, true, false], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]]⟩
def ps61 : List LocalDoubleCut.Six.Pivot := [(2, 7), (2, 6), (2, 4), (3, 13), (2, 5), (8, 10), (0, 3), (5, 8), (11, 12), (3, 8), (6, 13), (0, 5), (1, 11), (2, 11), (0, 2), (0, 12), (2, 13), (1, 2), (2, 8), (0, 6), (1, 8), (3, 4)]
def entry61 : Sparse.Entry 15 := ⟨scheme61, [0, 28, 3, 1, 59, 5, 91, 4, 8, 38, 62, 17, 39, 20, 57, 63, 64], addr61⟩

end Levine.ChartWalshPrice.SignedPivot5_2060
