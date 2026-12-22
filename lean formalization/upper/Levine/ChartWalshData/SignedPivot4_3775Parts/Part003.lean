import Levine.ChartWalshData.SignedPivot4_3775Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_3775

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def entry40 : Sparse.Entry 8 := ⟨scheme40, [1], addr40⟩

theorem ok40 :
    LocalDoubleCut.Contraction.test grid4.rotate 3775 frames40 entry40
      (pool.extend plan 40) guard 40 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved40 : Star.Resolved 4 3775 (pool.extend plan 40) guard 40 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames40 entry40 (pool.extend plan 40) guard 40 ok40

def frames39 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 5], ![[1], [0, 1], [0], [0], [0, 1], [1], [], [1], [], [0], [0, 1], [0, 1], [0], [], [1]], ⟨![2, 13, 0, 15, 12, 0, 2, 2, 4, 15, 9, 5, 7, 8, 2], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![3, 10], ![[0, 1], [1], [0], [0], [1], [0, 1], [], [0, 1], [], [0], [1], [1], [0], [], [0, 1]], ⟨![4, 4, 15, 0, 5, 6, 2, 4, 4, 0, 0, 12, 8, 8, 4], ![⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![2, 10], ![[0, 1], [1], [0], [0], [1], [0, 1], [], [0, 1], [], [0], [1], [1], [0], [], [0, 1]], ⟨![11, 4, 0, 15, 5, 9, 2, 11, 4, 15, 0, 12, 7, 8, 11], ![⟨[1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩]⟩⟩]

def entry39 : Sparse.Entry 8 := ⟨scheme39, [1], addr39⟩

theorem ok39 :
    LocalDoubleCut.Contraction.test grid4.rotate 3775 frames39 entry39
      (pool.extend plan 39) guard 39 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved39 : Star.Resolved 4 3775 (pool.extend plan 39) guard 39 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames39 entry39 (pool.extend plan 39) guard 39 ok39

def frames38 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![3, 12], ![[0, 1], [0], [1], [0], [1], [], [0, 1], [], [0, 1], [0], [1], [0], [1], [], [0, 1]], ⟨![8, 0, 7, 0, 9, 2, 10, 0, 12, 0, 12, 8, 0, 8, 8], ![⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![3, 6], ![[1], [0], [0, 1], [0], [0, 1], [], [1], [], [1], [0], [0, 1], [0], [0, 1], [], [1]], ⟨![2, 0, 13, 0, 3, 2, 0, 0, 6, 0, 6, 8, 10, 8, 2], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩]

def entry38 : Sparse.Entry 8 := ⟨scheme38, [3], addr38⟩

theorem ok38 :
    LocalDoubleCut.Contraction.test grid4.rotate 3775 frames38 entry38
      (pool.extend plan 38) guard 38 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved38 : Star.Resolved 4 3775 (pool.extend plan 38) guard 38 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames38 entry38 (pool.extend plan 38) guard 38 ok38

def frames37 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![3, 6], ![[], [0, 1], [0, 1], [0], [0], [1], [1], [0], [0], [1], [1], [], [], [0, 1], [0, 1]], ⟨![0, 2, 13, 0, 1, 0, 0, 0, 4, 2, 6, 8, 8, 10, 2], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩]

def entry37 : Sparse.Entry 8 := ⟨scheme37, [3], addr37⟩

theorem ok37 :
    LocalDoubleCut.Contraction.test grid4.rotate 3775 frames37 entry37
      (pool.extend plan 37) guard 37 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved37 : Star.Resolved 4 3775 (pool.extend plan 37) guard 37 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames37 entry37 (pool.extend plan 37) guard 37 ok37

def frames36 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 3], ![[0, 1], [1], [0], [1], [0], [], [0, 1], [0], [1], [0, 1], [], [0, 1], [], [0], [1]], ⟨![15, 0, 0, 0, 14, 2, 13, 15, 4, 15, 4, 7, 8, 7, 0], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![8, 13], ![[0, 1], [0], [1], [0], [1], [], [0, 1], [1], [0], [0, 1], [], [0, 1], [], [1], [0]], ⟨![12, 4, 7, 4, 9, 2, 14, 8, 0, 12, 4, 4, 8, 0, 4], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

def entry36 : Sparse.Entry 8 := ⟨scheme36, [1], addr36⟩

theorem ok36 :
    LocalDoubleCut.Contraction.test grid4.rotate 3775 frames36 entry36
      (pool.extend plan 36) guard 36 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved36 : Star.Resolved 4 3775 (pool.extend plan 36) guard 36 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames36 entry36 (pool.extend plan 36) guard 36 ok36

