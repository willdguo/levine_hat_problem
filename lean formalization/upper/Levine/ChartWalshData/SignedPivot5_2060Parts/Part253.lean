import Levine.ChartWalshData.SignedPivot5_2060Parts.Part250

namespace Levine.ChartWalshPrice.SignedPivot5_2060

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok60 :
    LocalDoubleCut.Six.test grid5.rotate 2060 six60 ps60 entry60
      (pool.extend plan 60) guard 60 = true := by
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
theorem resolved60 : Star.Resolved 5 2060 (pool.extend plan 60) guard 60 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six60 ps60
    entry60 (pool.extend plan 60) guard 60 ok60

end Levine.ChartWalshPrice.SignedPivot5_2060


namespace Levine.ChartWalshPrice.SignedPivot5_2060

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def six59 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨1, ![0, 0, 1, 0, 10, 20, 2, 0, 4, 8, 8, 0, 16, 0, 16], ![true, true, false, true, false, false, true, true, false, false, true, false, true, true, false], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]]⟩
def ps59 : List LocalDoubleCut.Six.Pivot := [(2, 6), (0, 6), (6, 10), (12, 13), (2, 7), (9, 13), (3, 5), (4, 12), (1, 6), (7, 12), (0, 8), (4, 7), (0, 11), (3, 14), (0, 12), (1, 2), (0, 13), (1, 4), (4, 6), (0, 1), (6, 9), (8, 10), (10, 11), (0, 2), (3, 12), (5, 12), (6, 7), (6, 11)]
def entry59 : Sparse.Entry 15 := ⟨scheme59, [0, 8, 59, 2, 25, 17, 7, 29, 102, 4, 37, 92, 3, 10, 30, 81, 60], addr59⟩

end Levine.ChartWalshPrice.SignedPivot5_2060
