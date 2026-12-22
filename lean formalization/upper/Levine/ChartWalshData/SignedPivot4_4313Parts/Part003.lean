import Levine.ChartWalshData.SignedPivot4_4313Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_4313

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def frames40 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 10], ![[1], [0, 1], [0], [], [1], [0, 1], [0], [0, 1], [0], [], [1], [0, 1], [0], [], [1]], ⟨![4, 9, 0, 0, 5, 1, 3, 9, 15, 8, 0, 9, 13, 8, 4], ![⟨[1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![0, 1], ![[0], [1], [0, 1], [], [0], [1], [0, 1], [1], [0, 1], [], [0], [1], [0, 1], [], [0]], ⟨![0, 0, 13, 0, 1, 8, 14, 0, 2, 8, 4, 0, 0, 8, 0], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![0, 6], ![[0], [0, 1], [1], [], [0], [0, 1], [1], [0, 1], [1], [], [0], [0, 1], [1], [], [0]], ⟨![0, 14, 3, 0, 1, 6, 0, 14, 12, 8, 4, 14, 14, 8, 0], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

def entry40 : Sparse.Entry 8 := ⟨scheme40, [0], addr40⟩

theorem ok40 :
    LocalDoubleCut.Contraction.test grid4.rotate 4313 frames40 entry40
      (pool.extend plan 40) guard 40 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved40 : Star.Resolved 4 4313 (pool.extend plan 40) guard 40 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames40 entry40 (pool.extend plan 40) guard 40 ok40

def frames39 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 10], ![[0, 1], [1], [0], [0], [1], [0, 1], [], [0, 1], [], [0], [1], [1], [0], [], [0, 1]], ⟨![9, 4, 0, 13, 5, 1, 14, 9, 2, 5, 0, 4, 13, 8, 9], ![⟨[1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![0, 1], ![[0], [1], [0, 1], [0, 1], [1], [0], [], [0], [], [0, 1], [1], [1], [0, 1], [], [0]], ⟨![0, 0, 13, 0, 1, 8, 14, 0, 2, 8, 4, 0, 0, 8, 0], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

def entry39 : Sparse.Entry 8 := ⟨scheme39, [0, 3], addr39⟩

theorem ok39 :
    LocalDoubleCut.Contraction.test grid4.rotate 4313 frames39 entry39
      (pool.extend plan 39) guard 39 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved39 : Star.Resolved 4 4313 (pool.extend plan 39) guard 39 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames39 entry39 (pool.extend plan 39) guard 39 ok39

def frames38 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![4, 14], ![[1], [0, 1], [0], [0, 1], [0], [], [1], [], [1], [0, 1], [0], [0, 1], [0], [], [1]], ⟨![0, 1, 12, 1, 0, 8, 14, 0, 2, 9, 5, 1, 1, 8, 0], ![⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![8, 10], ![[0], [0, 1], [1], [0, 1], [1], [], [0], [], [0], [0, 1], [1], [0, 1], [1], [], [0]], ⟨![2, 6, 9, 6, 5, 8, 12, 0, 0, 14, 0, 6, 4, 8, 2], ![⟨[1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![0, 2], ![[0], [0, 1], [1], [0, 1], [1], [], [0], [], [0], [0, 1], [1], [0, 1], [1], [], [0]], ⟨![0, 13, 0, 13, 12, 8, 14, 0, 2, 5, 9, 13, 13, 8, 0], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

def entry38 : Sparse.Entry 8 := ⟨scheme38, [0], addr38⟩

theorem ok38 :
    LocalDoubleCut.Contraction.test grid4.rotate 4313 frames38 entry38
      (pool.extend plan 38) guard 38 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved38 : Star.Resolved 4 4313 (pool.extend plan 38) guard 38 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames38 entry38 (pool.extend plan 38) guard 38 ok38

def frames37 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 10], ![[], [0], [0], [0, 1], [0, 1], [1], [1], [0, 1], [0, 1], [1], [1], [], [], [0], [0]], ⟨![0, 13, 0, 9, 8, 12, 10, 9, 11, 12, 0, 0, 0, 5, 13], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![4, 10], ![[], [0, 1], [0, 1], [0], [0], [1], [1], [0], [0], [1], [1], [], [], [0, 1], [0, 1]], ⟨![0, 5, 8, 1, 0, 12, 10, 1, 3, 12, 0, 0, 0, 13, 5], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

def entry37 : Sparse.Entry 8 := ⟨scheme37, [0], addr37⟩

theorem ok37 :
    LocalDoubleCut.Contraction.test grid4.rotate 4313 frames37 entry37
      (pool.extend plan 37) guard 37 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved37 : Star.Resolved 4 4313 (pool.extend plan 37) guard 37 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames37 entry37 (pool.extend plan 37) guard 37 ok37

def frames36 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![4, 14], ![[0, 1], [1], [0], [1], [0], [], [0, 1], [0], [1], [0, 1], [], [0, 1], [], [0], [1]], ⟨![1, 0, 12, 0, 0, 8, 15, 1, 2, 9, 4, 1, 0, 9, 0], ![⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![1, 2], ![[0, 1], [0], [1], [0], [1], [], [0, 1], [1], [0], [0, 1], [], [0, 1], [], [1], [0]], ⟨![13, 0, 0, 0, 12, 8, 3, 13, 2, 5, 4, 13, 0, 5, 0], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

def entry36 : Sparse.Entry 8 := ⟨scheme36, [3, 2], addr36⟩

theorem ok36 :
    LocalDoubleCut.Contraction.test grid4.rotate 4313 frames36 entry36
      (pool.extend plan 36) guard 36 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved36 : Star.Resolved 4 4313 (pool.extend plan 36) guard 36 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames36 entry36 (pool.extend plan 36) guard 36 ok36

def frames35 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 10], ![[1], [0, 1], [0], [0], [0, 1], [1], [], [0, 1], [0], [], [1], [1], [], [0], [0, 1]], ⟨![4, 9, 0, 13, 8, 12, 14, 9, 15, 8, 0, 4, 0, 5, 9], ![⟨[1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![0, 4], ![[0], [1], [0, 1], [0, 1], [1], [0], [], [1], [0, 1], [], [0], [0], [], [0, 1], [1]], ⟨![0, 1, 12, 1, 0, 8, 14, 1, 3, 8, 4, 0, 0, 9, 1], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩]⟩⟩]

def entry35 : Sparse.Entry 8 := ⟨scheme35, [0], addr35⟩

theorem ok35 :
    LocalDoubleCut.Contraction.test grid4.rotate 4313 frames35 entry35
      (pool.extend plan 35) guard 35 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved35 : Star.Resolved 4 4313 (pool.extend plan 35) guard 35 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames35 entry35 (pool.extend plan 35) guard 35 ok35

def frames34 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 10], ![[0, 1], [1], [0], [], [0, 1], [1], [0], [0, 1], [], [0], [1], [0, 1], [], [0], [1]], ⟨![9, 4, 0, 0, 8, 12, 3, 9, 2, 5, 0, 9, 0, 5, 4], ![⟨[1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![7, 10], ![[0], [1], [0, 1], [], [0], [1], [0, 1], [0], [], [0, 1], [1], [0], [], [0, 1], [1]], ⟨![0, 4, 9, 0, 1, 12, 10, 0, 2, 12, 0, 0, 0, 12, 4], ![⟨[1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩]⟩⟩]

def entry34 : Sparse.Entry 8 := ⟨scheme34, [0], addr34⟩

theorem ok34 :
    LocalDoubleCut.Contraction.test grid4.rotate 4313 frames34 entry34
      (pool.extend plan 34) guard 34 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved34 : Star.Resolved 4 4313 (pool.extend plan 34) guard 34 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames34 entry34 (pool.extend plan 34) guard 34 ok34

def frames33 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![10, 14], ![[0, 1], [1], [0], [0, 1], [], [0], [1], [], [0, 1], [1], [0], [0, 1], [], [0], [1]], ⟨![4, 0, 9, 4, 1, 12, 14, 0, 6, 8, 0, 4, 0, 12, 0], ![⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![3, 14], ![[0], [1], [0, 1], [0], [], [0, 1], [1], [], [0], [1], [0, 1], [0], [], [0, 1], [1]], ⟨![0, 0, 13, 0, 1, 8, 14, 0, 2, 8, 4, 0, 0, 8, 0], ![⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![0, 5], ![[0], [0, 1], [1], [0], [], [1], [0, 1], [], [0], [0, 1], [1], [0], [], [1], [0, 1]], ⟨![0, 8, 5, 0, 1, 0, 6, 0, 2, 0, 12, 0, 0, 0, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩]⟩⟩]

def entry33 : Sparse.Entry 8 := ⟨scheme33, [3, 1], addr33⟩

theorem ok33 :
    LocalDoubleCut.Contraction.test grid4.rotate 4313 frames33 entry33
      (pool.extend plan 33) guard 33 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved33 : Star.Resolved 4 4313 (pool.extend plan 33) guard 33 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames33 entry33 (pool.extend plan 33) guard 33 ok33

def frames32 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 4], ![[0, 1], [1], [0], [0], [1], [0, 1], [], [0], [1], [0, 1], [], [], [0, 1], [1], [0]], ⟨![12, 1, 0, 13, 0, 4, 14, 13, 3, 4, 4, 0, 12, 9, 13], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![0, 8], ![[0], [1], [0, 1], [0, 1], [1], [0], [], [0, 1], [1], [0], [], [], [0], [1], [0, 1]], ⟨![0, 2, 15, 2, 3, 8, 14, 2, 0, 8, 4, 0, 0, 10, 2], ![⟨[], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![1, 2], ![[0, 1], [0], [1], [1], [0], [0, 1], [], [1], [0], [0, 1], [], [], [0, 1], [0], [1]], ⟨![13, 0, 0, 13, 1, 5, 14, 13, 2, 5, 4, 0, 13, 8, 13], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![3, 8], ![[0, 1], [1], [0], [0], [1], [0, 1], [], [0], [1], [0, 1], [], [], [0, 1], [1], [0]], ⟨![2, 2, 13, 0, 3, 10, 14, 0, 0, 10, 4, 0, 2, 10, 0], ![⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩]⟩⟩]

def entry32 : Sparse.Entry 8 := ⟨scheme32, [0], addr32⟩

theorem ok32 :
    LocalDoubleCut.Contraction.test grid4.rotate 4313 frames32 entry32
      (pool.extend plan 32) guard 32 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved32 : Star.Resolved 4 4313 (pool.extend plan 32) guard 32 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames32 entry32 (pool.extend plan 32) guard 32 ok32

def frames31 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 10], ![[1], [0, 1], [0], [0, 1], [0], [], [1], [0, 1], [0], [], [1], [], [1], [0, 1], [0]], ⟨![4, 9, 0, 9, 12, 8, 10, 9, 15, 8, 0, 0, 4, 1, 13], ![⟨[1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![0, 1], ![[0], [1], [0, 1], [1], [0, 1], [], [0], [1], [0, 1], [], [0], [], [0], [1], [0, 1]], ⟨![0, 0, 13, 0, 1, 8, 14, 0, 2, 8, 4, 0, 0, 8, 0], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

def entry31 : Sparse.Entry 8 := ⟨scheme31, [0], addr31⟩

theorem ok31 :
    LocalDoubleCut.Contraction.test grid4.rotate 4313 frames31 entry31
      (pool.extend plan 31) guard 31 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved31 : Star.Resolved 4 4313 (pool.extend plan 31) guard 31 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames31 entry31 (pool.extend plan 31) guard 31 ok31

def frames30 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 10], ![[0, 1], [1], [0], [0, 1], [], [0], [1], [0, 1], [], [0], [1], [], [0, 1], [1], [0]], ⟨![9, 4, 0, 9, 1, 5, 10, 9, 2, 5, 0, 0, 9, 12, 13], ![⟨[1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![1, 2], ![[0, 1], [0], [1], [0, 1], [], [1], [0], [0, 1], [], [1], [0], [], [0, 1], [0], [1]], ⟨![13, 0, 0, 13, 1, 5, 14, 13, 2, 5, 4, 0, 13, 8, 13], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

def entry30 : Sparse.Entry 8 := ⟨scheme30, [0], addr30⟩

theorem ok30 :
    LocalDoubleCut.Contraction.test grid4.rotate 4313 frames30 entry30
      (pool.extend plan 30) guard 30 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved30 : Star.Resolved 4 4313 (pool.extend plan 30) guard 30 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames30 entry30 (pool.extend plan 30) guard 30 ok30

def frames29 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 4], ![[1], [0, 1], [0], [], [1], [0, 1], [0], [], [1], [0, 1], [0], [], [1], [0, 1], [0]], ⟨![1, 12, 0, 0, 0, 4, 3, 0, 3, 4, 9, 0, 1, 4, 13], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![0, 1], ![[0], [1], [0, 1], [], [0], [1], [0, 1], [], [0], [1], [0, 1], [], [0], [1], [0, 1]], ⟨![0, 0, 13, 0, 1, 8, 14, 0, 2, 8, 4, 0, 0, 8, 0], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

def entry29 : Sparse.Entry 8 := ⟨scheme29, [0], addr29⟩

theorem ok29 :
    LocalDoubleCut.Contraction.test grid4.rotate 4313 frames29 entry29
      (pool.extend plan 29) guard 29 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved29 : Star.Resolved 4 4313 (pool.extend plan 29) guard 29 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames29 entry29 (pool.extend plan 29) guard 29 ok29

def frames28 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 4], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [0], [0], [], [], [0, 1], [0, 1], [1], [1]], ⟨![0, 13, 0, 1, 0, 4, 2, 13, 15, 8, 4, 12, 12, 9, 1], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![1, 4], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [0], [0], [], [], [0, 1], [0, 1], [1], [1]], ⟨![0, 0, 13, 1, 0, 9, 15, 0, 2, 8, 4, 1, 1, 9, 1], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩]

def entry28 : Sparse.Entry 8 := ⟨scheme28, [3], addr28⟩

theorem ok28 :
    LocalDoubleCut.Contraction.test grid4.rotate 4313 frames28 entry28
      (pool.extend plan 28) guard 28 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved28 : Star.Resolved 4 4313 (pool.extend plan 28) guard 28 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames28 entry28 (pool.extend plan 28) guard 28 ok28

def frames27 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 4], ![[0], [], [0], [0, 1], [1], [0, 1], [1], [0], [], [0], [], [1], [0, 1], [1], [0, 1]], ⟨![13, 0, 0, 12, 0, 4, 15, 13, 2, 5, 4, 1, 12, 9, 12], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![0, 5], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [0], [], [0], [], [0, 1], [1], [0, 1], [1]], ⟨![0, 0, 13, 8, 9, 0, 6, 0, 2, 8, 4, 8, 8, 0, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![2, 5], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [0], [], [0], [], [0, 1], [1], [0, 1], [1]], ⟨![13, 0, 0, 8, 4, 0, 11, 13, 2, 5, 4, 5, 8, 13, 8], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩]