def frames35 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![3, 10], ![[1], [0, 1], [0], [0], [0, 1], [1], [], [0, 1], [0], [], [1], [1], [], [0], [0, 1]], ⟨![4, 4, 15, 0, 5, 6, 2, 4, 4, 0, 0, 12, 8, 8, 4], ![⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩]⟩⟩]

def entry35 : Sparse.Entry 8 := ⟨scheme35, [3], addr35⟩

theorem ok35 :
    LocalDoubleCut.Contraction.test grid4.rotate 3775 frames35 entry35
      (pool.extend plan 35) guard 35 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved35 : Star.Resolved 4 3775 (pool.extend plan 35) guard 35 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames35 entry35 (pool.extend plan 35) guard 35 ok35

def frames34 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![7, 10], ![[0], [1], [0, 1], [], [0], [1], [0, 1], [0], [], [0, 1], [1], [0], [], [0, 1], [1]], ⟨![0, 4, 11, 0, 1, 6, 6, 0, 4, 4, 0, 8, 8, 12, 4], ![⟨[1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![0, 5], ![[0], [1], [0, 1], [], [0], [1], [0, 1], [0], [], [0, 1], [1], [0], [], [0, 1], [1]], ⟨![0, 2, 13, 0, 1, 0, 0, 0, 4, 2, 6, 8, 8, 10, 2], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![2, 4], ![[1], [0, 1], [0], [], [1], [0, 1], [0], [1], [], [0], [0, 1], [1], [], [0], [0, 1]], ⟨![1, 14, 0, 0, 0, 12, 13, 1, 4, 15, 10, 9, 8, 7, 14], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩]

def entry34 : Sparse.Entry 8 := ⟨scheme34, [3], addr34⟩

theorem ok34 :
    LocalDoubleCut.Contraction.test grid4.rotate 3775 frames34 entry34
      (pool.extend plan 34) guard 34 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved34 : Star.Resolved 4 3775 (pool.extend plan 34) guard 34 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames34 entry34 (pool.extend plan 34) guard 34 ok34

def frames33 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 3], ![[1], [0, 1], [0], [1], [], [0], [0, 1], [], [1], [0, 1], [0], [1], [], [0], [0, 1]], ⟨![0, 15, 0, 0, 1, 13, 13, 0, 4, 15, 11, 8, 8, 7, 15], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![0, 5], ![[0], [0, 1], [1], [0], [], [1], [0, 1], [], [0], [0, 1], [1], [0], [], [1], [0, 1]], ⟨![0, 2, 13, 0, 1, 0, 0, 0, 4, 2, 6, 8, 8, 10, 2], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩]⟩⟩]

def entry33 : Sparse.Entry 8 := ⟨scheme33, [1, 3], addr33⟩

theorem ok33 :
    LocalDoubleCut.Contraction.test grid4.rotate 3775 frames33 entry33
      (pool.extend plan 33) guard 33 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved33 : Star.Resolved 4 3775 (pool.extend plan 33) guard 33 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames33 entry33 (pool.extend plan 33) guard 33 ok33

def frames32 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 13], ![[0, 1], [1], [0], [0], [1], [0, 1], [], [0], [1], [0, 1], [], [], [0, 1], [1], [0]], ⟨![7, 8, 0, 15, 9, 5, 2, 15, 12, 7, 4, 8, 15, 0, 15], ![⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![0, 3], ![[0], [0, 1], [1], [1], [0, 1], [0], [], [1], [0, 1], [0], [], [], [0], [0, 1], [1]], ⟨![0, 0, 15, 0, 1, 2, 2, 0, 4, 0, 4, 8, 8, 8, 0], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩]⟩⟩]

def entry32 : Sparse.Entry 8 := ⟨scheme32, [1], addr32⟩

theorem ok32 :
    LocalDoubleCut.Contraction.test grid4.rotate 3775 frames32 entry32
      (pool.extend plan 32) guard 32 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved32 : Star.Resolved 4 3775 (pool.extend plan 32) guard 32 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames32 entry32 (pool.extend plan 32) guard 32 ok32

def frames31 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 3], ![[0, 1], [1], [0], [1], [0], [], [0, 1], [1], [0], [], [0, 1], [], [0, 1], [1], [0]], ⟨![15, 0, 0, 0, 14, 2, 13, 0, 11, 0, 11, 8, 7, 8, 15], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![3, 4], ![[0, 1], [0], [1], [0], [1], [], [0, 1], [0], [1], [], [0, 1], [], [0, 1], [0], [1]], ⟨![1, 0, 14, 0, 0, 2, 3, 0, 5, 0, 5, 8, 9, 8, 1], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩]⟩⟩]

