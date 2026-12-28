import Levine.ChartWalshData.SignedPivot5_422Parts.Part158

namespace Levine.ChartWalshPrice.SignedPivot5_422

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok56 :
    LocalDoubleCut.Six.test grid5.rotate 422 six56 ps56 entry56
      (pool.extend plan 56) guard 56 = true := by
  apply LocalDoubleCut.Six.test_of_sparse
  kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_422


namespace Levine.ChartWalshPrice.SignedPivot5_422

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem resolved56 : Star.Resolved 5 422 (pool.extend plan 56) guard 56 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six56 ps56
    entry56 (pool.extend plan 56) guard 56 ok56

end Levine.ChartWalshPrice.SignedPivot5_422


namespace Levine.ChartWalshPrice.SignedPivot5_422

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def six55 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨1, ![0, 0, 1, 0, 2, 12, 4, 0, 8, 16, 8, 0, 0, 16, 16], ![true, false, true, false, true, false, true, false, true, false, true, false, true, false, true], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]]⟩
def ps55 : List LocalDoubleCut.Six.Pivot := [(5, 6), (8, 14), (2, 6), (2, 8), (2, 10), (2, 4), (0, 11), (0, 13), (4, 8), (1, 8), (1, 6), (4, 7), (2, 3)]
def entry55 : Sparse.Entry 15 := ⟨scheme55, [0, 2, 12, 4, 8, 25, 26, 27, 28, 23, 13, 17, 29, 7, 18, 30, 31], addr55⟩

end Levine.ChartWalshPrice.SignedPivot5_422
