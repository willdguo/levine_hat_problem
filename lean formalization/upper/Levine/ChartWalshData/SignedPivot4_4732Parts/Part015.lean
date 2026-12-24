import Levine.ChartWalshData.SignedPivot4_4732Parts.Part014

namespace Levine.ChartWalshPrice.SignedPivot4_4732

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem resolved44 : Star.Resolved 4 4732 (pool.extend plan 44) guard 44 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames44 entry44 (pool.extend plan 44) guard 44 ok44

end Levine.ChartWalshPrice.SignedPivot4_4732

namespace Levine.ChartWalshPrice.SignedPivot4_4732

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def frames43 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![6, 10], ![[0, 1], [0, 1], [], [0], [1], [1], [0], [1], [0], [0], [1], [0, 1], [], [], [0, 1]], ⟨![6, 6, 5, 10, 13, 8, 0, 12, 8, 10, 0, 6, 0, 4, 14], ![⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![0, 9], ![[0], [0], [], [1], [0, 1], [0, 1], [1], [0, 1], [1], [1], [0, 1], [0], [], [], [0]], ⟨![0, 0, 5, 0, 1, 4, 10, 0, 2, 0, 12, 0, 0, 4, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![1, 8], ![[0], [0], [], [1], [0, 1], [0, 1], [1], [0, 1], [1], [1], [0, 1], [0], [], [], [0]], ⟨![0, 0, 5, 2, 3, 6, 8, 2, 0, 2, 14, 0, 0, 4, 8], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![1, 6], ![[0], [0], [], [1], [0, 1], [0, 1], [1], [0, 1], [1], [1], [0, 1], [0], [], [], [0]], ⟨![0, 0, 5, 10, 11, 14, 0, 10, 8, 10, 6, 0, 0, 4, 8], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![6, 11], ![[1], [1], [], [0], [0, 1], [0, 1], [0], [0, 1], [0], [0], [0, 1], [1], [], [], [1]], ⟨![0, 0, 5, 10, 11, 14, 0, 10, 8, 10, 6, 0, 0, 4, 8], ![⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩]⟩⟩]

def entry43 : Sparse.Entry 8 := ⟨scheme43, [0, 6, 2, 40], addr43⟩

end Levine.ChartWalshPrice.SignedPivot4_4732

namespace Levine.ChartWalshPrice.SignedPivot4_4732

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok43 :
    LocalDoubleCut.Contraction.test grid4.rotate 4732 frames43 entry43
      (pool.extend plan 43) guard 43 = true := by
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
theorem resolved43 : Star.Resolved 4 4732 (pool.extend plan 43) guard 43 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames43 entry43 (pool.extend plan 43) guard 43 ok43

end Levine.ChartWalshPrice.SignedPivot4_4732

namespace Levine.ChartWalshPrice.SignedPivot4_4732

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def frames42 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![10, 12], ![[1], [], [1], [0, 1], [0], [0, 1], [0], [0, 1], [0], [0, 1], [0], [], [1], [], [1]], ⟨![0, 0, 5, 12, 13, 8, 6, 12, 14, 12, 0, 0, 0, 4, 8], ![⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![3, 4], ![[0, 1], [], [0, 1], [0], [1], [0], [1], [0], [1], [0], [1], [], [0, 1], [], [0, 1]], ⟨![1, 0, 4, 0, 0, 4, 11, 0, 3, 0, 13, 0, 1, 4, 9], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![2, 8], ![[0], [], [0], [0, 1], [1], [0, 1], [1], [0, 1], [1], [0, 1], [1], [], [0], [], [0]], ⟨![5, 0, 0, 7, 3, 3, 8, 7, 0, 7, 14, 0, 5, 4, 13], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![4, 14], ![[1], [], [1], [0, 1], [0], [0, 1], [0], [0, 1], [0], [0, 1], [0], [], [1], [], [1]], ⟨![8, 0, 13, 9, 0, 13, 11, 9, 3, 9, 13, 0, 8, 4, 0], ![⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![0, 3], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [1], [0, 1], [1], [0, 1], [], [0], [], [0]], ⟨![0, 0, 5, 0, 1, 4, 10, 0, 2, 0, 12, 0, 0, 4, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

def entry42 : Sparse.Entry 8 := ⟨scheme42, [0, 38, 39], addr42⟩

end Levine.ChartWalshPrice.SignedPivot4_4732

namespace Levine.ChartWalshPrice.SignedPivot4_4732

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok42 :
    LocalDoubleCut.Contraction.test grid4.rotate 4732 frames42 entry42
      (pool.extend plan 42) guard 42 = true := by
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
theorem resolved42 : Star.Resolved 4 4732 (pool.extend plan 42) guard 42 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames42 entry42 (pool.extend plan 42) guard 42 ok42

end Levine.ChartWalshPrice.SignedPivot4_4732

namespace Levine.ChartWalshPrice.SignedPivot4_4732

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def frames41 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![6, 12], ![[0, 1], [0], [1], [0, 1], [], [1], [0], [1], [0], [0, 1], [], [0], [1], [], [0, 1]], ⟨![10, 10, 5, 10, 1, 4, 0, 0, 8, 10, 12, 10, 0, 4, 2], ![⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![2, 14], ![[1], [0, 1], [0], [1], [], [0], [0, 1], [0], [0, 1], [1], [], [0, 1], [0], [], [1]], ⟨![8, 13, 0, 8, 1, 1, 7, 5, 15, 8, 12, 13, 5, 4, 0], ![⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![0, 6], ![[0], [1], [0, 1], [0], [], [0, 1], [1], [0, 1], [1], [0], [], [1], [0, 1], [], [0]], ⟨![0, 10, 15, 0, 1, 14, 0, 10, 8, 0, 12, 10, 10, 4, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![8, 9], ![[1], [0], [0, 1], [1], [], [0, 1], [0], [0, 1], [0], [1], [], [0], [0, 1], [], [1]], ⟨![0, 2, 7, 0, 1, 6, 8, 2, 0, 0, 12, 2, 2, 4, 8], ![⟨[1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![0, 1], ![[0], [1], [0, 1], [0], [], [0, 1], [1], [0, 1], [1], [0], [], [1], [0, 1], [], [0]], ⟨![0, 0, 5, 0, 1, 4, 10, 0, 2, 0, 12, 0, 0, 4, 8], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

def entry41 : Sparse.Entry 8 := ⟨scheme41, [0, 37], addr41⟩

end Levine.ChartWalshPrice.SignedPivot4_4732

namespace Levine.ChartWalshPrice.SignedPivot4_4732

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok41 :
    LocalDoubleCut.Contraction.test grid4.rotate 4732 frames41 entry41
      (pool.extend plan 41) guard 41 = true := by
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
theorem resolved41 : Star.Resolved 4 4732 (pool.extend plan 41) guard 41 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames41 entry41 (pool.extend plan 41) guard 41 ok41

end Levine.ChartWalshPrice.SignedPivot4_4732