def entry31 : Sparse.Entry 8 := ⟨scheme31, [1], addr31⟩

theorem ok31 :
    LocalDoubleCut.Contraction.test grid4.rotate 3775 frames31 entry31
      (pool.extend plan 31) guard 31 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved31 : Star.Resolved 4 3775 (pool.extend plan 31) guard 31 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames31 entry31 (pool.extend plan 31) guard 31 ok31

def frames30 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 12], ![[1], [0, 1], [0], [1], [], [0], [0, 1], [1], [], [0], [0, 1], [], [1], [0, 1], [0]], ⟨![8, 7, 0, 8, 1, 13, 5, 8, 4, 15, 3, 8, 0, 15, 15], ![⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![0, 2], ![[0], [0, 1], [1], [0], [], [1], [0, 1], [0], [], [1], [0, 1], [], [0], [0, 1], [1]], ⟨![0, 15, 0, 0, 1, 13, 13, 0, 4, 15, 11, 8, 8, 7, 15], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

def entry30 : Sparse.Entry 8 := ⟨scheme30, [1], addr30⟩

theorem ok30 :
    LocalDoubleCut.Contraction.test grid4.rotate 3775 frames30 entry30
      (pool.extend plan 30) guard 30 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved30 : Star.Resolved 4 3775 (pool.extend plan 30) guard 30 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames30 entry30 (pool.extend plan 30) guard 30 ok30

def frames29 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 12], ![[1], [0, 1], [0], [], [1], [0, 1], [0], [], [1], [0, 1], [0], [], [1], [0, 1], [0]], ⟨![8, 7, 0, 0, 9, 5, 13, 0, 12, 7, 11, 8, 0, 15, 15], ![⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![0, 2], ![[0], [0, 1], [1], [], [0], [0, 1], [1], [], [0], [0, 1], [1], [], [0], [0, 1], [1]], ⟨![0, 15, 0, 0, 1, 13, 13, 0, 4, 15, 11, 8, 8, 7, 15], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

def entry29 : Sparse.Entry 8 := ⟨scheme29, [1], addr29⟩

theorem ok29 :
    LocalDoubleCut.Contraction.test grid4.rotate 3775 frames29 entry29
      (pool.extend plan 29) guard 29 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved29 : Star.Resolved 4 3775 (pool.extend plan 29) guard 29 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames29 entry29 (pool.extend plan 29) guard 29 ok29

def frames27 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 4], ![[0], [], [0], [0, 1], [1], [0, 1], [1], [0], [], [0], [], [1], [0, 1], [1], [0, 1]], ⟨![15, 0, 0, 14, 0, 12, 3, 15, 4, 15, 4, 9, 6, 9, 14], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩]

def entry27 : Sparse.Entry 8 := ⟨scheme27, [1, 0], addr27⟩

theorem ok27 :
    LocalDoubleCut.Contraction.test grid4.rotate 3775 frames27 entry27
      (pool.extend plan 27) guard 27 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved27 : Star.Resolved 4 3775 (pool.extend plan 27) guard 27 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames27 entry27 (pool.extend plan 27) guard 27 ok27

def frames26 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![3, 4], ![[0, 1], [0, 1], [], [0], [1], [1], [0], [], [0, 1], [0, 1], [], [0], [1], [1], [0]], ⟨![1, 1, 15, 0, 0, 3, 2, 0, 5, 1, 4, 8, 9, 9, 0], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

def entry26 : Sparse.Entry 8 := ⟨scheme26, [0], addr26⟩

theorem ok26 :
    LocalDoubleCut.Contraction.test grid4.rotate 3775 frames26 entry26
      (pool.extend plan 26) guard 26 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved26 : Star.Resolved 4 3775 (pool.extend plan 26) guard 26 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames26 entry26 (pool.extend plan 26) guard 26 ok26

def frames25 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![3, 4], ![[0, 1], [0, 1], [], [0], [1], [1], [0], [0, 1], [], [], [0, 1], [1], [0], [0], [1]], ⟨![1, 1, 15, 0, 0, 3, 2, 1, 4, 0, 5, 9, 8, 8, 1], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

def entry25 : Sparse.Entry 8 := ⟨scheme25, [0], addr25⟩

theorem ok25 :
    LocalDoubleCut.Contraction.test grid4.rotate 3775 frames25 entry25
      (pool.extend plan 25) guard 25 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved25 : Star.Resolved 4 3775 (pool.extend plan 25) guard 25 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames25 entry25 (pool.extend plan 25) guard 25 ok25

