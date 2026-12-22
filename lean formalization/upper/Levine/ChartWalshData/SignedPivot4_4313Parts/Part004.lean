import Levine.ChartWalshData.SignedPivot4_4313Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_4313

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem resolved25 : Star.Resolved 4 4313 (pool.extend plan 25) guard 25 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames25 entry25 (pool.extend plan 25) guard 25 ok25

def frames24 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 4], ![[0], [], [0], [0, 1], [1], [0, 1], [1], [], [0], [], [0], [0, 1], [1], [0, 1], [1]], ⟨![13, 0, 0, 12, 0, 4, 15, 0, 15, 8, 9, 12, 1, 4, 1], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![3, 8], ![[1], [], [1], [0], [0, 1], [0], [0, 1], [], [1], [], [1], [0], [0, 1], [0], [0, 1]], ⟨![2, 0, 15, 0, 3, 8, 12, 0, 0, 8, 6, 0, 2, 8, 2], ![⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩]⟩⟩]

def entry24 : Sparse.Entry 8 := ⟨scheme24, [0], addr24⟩

theorem ok24 :
    LocalDoubleCut.Contraction.test grid4.rotate 4313 frames24 entry24
      (pool.extend plan 24) guard 24 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved24 : Star.Resolved 4 4313 (pool.extend plan 24) guard 24 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames24 entry24 (pool.extend plan 24) guard 24 ok24

