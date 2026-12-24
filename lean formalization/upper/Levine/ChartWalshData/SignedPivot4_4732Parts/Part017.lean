import Levine.ChartWalshData.SignedPivot4_4732Parts.Part016

namespace Levine.ChartWalshPrice.SignedPivot4_4732

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok37 :
    LocalDoubleCut.Contraction.test grid4.rotate 4732 frames37 entry37
      (pool.extend plan 37) guard 37 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_4732

namespace Levine.ChartWalshPrice.SignedPivot4_4732

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem resolved37 : Star.Resolved 4 4732 (pool.extend plan 37) guard 37 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames37 entry37 (pool.extend plan 37) guard 37 ok37

end Levine.ChartWalshPrice.SignedPivot4_4732

namespace Levine.ChartWalshPrice.SignedPivot4_4732

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def frames36 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 14], ![[0, 1], [1], [0], [1], [0], [], [0, 1], [0], [1], [0, 1], [], [0, 1], [], [0], [1]], ⟨![13, 8, 0, 8, 4, 4, 7, 5, 10, 13, 12, 13, 0, 1, 0], ![⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![3, 6], ![[1], [0], [0, 1], [0], [0, 1], [], [1], [0, 1], [0], [1], [], [1], [], [0, 1], [0]], ⟨![10, 0, 15, 0, 11, 4, 0, 10, 2, 10, 12, 10, 0, 14, 8], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![1, 13], ![[0, 1], [0], [1], [0], [1], [], [0, 1], [1], [0], [0, 1], [], [0, 1], [], [1], [0]], ⟨![4, 0, 1, 0, 5, 4, 14, 4, 2, 4, 12, 4, 0, 0, 8], ![⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![4, 8], ![[0, 1], [1], [0], [1], [0], [], [0, 1], [0], [1], [0, 1], [], [0, 1], [], [0], [1]], ⟨![3, 2, 4, 2, 0, 4, 9, 1, 0, 3, 12, 3, 0, 5, 10], ![⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![0, 1], ![[0], [1], [0, 1], [1], [0, 1], [], [0], [0, 1], [1], [0], [], [0], [], [0, 1], [1]], ⟨![0, 0, 5, 0, 1, 4, 10, 0, 2, 0, 12, 0, 0, 4, 8], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

def entry36 : Sparse.Entry 8 := ⟨scheme36, [19, 28, 29], addr36⟩

end Levine.ChartWalshPrice.SignedPivot4_4732

namespace Levine.ChartWalshPrice.SignedPivot4_4732

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok36 :
    LocalDoubleCut.Contraction.test grid4.rotate 4732 frames36 entry36
      (pool.extend plan 36) guard 36 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_4732

namespace Levine.ChartWalshPrice.SignedPivot4_4732

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem resolved36 : Star.Resolved 4 4732 (pool.extend plan 36) guard 36 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames36 entry36 (pool.extend plan 36) guard 36 ok36

end Levine.ChartWalshPrice.SignedPivot4_4732

namespace Levine.ChartWalshPrice.SignedPivot4_4732

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def frames35 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![8, 10], ![[1], [0, 1], [0], [0], [0, 1], [1], [], [0, 1], [0], [], [1], [1], [], [0], [0, 1]], ⟨![12, 14, 7, 2, 15, 8, 10, 14, 0, 0, 0, 12, 0, 6, 6], ![⟨[1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![0, 13], ![[0], [0, 1], [1], [1], [0, 1], [0], [], [0, 1], [1], [], [0], [0], [], [1], [0, 1]], ⟨![0, 4, 1, 4, 5, 4, 10, 4, 6, 0, 12, 0, 0, 0, 12], ![⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![11, 14], ![[0], [1], [0, 1], [0, 1], [1], [0], [], [1], [0, 1], [], [0], [0], [], [0, 1], [1]], ⟨![0, 8, 13, 8, 9, 4, 10, 8, 10, 0, 12, 0, 0, 12, 0], ![⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![0, 2], ![[0], [0, 1], [1], [1], [0, 1], [0], [], [0, 1], [1], [], [0], [0], [], [1], [0, 1]], ⟨![0, 5, 0, 5, 4, 4, 10, 5, 7, 0, 12, 0, 0, 1, 13], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

def entry35 : Sparse.Entry 8 := ⟨scheme35, [19, 4, 15], addr35⟩

end Levine.ChartWalshPrice.SignedPivot4_4732

namespace Levine.ChartWalshPrice.SignedPivot4_4732

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok35 :
    LocalDoubleCut.Contraction.test grid4.rotate 4732 frames35 entry35
      (pool.extend plan 35) guard 35 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_4732

namespace Levine.ChartWalshPrice.SignedPivot4_4732

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem resolved35 : Star.Resolved 4 4732 (pool.extend plan 35) guard 35 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames35 entry35 (pool.extend plan 35) guard 35 ok35

end Levine.ChartWalshPrice.SignedPivot4_4732

namespace Levine.ChartWalshPrice.SignedPivot4_4732

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def frames34 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![6, 10], ![[0, 1], [1], [0], [], [0, 1], [1], [0], [0, 1], [], [0], [1], [0, 1], [], [0], [1]], ⟨![6, 12, 15, 0, 7, 8, 0, 6, 2, 10, 0, 6, 0, 14, 4], ![⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![2, 14], ![[0, 1], [1], [0], [], [0, 1], [1], [0], [0, 1], [], [0], [1], [0, 1], [], [0], [1]], ⟨![13, 8, 0, 0, 12, 12, 15, 13, 2, 5, 4, 13, 0, 1, 0], ![⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![2, 10], ![[0, 1], [1], [0], [], [0, 1], [1], [0], [0, 1], [], [0], [1], [0, 1], [], [0], [1]], ⟨![9, 12, 0, 0, 8, 8, 15, 9, 2, 5, 0, 9, 0, 1, 4], ![⟨[1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![0, 9], ![[0], [0, 1], [1], [], [0], [0, 1], [1], [0], [], [1], [0, 1], [0], [], [1], [0, 1]], ⟨![0, 0, 5, 0, 1, 4, 10, 0, 2, 0, 12, 0, 0, 4, 8], ![⟨[], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

def entry34 : Sparse.Entry 8 := ⟨scheme34, [6, 27], addr34⟩

end Levine.ChartWalshPrice.SignedPivot4_4732

namespace Levine.ChartWalshPrice.SignedPivot4_4732

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok34 :
    LocalDoubleCut.Contraction.test grid4.rotate 4732 frames34 entry34
      (pool.extend plan 34) guard 34 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_4732