def frames24 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 12], ![[0], [], [0], [0, 1], [1], [0, 1], [1], [], [0], [], [0], [0, 1], [1], [0, 1], [1]], ⟨![15, 0, 0, 7, 9, 5, 10, 0, 11, 0, 11, 15, 0, 15, 8], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![2, 3], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [], [0], [], [0], [1], [0, 1], [1], [0, 1]], ⟨![15, 0, 0, 0, 14, 2, 13, 0, 11, 0, 11, 8, 7, 8, 15], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![0, 3], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [], [0], [], [0], [1], [0, 1], [1], [0, 1]], ⟨![0, 0, 15, 0, 1, 2, 2, 0, 4, 0, 4, 8, 8, 8, 0], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

def entry24 : Sparse.Entry 8 := ⟨scheme24, [1], addr24⟩

theorem ok24 :
    LocalDoubleCut.Contraction.test grid4.rotate 3775 frames24 entry24
      (pool.extend plan 24) guard 24 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved24 : Star.Resolved 4 3775 (pool.extend plan 24) guard 24 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames24 entry24 (pool.extend plan 24) guard 24 ok24

def frames23 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 12], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [], [], [0], [0], [1], [1], [0, 1], [0, 1]], ⟨![0, 15, 0, 8, 9, 5, 5, 0, 4, 15, 11, 0, 0, 15, 7], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![2, 3], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [], [], [0], [0], [1], [1], [0, 1], [0, 1]], ⟨![0, 15, 0, 0, 1, 13, 13, 0, 4, 15, 11, 8, 8, 7, 15], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩]

def entry23 : Sparse.Entry 8 := ⟨scheme23, [1], addr23⟩

theorem ok23 :
    LocalDoubleCut.Contraction.test grid4.rotate 3775 frames23 entry23
      (pool.extend plan 23) guard 23 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved23 : Star.Resolved 4 3775 (pool.extend plan 23) guard 23 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames23 entry23 (pool.extend plan 23) guard 23 ok23

def frames22 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 13], ![[], [0], [0], [0], [0], [], [], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1], [1], [1]], ⟨![0, 15, 0, 15, 14, 2, 2, 8, 12, 7, 3, 15, 15, 0, 8], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![1, 7], ![[], [0], [0], [0], [0], [], [], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1], [1], [1]], ⟨![0, 0, 15, 0, 1, 2, 2, 0, 4, 0, 4, 8, 8, 8, 0], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

def entry22 : Sparse.Entry 8 := ⟨scheme22, [1], addr22⟩

theorem ok22 :
    LocalDoubleCut.Contraction.test grid4.rotate 3775 frames22 entry22
      (pool.extend plan 22) guard 22 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved22 : Star.Resolved 4 3775 (pool.extend plan 22) guard 22 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames22 entry22 (pool.extend plan 22) guard 22 ok22

def frames21 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 13], ![[0], [], [0], [0], [], [0], [], [0, 1], [1], [0, 1], [1], [1], [0, 1], [1], [0, 1]], ⟨![15, 0, 0, 15, 1, 13, 2, 7, 12, 7, 12, 0, 15, 0, 7], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![2, 7], ![[0], [], [0], [0], [], [0], [], [1], [0, 1], [1], [0, 1], [0, 1], [1], [0, 1], [1]], ⟨![15, 0, 0, 15, 1, 13, 2, 0, 11, 0, 11, 7, 8, 7, 0], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

def entry21 : Sparse.Entry 8 := ⟨scheme21, [1], addr21⟩

theorem ok21 :
    LocalDoubleCut.Contraction.test grid4.rotate 3775 frames21 entry21
      (pool.extend plan 21) guard 21 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved21 : Star.Resolved 4 3775 (pool.extend plan 21) guard 21 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames21 entry21 (pool.extend plan 21) guard 21 ok21

def frames20 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![1, 7], ![[0], [0], [], [], [0], [0], [], [1], [0, 1], [0, 1], [1], [1], [0, 1], [0, 1], [1]], ⟨![0, 0, 15, 0, 1, 2, 2, 0, 4, 0, 4, 8, 8, 8, 0], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![0, 11], ![[0], [0], [], [], [0], [0], [], [1], [0, 1], [0, 1], [1], [1], [0, 1], [0, 1], [1]], ⟨![0, 0, 15, 0, 1, 2, 2, 8, 12, 8, 12, 0, 0, 0, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]


end Levine.ChartWalshPrice.SignedPivot4_3775
