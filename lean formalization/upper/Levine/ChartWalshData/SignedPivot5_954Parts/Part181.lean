import Levine.ChartWalshData.SignedPivot5_954Parts.Part178

namespace Levine.ChartWalshPrice.SignedPivot5_954

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok60 :
    LocalDoubleCut.Six.test grid5.rotate 954 six60 ps60 entry60
      (pool.extend plan 60) guard 60 = true := by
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
theorem resolved60 : Star.Resolved 5 954 (pool.extend plan 60) guard 60 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six60 ps60
    entry60 (pool.extend plan 60) guard 60 ok60

end Levine.ChartWalshPrice.SignedPivot5_954


namespace Levine.ChartWalshPrice.SignedPivot5_954

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def six59 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨1, ![0, 0, 1, 0, 2, 0, 12, 0, 4, 8, 0, 16, 16, 8, 16], ![true, true, false, true, false, false, true, true, false, false, true, false, true, true, false], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]]⟩
def ps59 : List LocalDoubleCut.Six.Pivot := [(4, 7), (0, 5), (6, 8), (0, 14), (2, 10), (7, 9), (0, 4), (5, 6), (6, 14), (0, 7), (2, 13), (7, 11), (9, 10), (0, 8), (0, 2), (1, 11), (8, 10)]
def entry59 : Sparse.Entry 15 := ⟨scheme59, [0, 22, 9, 60, 2, 1, 24, 7, 23, 50, 5, 20, 15, 13, 17, 58, 57, 30, 31, 61], addr59⟩

end Levine.ChartWalshPrice.SignedPivot5_954
