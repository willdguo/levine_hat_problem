import Levine.ChartWalshData.SignedPivot4_4582Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_4582

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def frames31 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![0, 2], ![[0], [0, 1], [1], [0, 1], [1], [], [0], [0, 1], [1], [], [0], [], [0], [0, 1], [1]], ⟨![0, 5, 0, 5, 4, 0, 10, 5, 7, 4, 8, 4, 8, 5, 5], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![2, 10], ![[1], [0, 1], [0], [0, 1], [0], [], [1], [0, 1], [0], [], [1], [], [1], [0, 1], [0]], ⟨![8, 13, 0, 13, 4, 0, 2, 13, 7, 4, 0, 4, 0, 13, 5], ![⟨[1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![4, 7], ![[0, 1], [1], [0], [1], [0], [], [0, 1], [1], [0], [], [0, 1], [], [0, 1], [1], [0]], ⟨![1, 0, 4, 0, 0, 0, 11, 0, 3, 4, 9, 4, 9, 0, 1], ![⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![1, 2], ![[0, 1], [0], [1], [0], [1], [], [0, 1], [0], [1], [], [0, 1], [], [0, 1], [0], [1]], ⟨![5, 0, 0, 0, 4, 0, 15, 0, 7, 4, 13, 4, 13, 0, 5], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

def entry31 : Sparse.Entry 8 := ⟨scheme31, [1], addr31⟩

theorem ok31 :
    LocalDoubleCut.Contraction.test grid4.rotate 4582 frames31 entry31
      (pool.extend plan 31) guard 31 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved31 : Star.Resolved 4 4582 (pool.extend plan 31) guard 31 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames31 entry31 (pool.extend plan 31) guard 31 ok31

def frames28 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![6, 7], ![[], [1], [1], [0, 1], [0, 1], [0], [0], [1], [1], [], [], [0], [0], [0, 1], [0, 1]], ⟨![0, 0, 5, 10, 11, 10, 0, 0, 2, 4, 8, 14, 2, 10, 10], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

def entry28 : Sparse.Entry 8 := ⟨scheme28, [0], addr28⟩

theorem ok28 :
    LocalDoubleCut.Contraction.test grid4.rotate 4582 frames28 entry28
      (pool.extend plan 28) guard 28 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved28 : Star.Resolved 4 4582 (pool.extend plan 28) guard 28 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames28 entry28 (pool.extend plan 28) guard 28 ok28

def frames27 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![3, 6], ![[0, 1], [], [0, 1], [0], [1], [0], [1], [0, 1], [], [0, 1], [], [1], [0], [1], [0]], ⟨![10, 0, 15, 0, 11, 0, 0, 10, 2, 14, 8, 14, 8, 10, 0], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

def entry27 : Sparse.Entry 8 := ⟨scheme27, [0], addr27⟩

theorem ok27 :
    LocalDoubleCut.Contraction.test grid4.rotate 4582 frames27 entry27
      (pool.extend plan 27) guard 27 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved27 : Star.Resolved 4 4582 (pool.extend plan 27) guard 27 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames27 entry27 (pool.extend plan 27) guard 27 ok27

def frames26 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![6, 8], ![[1], [1], [], [0], [0, 1], [0, 1], [0], [], [1], [1], [], [0], [0, 1], [0, 1], [0]], ⟨![2, 2, 5, 10, 9, 8, 0, 0, 0, 6, 8, 14, 0, 8, 10], ![⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩]⟩⟩]

def entry26 : Sparse.Entry 8 := ⟨scheme26, [0], addr26⟩

theorem ok26 :
    LocalDoubleCut.Contraction.test grid4.rotate 4582 frames26 entry26
      (pool.extend plan 26) guard 26 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved26 : Star.Resolved 4 4582 (pool.extend plan 26) guard 26 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames26 entry26 (pool.extend plan 26) guard 26 ok26

def frames25 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![6, 7], ![[1], [1], [], [0], [0, 1], [0, 1], [0], [1], [], [], [1], [0, 1], [0], [0], [0, 1]], ⟨![0, 0, 5, 10, 11, 10, 0, 0, 2, 4, 8, 14, 2, 10, 10], ![⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩]⟩⟩]

def entry25 : Sparse.Entry 8 := ⟨scheme25, [0], addr25⟩

theorem ok25 :
    LocalDoubleCut.Contraction.test grid4.rotate 4582 frames25 entry25
      (pool.extend plan 25) guard 25 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved25 : Star.Resolved 4 4582 (pool.extend plan 25) guard 25 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames25 entry25 (pool.extend plan 25) guard 25 ok25

def frames24 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![6, 8], ![[1], [], [1], [0, 1], [0], [0, 1], [0], [], [1], [], [1], [0, 1], [0], [0, 1], [0]], ⟨![2, 0, 7, 8, 11, 8, 0, 0, 0, 4, 10, 12, 2, 8, 10], ![⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩]⟩⟩]

