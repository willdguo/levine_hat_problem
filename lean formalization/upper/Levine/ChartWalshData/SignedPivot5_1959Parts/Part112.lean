import Levine.ChartWalshData.SignedPivot5_1959Parts.Part109

namespace Levine.ChartWalshPrice.SignedPivot5_1959

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok56 :
    LocalDoubleCut.Six.test grid5.rotate 1959 six56 ps56 entry56
      (pool.extend plan 56) guard 56 = true := by
  apply LocalDoubleCut.Six.test_of_sparse
  kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1959


namespace Levine.ChartWalshPrice.SignedPivot5_1959

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem resolved56 : Star.Resolved 5 1959 (pool.extend plan 56) guard 56 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six56 ps56
    entry56 (pool.extend plan 56) guard 56 ok56

end Levine.ChartWalshPrice.SignedPivot5_1959


namespace Levine.ChartWalshPrice.SignedPivot5_1959

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def six55 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨1, ![0, 0, 1, 0, 30, 16, 2, 0, 4, 0, 24, 0, 8, 16, 16], ![true, false, true, false, true, false, true, false, true, false, true, false, true, false, true], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]]⟩
def ps55 : List LocalDoubleCut.Six.Pivot := [(4, 12), (0, 8), (2, 6), (0, 4), (2, 14), (11, 12), (3, 12), (1, 2), (6, 8), (2, 12), (0, 6), (5, 10), (2, 10), (2, 9), (2, 11)]
def entry55 : Sparse.Entry 15 := ⟨scheme55, [0, 10, 6, 11, 12], addr55⟩

end Levine.ChartWalshPrice.SignedPivot5_1959