def entry27 : Sparse.Entry 8 := ⟨scheme27, [0, 3], addr27⟩

theorem ok27 :
    LocalDoubleCut.Contraction.test grid4.rotate 4313 frames27 entry27
      (pool.extend plan 27) guard 27 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved27 : Star.Resolved 4 4313 (pool.extend plan 27) guard 27 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames27 entry27 (pool.extend plan 27) guard 27 ok27

def frames26 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![4, 14], ![[0, 1], [0, 1], [], [1], [0], [0], [1], [], [0, 1], [0, 1], [], [1], [0], [0], [1]], ⟨![1, 1, 13, 0, 0, 9, 14, 0, 3, 9, 4, 0, 1, 9, 0], ![⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![0, 6], ![[0], [0], [], [1], [0, 1], [0, 1], [1], [], [0], [0], [], [1], [0, 1], [0, 1], [1]], ⟨![0, 0, 13, 14, 15, 6, 0, 0, 2, 8, 4, 14, 14, 6, 14], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![0, 3], ![[0], [0], [], [1], [0, 1], [0, 1], [1], [], [0], [0], [], [1], [0, 1], [0, 1], [1]], ⟨![0, 0, 13, 0, 1, 8, 14, 0, 2, 8, 4, 0, 0, 8, 0], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![0, 4], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [], [0], [0], [], [0, 1], [1], [1], [0, 1]], ⟨![0, 0, 13, 1, 0, 9, 15, 0, 2, 8, 4, 1, 1, 9, 1], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