def entry24 : Sparse.Entry 8 := ⟨scheme24, [0], addr24⟩

theorem ok24 :
    LocalDoubleCut.Contraction.test grid4.rotate 4582 frames24 entry24
      (pool.extend plan 24) guard 24 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved24 : Star.Resolved 4 4582 (pool.extend plan 24) guard 24 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames24 entry24 (pool.extend plan 24) guard 24 ok24

def frames23 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![1, 6], ![[], [0], [0], [0, 1], [0, 1], [1], [1], [], [], [0], [0], [0, 1], [0, 1], [1], [1]], ⟨![0, 0, 5, 10, 11, 10, 0, 0, 2, 4, 8, 14, 2, 10, 10], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![2, 4], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [], [], [0], [0], [1], [1], [0, 1], [0, 1]], ⟨![0, 5, 0, 1, 0, 4, 14, 0, 2, 1, 13, 5, 9, 4, 4], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

def entry23 : Sparse.Entry 8 := ⟨scheme23, [0], addr23⟩

theorem ok23 :
    LocalDoubleCut.Contraction.test grid4.rotate 4582 frames23 entry23
      (pool.extend plan 23) guard 23 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved23 : Star.Resolved 4 4582 (pool.extend plan 23) guard 23 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames23 entry23 (pool.extend plan 23) guard 23 ok23

def frames22 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 8], ![[], [0], [0], [0], [0], [], [], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1], [1], [1]], ⟨![0, 5, 0, 5, 4, 0, 10, 2, 0, 3, 15, 3, 15, 2, 2], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![4, 14], ![[], [0], [0], [0], [0], [], [], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1], [1], [1]], ⟨![0, 1, 4, 1, 0, 0, 10, 0, 2, 5, 9, 5, 9, 0, 0], ![⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![1, 12], ![[], [0], [0], [0], [0], [], [], [0, 1], [0, 1], [1], [1], [1], [1], [0, 1], [0, 1]], ⟨![0, 0, 5, 0, 1, 0, 10, 8, 10, 12, 0, 12, 0, 8, 8], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![4, 7], ![[], [0], [0], [0], [0], [], [], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1], [1], [1]], ⟨![0, 1, 4, 1, 0, 0, 10, 0, 2, 5, 9, 5, 9, 0, 0], ![⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

def entry22 : Sparse.Entry 8 := ⟨scheme22, [0, 2, 3], addr22⟩

theorem ok22 :
    LocalDoubleCut.Contraction.test grid4.rotate 4582 frames22 entry22
      (pool.extend plan 22) guard 22 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved22 : Star.Resolved 4 4582 (pool.extend plan 22) guard 22 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames22 entry22 (pool.extend plan 22) guard 22 ok22

def frames20 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![7, 8], ![[0, 1], [0, 1], [], [], [0, 1], [0, 1], [], [0], [1], [1], [0], [0], [1], [1], [0]], ⟨![2, 2, 5, 0, 3, 2, 10, 0, 0, 6, 8, 4, 10, 2, 0], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![4, 14], ![[0], [0], [], [], [0], [0], [], [1], [0, 1], [0, 1], [1], [1], [0, 1], [0, 1], [1]], ⟨![1, 1, 5, 0, 0, 1, 10, 0, 3, 5, 8, 4, 9, 1, 0], ![⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![4, 12], ![[0], [0], [], [], [0], [0], [], [0, 1], [1], [1], [0, 1], [0, 1], [1], [1], [0, 1]], ⟨![1, 1, 5, 0, 0, 1, 10, 9, 10, 12, 1, 13, 0, 8, 9], ![⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![8, 10], ![[0, 1], [0, 1], [], [], [0, 1], [0, 1], [], [1], [0], [0], [1], [1], [0], [0], [1]], ⟨![10, 10, 5, 0, 11, 10, 10, 8, 0, 6, 0, 12, 10, 2, 8], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩]

def entry20 : Sparse.Entry 8 := ⟨scheme20, [0, 1], addr20⟩

theorem ok20 :
    LocalDoubleCut.Contraction.test grid4.rotate 4582 frames20 entry20
      (pool.extend plan 20) guard 20 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved20 : Star.Resolved 4 4582 (pool.extend plan 20) guard 20 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames20 entry20 (pool.extend plan 20) guard 20 ok20

def frames19 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![6, 7], ![[0], [0], [], [0], [], [], [0], [1], [0, 1], [0, 1], [1], [0, 1], [1], [1], [0, 1]], ⟨![10, 10, 5, 10, 1, 0, 0, 0, 8, 14, 8, 14, 8, 0, 10], ![⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩]⟩⟩]

def entry19 : Sparse.Entry 8 := ⟨scheme19, [0], addr19⟩

theorem ok19 :
    LocalDoubleCut.Contraction.test grid4.rotate 4582 frames19 entry19
      (pool.extend plan 19) guard 19 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved19 : Star.Resolved 4 4582 (pool.extend plan 19) guard 19 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames19 entry19 (pool.extend plan 19) guard 19 ok19

def frames18 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![6, 7], ![[0], [], [0], [], [0], [], [0], [1], [0, 1], [1], [0, 1], [1], [0, 1], [1], [0, 1]], ⟨![10, 0, 15, 0, 11, 0, 0, 0, 8, 4, 2, 4, 2, 0, 10], ![⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩]⟩⟩]

