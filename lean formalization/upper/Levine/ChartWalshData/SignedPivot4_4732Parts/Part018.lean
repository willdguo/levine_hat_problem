import Levine.ChartWalshData.SignedPivot4_4732Parts.Part017

namespace Levine.ChartWalshPrice.SignedPivot4_4732

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem resolved34 : Star.Resolved 4 4732 (pool.extend plan 34) guard 34 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames34 entry34 (pool.extend plan 34) guard 34 ok34

end Levine.ChartWalshPrice.SignedPivot4_4732

namespace Levine.ChartWalshPrice.SignedPivot4_4732

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def frames33 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![6, 10], ![[0, 1], [0], [1], [0, 1], [], [1], [0], [], [0, 1], [0], [1], [0, 1], [], [1], [0]], ⟨![6, 10, 9, 6, 1, 8, 0, 0, 4, 10, 0, 6, 0, 8, 2], ![⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![0, 13], ![[0], [0, 1], [1], [0], [], [1], [0, 1], [], [0], [0, 1], [1], [0], [], [1], [0, 1]], ⟨![0, 4, 1, 0, 1, 0, 14, 0, 2, 4, 8, 0, 0, 0, 12], ![⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![1, 3], ![[1], [0], [0, 1], [1], [], [0, 1], [0], [], [1], [0], [0, 1], [1], [], [0, 1], [0]], ⟨![0, 0, 5, 0, 1, 4, 10, 0, 2, 0, 12, 0, 0, 4, 8], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

def entry33 : Sparse.Entry 8 := ⟨scheme33, [6, 26, 13], addr33⟩

end Levine.ChartWalshPrice.SignedPivot4_4732

namespace Levine.ChartWalshPrice.SignedPivot4_4732

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok33 :
    LocalDoubleCut.Contraction.test grid4.rotate 4732 frames33 entry33
      (pool.extend plan 33) guard 33 = true := by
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
theorem resolved33 : Star.Resolved 4 4732 (pool.extend plan 33) guard 33 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames33 entry33 (pool.extend plan 33) guard 33 ok33

end Levine.ChartWalshPrice.SignedPivot4_4732

namespace Levine.ChartWalshPrice.SignedPivot4_4732

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def frames32 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![0, 13], ![[0], [1], [0, 1], [0, 1], [1], [0], [], [0, 1], [1], [0], [], [], [0], [1], [0, 1]], ⟨![0, 4, 1, 4, 5, 4, 10, 4, 6, 0, 12, 0, 0, 0, 12], ![⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![8, 12], ![[1], [0], [0, 1], [0, 1], [0], [1], [], [0, 1], [0], [1], [], [], [1], [0], [0, 1]], ⟨![0, 2, 7, 2, 3, 4, 10, 2, 0, 0, 12, 0, 0, 6, 10], ![⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![1, 2], ![[0, 1], [0], [1], [1], [0], [0, 1], [], [1], [0], [0, 1], [], [], [0, 1], [0], [1]], ⟨![5, 0, 0, 5, 1, 1, 10, 5, 2, 5, 12, 0, 5, 4, 13], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![2, 12], ![[1], [0, 1], [0], [0], [0, 1], [1], [], [0], [0, 1], [1], [], [], [1], [0, 1], [0]], ⟨![0, 5, 0, 5, 4, 4, 10, 5, 7, 0, 12, 0, 0, 1, 13], ![⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![2, 13], ![[0, 1], [1], [0], [0], [1], [0, 1], [], [0], [1], [0, 1], [], [], [0, 1], [1], [0]], ⟨![1, 4, 0, 5, 5, 5, 10, 5, 6, 1, 12, 0, 1, 0, 13], ![⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩]⟩⟩]

def entry32 : Sparse.Entry 8 := ⟨scheme32, [12, 2, 25], addr32⟩

end Levine.ChartWalshPrice.SignedPivot4_4732

namespace Levine.ChartWalshPrice.SignedPivot4_4732

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok32 :
    LocalDoubleCut.Contraction.test grid4.rotate 4732 frames32 entry32
      (pool.extend plan 32) guard 32 = true := by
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
theorem resolved32 : Star.Resolved 4 4732 (pool.extend plan 32) guard 32 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames32 entry32 (pool.extend plan 32) guard 32 ok32

end Levine.ChartWalshPrice.SignedPivot4_4732

namespace Levine.ChartWalshPrice.SignedPivot4_4732

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def frames31 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![8, 10], ![[1], [0, 1], [0], [0, 1], [0], [], [1], [0, 1], [0], [], [1], [], [1], [0, 1], [0]], ⟨![12, 14, 7, 14, 3, 4, 6, 14, 0, 0, 0, 0, 12, 10, 10], ![⟨[1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![6, 14], ![[0], [0, 1], [1], [0, 1], [1], [], [0], [0, 1], [1], [], [0], [], [0], [0, 1], [1]], ⟨![10, 2, 13, 2, 9, 4, 0, 2, 10, 0, 6, 0, 10, 6, 0], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![0, 3], ![[0], [1], [0, 1], [1], [0, 1], [], [0], [1], [0, 1], [], [0], [], [0], [1], [0, 1]], ⟨![0, 0, 5, 0, 1, 4, 10, 0, 2, 0, 12, 0, 0, 4, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![3, 4], ![[0, 1], [0], [1], [0], [1], [], [0, 1], [0], [1], [], [0, 1], [], [0, 1], [0], [1]], ⟨![1, 0, 4, 0, 0, 4, 11, 0, 3, 0, 13, 0, 1, 4, 9], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![1, 8], ![[0, 1], [0], [1], [0], [1], [], [0, 1], [0], [1], [], [0, 1], [], [0, 1], [0], [1]], ⟨![2, 0, 7, 0, 3, 4, 8, 0, 0, 0, 14, 0, 2, 4, 10], ![⟨[1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩]⟩⟩]

def entry31 : Sparse.Entry 8 := ⟨scheme31, [0, 24], addr31⟩

end Levine.ChartWalshPrice.SignedPivot4_4732

namespace Levine.ChartWalshPrice.SignedPivot4_4732

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok31 :
    LocalDoubleCut.Contraction.test grid4.rotate 4732 frames31 entry31
      (pool.extend plan 31) guard 31 = true := by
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
theorem resolved31 : Star.Resolved 4 4732 (pool.extend plan 31) guard 31 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames31 entry31 (pool.extend plan 31) guard 31 ok31

end Levine.ChartWalshPrice.SignedPivot4_4732
