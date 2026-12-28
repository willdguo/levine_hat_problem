import Levine.ChartWalshData.SignedPivot5_954Parts.Part172

namespace Levine.ChartWalshPrice.SignedPivot5_954

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok62 :
    LocalDoubleCut.Six.test grid5.rotate 954 six62 ps62 entry62
      (pool.extend plan 62) guard 62 = true := by
  apply LocalDoubleCut.Six.test_of_sparse
  kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_954


namespace Levine.ChartWalshPrice.SignedPivot5_954

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem resolved62 : Star.Resolved 5 954 (pool.extend plan 62) guard 62 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six62 ps62
    entry62 (pool.extend plan 62) guard 62 ok62

end Levine.ChartWalshPrice.SignedPivot5_954


namespace Levine.ChartWalshPrice.SignedPivot5_954

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def six61 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨1, ![0, 0, 1, 0, 2, 0, 12, 0, 4, 8, 0, 16, 16, 8, 16], ![true, false, true, true, false, true, false, false, true, false, true, true, false, true, false], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]]⟩
def ps61 : List LocalDoubleCut.Six.Pivot := [(5, 9), (4, 10), (2, 7), (8, 11), (0, 6), (5, 10), (5, 11), (3, 10), (2, 4), (5, 8), (10, 12), (0, 14), (9, 11), (11, 13), (2, 5), (3, 8), (5, 6)]
def entry61 : Sparse.Entry 15 := ⟨scheme61, [0, 1, 18, 6, 3, 16, 52, 22, 32, 15, 30, 24, 53, 33, 34, 62], addr61⟩

end Levine.ChartWalshPrice.SignedPivot5_954