def entry18 : Sparse.Entry 8 := ⟨scheme18, [0], addr18⟩

theorem ok18 :
    LocalDoubleCut.Contraction.test grid4.rotate 4582 frames18 entry18
      (pool.extend plan 18) guard 18 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved18 : Star.Resolved 4 4582 (pool.extend plan 18) guard 18 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames18 entry18 (pool.extend plan 18) guard 18 ok18

def frames16 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![6, 7], ![[], [], [], [0], [0], [0], [0], [1], [1], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1]], ⟨![0, 0, 5, 10, 11, 10, 0, 0, 2, 4, 8, 14, 2, 10, 10], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

def entry16 : Sparse.Entry 8 := ⟨scheme16, [0], addr16⟩

theorem ok16 :
    LocalDoubleCut.Contraction.test grid4.rotate 4582 frames16 entry16
      (pool.extend plan 16) guard 16 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved16 : Star.Resolved 4 4582 (pool.extend plan 16) guard 16 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames16 entry16 (pool.extend plan 16) guard 16 ok16

def frames15 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 4, 6], ![[0, 1, 2], [1, 2], [0], [0, 2], [1], [0, 1], [2], [2], [0, 1], [1], [0, 2], [0], [1, 2], [0, 1, 2], []], ⟨![14, 11, 0, 15, 0, 4, 0, 10, 6, 5, 7, 1, 3, 14, 0], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![2, 6, 8], ![[1, 2], [0, 1, 2], [0], [0, 1], [0, 2], [2], [1], [1], [2], [0, 2], [0, 1], [0], [0, 1, 2], [1, 2], []], ⟨![8, 13, 0, 15, 6, 2, 0, 10, 0, 3, 7, 1, 5, 8, 0], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![4, 6, 8], ![[1, 2], [0, 1], [0, 2], [0, 1, 2], [0], [2], [1], [1], [2], [0], [0, 1, 2], [0, 2], [0, 1], [1, 2], []], ⟨![8, 11, 6, 9, 0, 2, 0, 10, 0, 5, 1, 7, 3, 8, 0], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

def entry15 : Sparse.Entry 4 := ⟨scheme15, [], addr15⟩

theorem ok15 :
    LocalDoubleCut.Contraction.test grid4.rotate 4582 frames15 entry15
      (pool.extend plan 15) guard 15 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved15 : Star.Resolved 4 4582 (pool.extend plan 15) guard 15 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames15 entry15 (pool.extend plan 15) guard 15 ok15

def frames14 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 4, 6], ![[0, 1, 2], [1, 2], [0], [0, 2], [1], [0, 1], [2], [0, 1], [2], [0, 2], [1], [1, 2], [0], [], [0, 1, 2]], ⟨![14, 11, 0, 15, 0, 4, 0, 4, 8, 11, 9, 15, 13, 0, 14], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![0, 2, 4], ![[0], [0, 1], [1], [0, 2], [2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2], [0, 2], [2], [0, 1], [1], [], [0]], ⟨![0, 5, 0, 1, 0, 4, 14, 4, 6, 5, 9, 1, 13, 0, 0], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

def entry14 : Sparse.Entry 4 := ⟨scheme14, [1], addr14⟩

theorem ok14 :
    LocalDoubleCut.Contraction.test grid4.rotate 4582 frames14 entry14
      (pool.extend plan 14) guard 14 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved14 : Star.Resolved 4 4582 (pool.extend plan 14) guard 14 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames14 entry14 (pool.extend plan 14) guard 14 ok14

def frames11 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 4, 6], ![[0, 1, 2], [1, 2], [0], [0, 2], [1], [0, 1], [2], [0], [1, 2], [0, 1, 2], [], [2], [0, 1], [1], [0, 2]], ⟨![14, 11, 0, 15, 0, 4, 0, 5, 9, 10, 8, 14, 12, 1, 15], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![2, 8, 14], ![[0, 1], [1], [0], [2], [0, 1, 2], [1, 2], [0, 2], [0], [1], [0, 1], [], [0, 2], [1, 2], [0, 1, 2], [2]], ⟨![7, 2, 0, 0, 6, 2, 15, 5, 0, 3, 8, 1, 10, 7, 0], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

