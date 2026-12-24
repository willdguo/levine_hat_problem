import Levine.ChartWalshData.SignedPivot4_4732Parts.Part018

namespace Levine.ChartWalshPrice.SignedPivot4_4732

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def frames30 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![6, 12], ![[1], [0], [0, 1], [1], [], [0, 1], [0], [1], [], [0, 1], [0], [], [1], [0], [0, 1]], ⟨![0, 10, 15, 0, 1, 14, 0, 0, 2, 10, 6, 0, 0, 14, 2], ![⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![0, 1], ![[0], [1], [0, 1], [0], [], [0, 1], [1], [0], [], [0, 1], [1], [], [0], [1], [0, 1]], ⟨![0, 0, 5, 0, 1, 4, 10, 0, 2, 0, 12, 0, 0, 4, 8], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![2, 6], ![[0, 1], [1], [0], [0, 1], [], [0], [1], [0, 1], [], [0], [1], [], [0, 1], [1], [0]], ⟨![15, 10, 0, 15, 1, 1, 0, 15, 2, 5, 6, 0, 15, 14, 13], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![3, 10], ![[0], [1], [0, 1], [0], [], [0, 1], [1], [0], [], [0, 1], [1], [], [0], [1], [0, 1]], ⟨![0, 12, 9, 0, 1, 8, 6, 0, 2, 12, 0, 0, 0, 8, 4], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![0, 2], ![[0], [0, 1], [1], [0], [], [1], [0, 1], [0], [], [1], [0, 1], [], [0], [0, 1], [1]], ⟨![0, 5, 0, 0, 1, 1, 15, 0, 2, 5, 9, 0, 0, 1, 13], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![6, 9], ![[0, 1], [0], [1], [0, 1], [], [1], [0], [0, 1], [], [1], [0], [], [0, 1], [0], [1]], ⟨![10, 10, 5, 10, 1, 4, 0, 10, 2, 0, 6, 0, 10, 14, 8], ![⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![13, 14], ![[0, 1], [0], [1], [0, 1], [], [1], [0], [0, 1], [], [1], [0], [], [0, 1], [0], [1]], ⟨![12, 4, 13, 12, 1, 12, 14, 12, 2, 8, 8, 0, 12, 0, 0], ![⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩]⟩⟩]

def entry30 : Sparse.Entry 8 := ⟨scheme30, [0, 23], addr30⟩

end Levine.ChartWalshPrice.SignedPivot4_4732

namespace Levine.ChartWalshPrice.SignedPivot4_4732

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok30 :
    LocalDoubleCut.Contraction.test grid4.rotate 4732 frames30 entry30
      (pool.extend plan 30) guard 30 = true := by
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
theorem resolved30 : Star.Resolved 4 4732 (pool.extend plan 30) guard 30 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames30 entry30 (pool.extend plan 30) guard 30 ok30

end Levine.ChartWalshPrice.SignedPivot4_4732

namespace Levine.ChartWalshPrice.SignedPivot4_4732

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def frames29 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![6, 12], ![[1], [0, 1], [0], [], [1], [0, 1], [0], [], [1], [0, 1], [0], [], [1], [0, 1], [0]], ⟨![0, 10, 15, 0, 1, 14, 0, 0, 2, 10, 6, 0, 0, 14, 2], ![⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![8, 10], ![[0], [0, 1], [1], [], [0], [0, 1], [1], [], [0], [0, 1], [1], [], [0], [0, 1], [1]], ⟨![2, 14, 9, 0, 3, 10, 6, 0, 0, 14, 0, 0, 2, 10, 4], ![⟨[1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![6, 8], ![[1], [0, 1], [0], [], [1], [0, 1], [0], [], [1], [0, 1], [0], [], [1], [0, 1], [0]], ⟨![2, 8, 15, 0, 3, 12, 0, 0, 0, 8, 6, 0, 2, 12, 2], ![⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![1, 2], ![[0, 1], [0], [1], [], [0, 1], [0], [1], [], [0, 1], [0], [1], [], [0, 1], [0], [1]], ⟨![5, 0, 0, 0, 4, 4, 15, 0, 7, 0, 9, 0, 5, 4, 13], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

def entry29 : Sparse.Entry 8 := ⟨scheme29, [16, 2, 0, 20, 17, 21, 22], addr29⟩

end Levine.ChartWalshPrice.SignedPivot4_4732

namespace Levine.ChartWalshPrice.SignedPivot4_4732

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok29 :
    LocalDoubleCut.Contraction.test grid4.rotate 4732 frames29 entry29
      (pool.extend plan 29) guard 29 = true := by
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
theorem resolved29 : Star.Resolved 4 4732 (pool.extend plan 29) guard 29 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames29 entry29 (pool.extend plan 29) guard 29 ok29

end Levine.ChartWalshPrice.SignedPivot4_4732

namespace Levine.ChartWalshPrice.SignedPivot4_4732

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def frames28 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![3, 6], ![[], [0, 1], [0, 1], [0], [0], [1], [1], [0, 1], [0, 1], [], [], [1], [1], [0], [0]], ⟨![0, 10, 15, 0, 1, 14, 0, 10, 8, 0, 12, 10, 10, 4, 8], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![8, 12], ![[], [0], [0], [0, 1], [0, 1], [1], [1], [0], [0], [], [], [1], [1], [0, 1], [0, 1]], ⟨![0, 2, 7, 2, 3, 4, 10, 2, 0, 0, 12, 0, 0, 6, 10], ![⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![2, 3], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [0], [0], [], [], [0, 1], [0, 1], [1], [1]], ⟨![0, 5, 0, 0, 1, 1, 15, 5, 7, 0, 12, 5, 5, 4, 8], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![1, 4], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [0], [0], [], [], [0, 1], [0, 1], [1], [1]], ⟨![0, 0, 5, 1, 0, 5, 11, 0, 2, 0, 12, 1, 1, 5, 9], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩]

def entry28 : Sparse.Entry 8 := ⟨scheme28, [0, 4, 19], addr28⟩

end Levine.ChartWalshPrice.SignedPivot4_4732

namespace Levine.ChartWalshPrice.SignedPivot4_4732

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok28 :
    LocalDoubleCut.Contraction.test grid4.rotate 4732 frames28 entry28
      (pool.extend plan 28) guard 28 = true := by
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
theorem resolved28 : Star.Resolved 4 4732 (pool.extend plan 28) guard 28 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames28 entry28 (pool.extend plan 28) guard 28 ok28

end Levine.ChartWalshPrice.SignedPivot4_4732

namespace Levine.ChartWalshPrice.SignedPivot4_4732

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def frames27 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 14], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [0], [], [0], [], [0, 1], [1], [0, 1], [1]], ⟨![5, 0, 0, 8, 12, 12, 7, 5, 2, 5, 12, 13, 8, 9, 0], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![0, 4], ![[0], [], [0], [0, 1], [1], [0, 1], [1], [0], [], [0], [], [1], [0, 1], [1], [0, 1]], ⟨![0, 0, 5, 1, 0, 5, 11, 0, 2, 0, 12, 1, 1, 5, 9], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![6, 12], ![[0, 1], [], [0, 1], [1], [0], [1], [0], [0, 1], [], [0, 1], [], [0], [1], [0], [1]], ⟨![10, 0, 15, 0, 11, 4, 0, 10, 2, 10, 12, 10, 0, 14, 8], ![⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![3, 9], ![[1], [], [1], [0], [0, 1], [0], [0, 1], [1], [], [1], [], [0, 1], [0], [0, 1], [0]], ⟨![0, 0, 5, 0, 1, 4, 10, 0, 2, 0, 12, 0, 0, 4, 8], ![⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![0, 3], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [0], [], [0], [], [0, 1], [1], [0, 1], [1]], ⟨![0, 0, 5, 0, 1, 4, 10, 0, 2, 0, 12, 0, 0, 4, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

def entry27 : Sparse.Entry 8 := ⟨scheme27, [6, 2], addr27⟩

end Levine.ChartWalshPrice.SignedPivot4_4732