def frames23 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![4, 10], ![[], [1], [1], [0], [0], [0, 1], [0, 1], [], [], [1], [1], [0], [0], [0, 1], [0, 1]], ⟨![0, 4, 9, 1, 0, 13, 11, 0, 2, 12, 0, 1, 1, 13, 5], ![⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![2, 14], ![[], [0], [0], [0, 1], [0, 1], [1], [1], [], [], [0], [0], [0, 1], [0, 1], [1], [1]], ⟨![0, 13, 0, 13, 12, 8, 14, 0, 2, 5, 9, 13, 13, 8, 0], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![3, 10], ![[], [1], [1], [0], [0], [0, 1], [0, 1], [], [], [1], [1], [0], [0], [0, 1], [0, 1]], ⟨![0, 4, 9, 0, 1, 12, 10, 0, 2, 12, 0, 0, 0, 12, 4], ![⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

def entry23 : Sparse.Entry 8 := ⟨scheme23, [0], addr23⟩

theorem ok23 :
    LocalDoubleCut.Contraction.test grid4.rotate 4313 frames23 entry23
      (pool.extend plan 23) guard 23 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved23 : Star.Resolved 4 4313 (pool.extend plan 23) guard 23 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames23 entry23 (pool.extend plan 23) guard 23 ok23

def frames22 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 10], ![[], [0], [0], [0], [0], [], [], [0, 1], [0, 1], [1], [1], [1], [1], [0, 1], [0, 1]], ⟨![0, 13, 0, 13, 12, 8, 14, 9, 11, 12, 0, 4, 4, 1, 9], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![4, 10], ![[], [0], [0], [0], [0], [], [], [0, 1], [0, 1], [1], [1], [1], [1], [0, 1], [0, 1]], ⟨![0, 1, 12, 1, 0, 8, 14, 5, 7, 12, 0, 4, 4, 13, 5], ![⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

def entry22 : Sparse.Entry 8 := ⟨scheme22, [0], addr22⟩

theorem ok22 :
    LocalDoubleCut.Contraction.test grid4.rotate 4313 frames22 entry22
      (pool.extend plan 22) guard 22 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved22 : Star.Resolved 4 4313 (pool.extend plan 22) guard 22 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames22 entry22 (pool.extend plan 22) guard 22 ok22

def frames21 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 10], ![[0], [], [0], [0], [], [0], [], [0, 1], [1], [0, 1], [1], [1], [0, 1], [1], [0, 1]], ⟨![13, 0, 0, 13, 1, 5, 14, 9, 6, 1, 0, 4, 9, 12, 9], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![5, 7], ![[0], [], [0], [0], [], [0], [], [1], [0, 1], [1], [0, 1], [0, 1], [1], [0, 1], [1]], ⟨![8, 0, 5, 8, 1, 0, 14, 0, 10, 8, 12, 8, 0, 0, 0], ![⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![2, 13], ![[0], [], [0], [0], [], [0], [], [0, 1], [1], [0, 1], [1], [1], [0, 1], [1], [0, 1]], ⟨![13, 0, 0, 13, 1, 5, 14, 5, 10, 13, 12, 8, 5, 0, 5], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

def entry21 : Sparse.Entry 8 := ⟨scheme21, [0], addr21⟩

theorem ok21 :
    LocalDoubleCut.Contraction.test grid4.rotate 4313 frames21 entry21
      (pool.extend plan 21) guard 21 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved21 : Star.Resolved 4 4313 (pool.extend plan 21) guard 21 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames21 entry21 (pool.extend plan 21) guard 21 ok21

def frames20 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![4, 10], ![[0], [0], [], [], [0], [0], [], [1], [0, 1], [0, 1], [1], [1], [0, 1], [0, 1], [1]], ⟨![1, 1, 13, 0, 0, 9, 14, 4, 7, 13, 0, 4, 5, 13, 4], ![⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![0, 10], ![[0], [0], [], [], [0], [0], [], [1], [0, 1], [0, 1], [1], [1], [0, 1], [0, 1], [1]], ⟨![0, 0, 13, 0, 1, 8, 14, 4, 6, 12, 0, 4, 4, 12, 4], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩]⟩⟩]

def entry20 : Sparse.Entry 8 := ⟨scheme20, [0], addr20⟩

theorem ok20 :
    LocalDoubleCut.Contraction.test grid4.rotate 4313 frames20 entry20
      (pool.extend plan 20) guard 20 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved20 : Star.Resolved 4 4313 (pool.extend plan 20) guard 20 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames20 entry20 (pool.extend plan 20) guard 20 ok20

def frames19 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![10, 14], ![[0, 1], [0, 1], [], [0, 1], [], [], [0, 1], [0], [1], [1], [0], [1], [0], [0], [1]], ⟨![4, 4, 13, 4, 1, 8, 10, 4, 2, 8, 0, 0, 4, 12, 0], ![⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![3, 10], ![[0], [0], [], [0], [], [], [0], [1], [0, 1], [0, 1], [1], [0, 1], [1], [1], [0, 1]], ⟨![0, 0, 13, 0, 1, 8, 14, 4, 6, 12, 0, 4, 4, 12, 4], ![⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![1, 8], ![[0], [0], [], [0], [], [], [0], [0, 1], [1], [1], [0, 1], [1], [0, 1], [0, 1], [1]], ⟨![0, 0, 13, 0, 1, 8, 14, 2, 0, 10, 6, 2, 2, 10, 2], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

def entry19 : Sparse.Entry 8 := ⟨scheme19, [0, 1], addr19⟩

theorem ok19 :
    LocalDoubleCut.Contraction.test grid4.rotate 4313 frames19 entry19
      (pool.extend plan 19) guard 19 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved19 : Star.Resolved 4 4313 (pool.extend plan 19) guard 19 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames19 entry19 (pool.extend plan 19) guard 19 ok19

def frames18 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 10], ![[0], [], [0], [], [0], [], [0], [0, 1], [1], [0, 1], [1], [0, 1], [1], [0, 1], [1]], ⟨![13, 0, 0, 0, 12, 8, 3, 9, 6, 1, 0, 9, 4, 1, 4], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![6, 8], ![[0], [], [0], [], [0], [], [0], [0, 1], [1], [0, 1], [1], [0, 1], [1], [0, 1], [1]], ⟨![14, 0, 3, 0, 15, 8, 0, 12, 0, 4, 6, 12, 2, 4, 2], ![⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩]⟩⟩]

def entry18 : Sparse.Entry 8 := ⟨scheme18, [0], addr18⟩

theorem ok18 :
    LocalDoubleCut.Contraction.test grid4.rotate 4313 frames18 entry18
      (pool.extend plan 18) guard 18 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved18 : Star.Resolved 4 4313 (pool.extend plan 18) guard 18 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames18 entry18 (pool.extend plan 18) guard 18 ok18

def frames17 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 10], ![[], [0], [0], [], [], [0], [0], [0, 1], [0, 1], [1], [1], [0, 1], [0, 1], [1], [1]], ⟨![0, 13, 0, 0, 1, 5, 3, 9, 11, 12, 0, 9, 9, 12, 4], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![1, 10], ![[], [0], [0], [], [], [0], [0], [0, 1], [0, 1], [1], [1], [0, 1], [0, 1], [1], [1]], ⟨![0, 0, 13, 0, 1, 8, 14, 4, 6, 12, 0, 4, 4, 12, 4], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![7, 10], ![[], [0, 1], [0, 1], [], [], [0, 1], [0, 1], [0], [0], [1], [1], [0], [0], [1], [1]], ⟨![0, 4, 9, 0, 1, 12, 10, 0, 2, 12, 0, 0, 0, 12, 4], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩]

def entry17 : Sparse.Entry 8 := ⟨scheme17, [0], addr17⟩

theorem ok17 :
    LocalDoubleCut.Contraction.test grid4.rotate 4313 frames17 entry17
      (pool.extend plan 17) guard 17 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved17 : Star.Resolved 4 4313 (pool.extend plan 17) guard 17 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames17 entry17 (pool.extend plan 17) guard 17 ok17