def entry11 : Sparse.Entry 4 := ⟨scheme11, [], addr11⟩

theorem ok11 :
    LocalDoubleCut.Contraction.test grid4.rotate 4582 frames11 entry11
      (pool.extend plan 11) guard 11 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved11 : Star.Resolved 4 4582 (pool.extend plan 11) guard 11 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames11 entry11 (pool.extend plan 11) guard 11 ok11

def frames10 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![6, 7, 8], ![[1, 2], [1], [2], [0, 2], [0, 1], [0, 1, 2], [0], [1], [2], [], [1, 2], [0, 1, 2], [0], [0, 2], [0, 1]], ⟨![2, 0, 7, 8, 11, 8, 0, 0, 0, 4, 10, 12, 2, 8, 10], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩]⟩⟩]

def entry10 : Sparse.Entry 4 := ⟨scheme10, [0], addr10⟩

theorem ok10 :
    LocalDoubleCut.Contraction.test grid4.rotate 4582 frames10 entry10
      (pool.extend plan 10) guard 10 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved10 : Star.Resolved 4 4582 (pool.extend plan 10) guard 10 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames10 entry10 (pool.extend plan 10) guard 10 ok10

def frames9 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 4, 6], ![[0, 1, 2], [1, 2], [0], [0, 2], [1], [0, 1], [2], [0, 1, 2], [], [0], [1, 2], [1], [0, 2], [2], [0, 1]], ⟨![14, 11, 0, 15, 0, 4, 0, 14, 2, 1, 3, 5, 7, 10, 4], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![2, 10, 14], ![[0, 1], [1], [0], [1, 2], [0, 2], [2], [0, 1, 2], [0, 1], [], [0], [1], [0, 2], [1, 2], [0, 1, 2], [2]], ⟨![13, 8, 0, 8, 4, 0, 7, 13, 2, 1, 0, 1, 0, 13, 0], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![4, 6, 7], ![[2], [0, 1], [0, 1, 2], [0, 2], [0], [1, 2], [1], [2], [], [0, 1, 2], [0, 1], [0], [0, 2], [1], [1, 2]], ⟨![0, 11, 14, 1, 0, 10, 0, 0, 2, 15, 3, 5, 9, 10, 10], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

def entry9 : Sparse.Entry 4 := ⟨scheme9, [], addr9⟩

theorem ok9 :
    LocalDoubleCut.Contraction.test grid4.rotate 4582 frames9 entry9
      (pool.extend plan 9) guard 9 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved9 : Star.Resolved 4 4582 (pool.extend plan 9) guard 9 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames9 entry9 (pool.extend plan 9) guard 9 ok9

def frames8 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 4, 6], ![[0, 1, 2], [1, 2], [0], [0, 2], [1], [0, 1], [2], [], [0, 1, 2], [1, 2], [0], [0, 2], [1], [0, 1], [2]], ⟨![14, 11, 0, 15, 0, 4, 0, 0, 12, 15, 13, 11, 9, 4, 10], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![2, 8, 14], ![[1], [0, 1], [0], [0, 2], [0, 1, 2], [1, 2], [2], [], [1], [0, 1], [0], [0, 2], [0, 1, 2], [1, 2], [2]], ⟨![2, 7, 0, 5, 6, 2, 10, 0, 0, 3, 13, 1, 15, 2, 0], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

def entry8 : Sparse.Entry 4 := ⟨scheme8, [], addr8⟩

theorem ok8 :
    LocalDoubleCut.Contraction.test grid4.rotate 4582 frames8 entry8
      (pool.extend plan 8) guard 8 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved8 : Star.Resolved 4 4582 (pool.extend plan 8) guard 8 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames8 entry8 (pool.extend plan 8) guard 8 ok8

def frames7 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 4, 8], ![[0, 1], [1], [0], [0], [1], [0, 1], [], [0, 1, 2], [2], [0, 2], [1, 2], [1, 2], [0, 2], [2], [0, 1, 2]], ⟨![4, 1, 0, 5, 0, 4, 10, 6, 0, 3, 11, 7, 15, 2, 6], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![7, 8, 9], ![[0, 1], [0, 2], [1, 2], [1, 2], [0, 2], [0, 1], [], [0], [1], [2], [0, 1, 2], [0, 1, 2], [2], [1], [0]], ⟨![2, 4, 3, 6, 5, 2, 10, 0, 0, 0, 14, 2, 12, 2, 0], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![0, 2, 9], ![[0], [0, 1], [1], [1], [0, 1], [0], [], [0, 1, 2], [1, 2], [2], [0, 2], [0, 2], [2], [1, 2], [0, 1, 2]], ⟨![0, 5, 0, 5, 4, 0, 10, 1, 3, 0, 12, 0, 12, 1, 1], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]


end Levine.ChartWalshPrice.SignedPivot4_4582