def entry26 : Sparse.Entry 8 := ⟨scheme26, [0, 2], addr26⟩

theorem ok26 :
    LocalDoubleCut.Contraction.test grid4.rotate 4313 frames26 entry26
      (pool.extend plan 26) guard 26 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved26 : Star.Resolved 4 4313 (pool.extend plan 26) guard 26 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames26 entry26 (pool.extend plan 26) guard 26 ok26

def frames25 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![4, 10], ![[1], [1], [], [0, 1], [0], [0], [0, 1], [1], [], [], [1], [0], [0, 1], [0, 1], [0]], ⟨![4, 4, 13, 5, 0, 9, 11, 4, 2, 8, 0, 1, 5, 13, 1], ![⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![3, 10], ![[1], [1], [], [0], [0, 1], [0, 1], [0], [1], [], [], [1], [0, 1], [0], [0], [0, 1]], ⟨![4, 4, 13, 0, 5, 12, 14, 4, 2, 8, 0, 4, 0, 8, 4], ![⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![1, 4], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [0], [], [], [0], [1], [0, 1], [0, 1], [1]], ⟨![0, 0, 13, 1, 0, 9, 15, 0, 2, 8, 4, 1, 1, 9, 1], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

def entry25 : Sparse.Entry 8 := ⟨scheme25, [0], addr25⟩

theorem ok25 :
    LocalDoubleCut.Contraction.test grid4.rotate 4313 frames25 entry25
      (pool.extend plan 25) guard 25 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true


end Levine.ChartWalshPrice.SignedPivot4_4313