def frames16 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![4, 10], ![[], [], [], [0], [0], [0], [0], [1], [1], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1]], ⟨![0, 0, 13, 1, 0, 9, 15, 4, 6, 12, 0, 5, 5, 13, 5], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![3, 10], ![[], [], [], [0], [0], [0], [0], [1], [1], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1]], ⟨![0, 0, 13, 0, 1, 8, 14, 4, 6, 12, 0, 4, 4, 12, 4], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![5, 7], ![[], [], [], [0], [0], [0], [0], [1], [1], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1]], ⟨![0, 0, 13, 8, 9, 0, 6, 0, 2, 8, 4, 8, 8, 0, 8], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

def entry16 : Sparse.Entry 8 := ⟨scheme16, [0], addr16⟩

theorem ok16 :
    LocalDoubleCut.Contraction.test grid4.rotate 4313 frames16 entry16
      (pool.extend plan 16) guard 16 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved16 : Star.Resolved 4 4313 (pool.extend plan 16) guard 16 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames16 entry16 (pool.extend plan 16) guard 16 ok16

def frames15 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 2, 10], ![[0], [0, 1], [1], [2], [0, 2], [0, 1, 2], [1, 2], [1, 2], [0, 1, 2], [0, 2], [2], [1], [0, 1], [0], []], ⟨![0, 13, 0, 4, 5, 1, 7, 9, 11, 12, 0, 13, 13, 8, 0], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![4, 6, 10], ![[0, 2], [0, 1], [1, 2], [2], [0], [0, 1, 2], [1], [1], [0, 1, 2], [0], [2], [1, 2], [0, 1], [0, 2], []], ⟨![5, 15, 7, 4, 0, 3, 0, 14, 9, 9, 0, 10, 15, 13, 0], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

def entry15 : Sparse.Entry 4 := ⟨scheme15, [], addr15⟩

theorem ok15 :
    LocalDoubleCut.Contraction.test grid4.rotate 4313 frames15 entry15
      (pool.extend plan 15) guard 15 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved15 : Star.Resolved 4 4313 (pool.extend plan 15) guard 15 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames15 entry15 (pool.extend plan 15) guard 15 ok15

def frames14 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 8, 10], ![[0, 1, 2], [1, 2], [0], [0, 1], [2], [0, 2], [1], [0, 2], [1], [0, 1], [2], [1, 2], [0], [], [0, 1, 2]], ⟨![11, 6, 0, 15, 5, 1, 12, 9, 0, 7, 0, 6, 13, 8, 11], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

def entry14 : Sparse.Entry 4 := ⟨scheme14, [5], addr14⟩

theorem ok14 :
    LocalDoubleCut.Contraction.test grid4.rotate 4313 frames14 entry14
      (pool.extend plan 14) guard 14 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved14 : Star.Resolved 4 4313 (pool.extend plan 14) guard 14 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames14 entry14 (pool.extend plan 14) guard 14 ok14

def frames13 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 2, 10], ![[0], [0, 1], [1], [0, 1, 2], [1, 2], [2], [0, 2], [1, 2], [0, 1, 2], [0, 2], [2], [0], [], [1], [0, 1]], ⟨![0, 13, 0, 9, 8, 12, 10, 9, 11, 12, 0, 0, 0, 5, 13], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

def entry13 : Sparse.Entry 4 := ⟨scheme13, [5], addr13⟩

theorem ok13 :
    LocalDoubleCut.Contraction.test grid4.rotate 4313 frames13 entry13
      (pool.extend plan 13) guard 13 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved13 : Star.Resolved 4 4313 (pool.extend plan 13) guard 13 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames13 entry13 (pool.extend plan 13) guard 13 ok13

def frames12 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 2, 10], ![[0], [0, 1], [1], [1, 2], [0, 1, 2], [0, 2], [2], [1, 2], [0, 1, 2], [0, 2], [2], [], [0], [0, 1], [1]], ⟨![0, 13, 0, 9, 8, 12, 10, 9, 11, 12, 0, 0, 0, 5, 13], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![2, 4, 6], ![[0, 1, 2], [1, 2], [0], [0, 2], [1], [0, 1], [2], [0, 2], [1], [0, 1], [2], [], [0, 1, 2], [1, 2], [0]], ⟨![2, 15, 0, 3, 0, 4, 0, 3, 3, 4, 10, 0, 2, 7, 13], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

def entry12 : Sparse.Entry 4 := ⟨scheme12, [1], addr12⟩

theorem ok12 :
    LocalDoubleCut.Contraction.test grid4.rotate 4313 frames12 entry12
      (pool.extend plan 12) guard 12 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved12 : Star.Resolved 4 4313 (pool.extend plan 12) guard 12 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames12 entry12 (pool.extend plan 12) guard 12 ok12

def frames11 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 4, 14], ![[1, 2], [0, 1, 2], [0], [2], [1], [0, 1], [0, 2], [0], [0, 1, 2], [1, 2], [], [0, 2], [0, 1], [1], [2]], ⟨![1, 12, 0, 0, 0, 4, 3, 13, 14, 9, 4, 13, 12, 9, 0], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

def entry11 : Sparse.Entry 4 := ⟨scheme11, [0], addr11⟩

theorem ok11 :
    LocalDoubleCut.Contraction.test grid4.rotate 4313 frames11 entry11
      (pool.extend plan 11) guard 11 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved11 : Star.Resolved 4 4313 (pool.extend plan 11) guard 11 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames11 entry11 (pool.extend plan 11) guard 11 ok11

def frames10 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![1, 4, 10], ![[2], [0], [0, 2], [1, 2], [1], [0, 1, 2], [0, 1], [0], [0, 2], [], [2], [0, 1, 2], [0, 1], [1, 2], [1]], ⟨![4, 0, 9, 5, 0, 13, 15, 0, 6, 8, 0, 5, 1, 13, 1], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![2, 4, 6], ![[0, 1, 2], [1, 2], [0], [0, 2], [1], [0, 1], [2], [1, 2], [0], [], [0, 1, 2], [0, 1], [2], [0, 2], [1]], ⟨![2, 15, 0, 3, 0, 4, 0, 15, 15, 8, 6, 12, 14, 11, 1], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

def entry10 : Sparse.Entry 4 := ⟨scheme10, [1], addr10⟩

theorem ok10 :
    LocalDoubleCut.Contraction.test grid4.rotate 4313 frames10 entry10
      (pool.extend plan 10) guard 10 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved10 : Star.Resolved 4 4313 (pool.extend plan 10) guard 10 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames10 entry10 (pool.extend plan 10) guard 10 ok10

def frames9 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 4, 10], ![[0, 2], [2], [0], [0, 1, 2], [1], [0, 1], [1, 2], [0, 2], [], [0], [2], [1], [0, 1, 2], [1, 2], [0, 1]], ⟨![9, 4, 0, 8, 0, 4, 11, 9, 2, 5, 0, 1, 8, 13, 12], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![0, 1, 6], ![[0], [1], [0, 1], [0, 1, 2], [1, 2], [0, 2], [2], [0], [], [0, 1], [1], [1, 2], [0, 1, 2], [2], [0, 2]], ⟨![0, 0, 13, 14, 15, 6, 0, 0, 2, 8, 4, 14, 14, 6, 14], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

def entry9 : Sparse.Entry 4 := ⟨scheme9, [0], addr9⟩

theorem ok9 :
    LocalDoubleCut.Contraction.test grid4.rotate 4313 frames9 entry9
      (pool.extend plan 9) guard 9 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved9 : Star.Resolved 4 4313 (pool.extend plan 9) guard 9 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames9 entry9 (pool.extend plan 9) guard 9 ok9

def frames8 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 4, 14], ![[0, 1, 2], [1, 2], [0], [0, 2], [1], [0, 1], [2], [], [0, 1, 2], [1, 2], [0], [0, 2], [1], [0, 1], [2]], ⟨![12, 1, 0, 13, 0, 4, 14, 0, 14, 9, 9, 13, 1, 4, 0], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

def entry8 : Sparse.Entry 4 := ⟨scheme8, [4], addr8⟩

theorem ok8 :
    LocalDoubleCut.Contraction.test grid4.rotate 4313 frames8 entry8
      (pool.extend plan 8) guard 8 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved8 : Star.Resolved 4 4313 (pool.extend plan 8) guard 8 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames8 entry8 (pool.extend plan 8) guard 8 ok8

def frames7 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 2, 10], ![[0], [0, 1], [1], [1], [0, 1], [0], [], [1, 2], [0, 1, 2], [0, 2], [2], [2], [0, 2], [0, 1, 2], [1, 2]], ⟨![0, 13, 0, 13, 12, 8, 14, 9, 11, 12, 0, 4, 4, 1, 9], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![2, 4, 8], ![[0, 1], [1], [0], [0], [1], [0, 1], [], [0, 1, 2], [2], [0, 2], [1, 2], [1, 2], [0, 2], [2], [0, 1, 2]], ⟨![12, 1, 0, 13, 0, 4, 14, 14, 0, 7, 7, 3, 15, 10, 14], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

def entry7 : Sparse.Entry 4 := ⟨scheme7, [], addr7⟩

theorem ok7 :
    LocalDoubleCut.Contraction.test grid4.rotate 4313 frames7 entry7
      (pool.extend plan 7) guard 7 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true


end Levine.ChartWalshPrice.SignedPivot4_4313
