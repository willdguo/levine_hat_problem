import Levine.ChartWalshData.SignedPivot4_5158Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_5158

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem resolved21 : Star.Resolved 4 5158 (pool.extend plan 21) guard 21 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames21 entry21 (pool.extend plan 21) guard 21 ok21

def frames20 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![5, 11], ![[0], [0], [], [], [0], [0], [], [1], [0, 1], [0, 1], [1], [1], [0, 1], [0, 1], [1]], ⟨![8, 8, 15, 0, 9, 0, 10, 4, 14, 12, 0, 0, 12, 4, 12], ![⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩]⟩⟩]

def entry20 : Sparse.Entry 8 := ⟨scheme20, [0], addr20⟩

theorem ok20 :
    LocalDoubleCut.Contraction.test grid4.rotate 5158 frames20 entry20
      (pool.extend plan 20) guard 20 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved20 : Star.Resolved 4 5158 (pool.extend plan 20) guard 20 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames20 entry20 (pool.extend plan 20) guard 20 ok20

def frames19 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![6, 11], ![[0], [0], [], [0], [], [], [0], [0, 1], [1], [1], [0, 1], [1], [0, 1], [0, 1], [1]], ⟨![10, 10, 15, 10, 1, 8, 0, 14, 6, 4, 10, 0, 14, 6, 12], ![⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![0, 8], ![[0], [0], [], [0], [], [], [0], [0, 1], [1], [1], [0, 1], [1], [0, 1], [0, 1], [1]], ⟨![0, 0, 15, 0, 1, 8, 10, 2, 0, 2, 6, 6, 2, 10, 10], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

def entry19 : Sparse.Entry 8 := ⟨scheme19, [0], addr19⟩

theorem ok19 :
    LocalDoubleCut.Contraction.test grid4.rotate 5158 frames19 entry19
      (pool.extend plan 19) guard 19 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved19 : Star.Resolved 4 5158 (pool.extend plan 19) guard 19 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames19 entry19 (pool.extend plan 19) guard 19 ok19

def frames18 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![10, 11], ![[0, 1], [], [0, 1], [], [0, 1], [], [0, 1], [1], [0], [1], [0], [1], [0], [1], [0]], ⟨![0, 0, 15, 0, 1, 8, 10, 4, 6, 4, 0, 0, 4, 12, 12], ![⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![0, 8], ![[0], [], [0], [], [0], [], [0], [0, 1], [1], [0, 1], [1], [0, 1], [1], [0, 1], [1]], ⟨![0, 0, 15, 0, 1, 8, 10, 2, 0, 2, 6, 6, 2, 10, 10], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

def entry18 : Sparse.Entry 8 := ⟨scheme18, [0], addr18⟩

theorem ok18 :
    LocalDoubleCut.Contraction.test grid4.rotate 5158 frames18 entry18
      (pool.extend plan 18) guard 18 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved18 : Star.Resolved 4 5158 (pool.extend plan 18) guard 18 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames18 entry18 (pool.extend plan 18) guard 18 ok18

def frames17 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![5, 11], ![[], [0], [0], [], [], [0], [0], [1], [1], [0, 1], [0, 1], [1], [1], [0, 1], [0, 1]], ⟨![0, 8, 7, 0, 1, 0, 2, 4, 6, 12, 8, 0, 4, 4, 4], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

def entry17 : Sparse.Entry 8 := ⟨scheme17, [0], addr17⟩

theorem ok17 :
    LocalDoubleCut.Contraction.test grid4.rotate 5158 frames17 entry17
      (pool.extend plan 17) guard 17 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved17 : Star.Resolved 4 5158 (pool.extend plan 17) guard 17 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames17 entry17 (pool.extend plan 17) guard 17 ok17

def frames16 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![5, 11], ![[], [], [], [0], [0], [0], [0], [0, 1], [0, 1], [0, 1], [0, 1], [1], [1], [1], [1]], ⟨![0, 0, 15, 8, 9, 0, 2, 12, 14, 12, 8, 0, 4, 12, 12], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

def entry16 : Sparse.Entry 8 := ⟨scheme16, [0], addr16⟩

theorem ok16 :
    LocalDoubleCut.Contraction.test grid4.rotate 5158 frames16 entry16
      (pool.extend plan 16) guard 16 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved16 : Star.Resolved 4 5158 (pool.extend plan 16) guard 16 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames16 entry16 (pool.extend plan 16) guard 16 ok16

def frames15 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![3, 4, 8], ![[0, 1], [0, 2], [1, 2], [0], [1], [2], [0, 1, 2], [0, 1, 2], [2], [1], [0], [1, 2], [0, 2], [0, 1], []], ⟨![1, 2, 12, 0, 0, 10, 9, 3, 0, 1, 4, 7, 2, 9, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![0, 4, 8], ![[0], [0, 1, 2], [1, 2], [0, 1], [1], [2], [0, 2], [0, 2], [2], [1], [0, 1], [1, 2], [0, 1, 2], [0], []], ⟨![0, 3, 12, 1, 0, 10, 8, 2, 0, 1, 5, 7, 3, 8, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

def entry15 : Sparse.Entry 4 := ⟨scheme15, [0], addr15⟩

theorem ok15 :
    LocalDoubleCut.Contraction.test grid4.rotate 5158 frames15 entry15
      (pool.extend plan 15) guard 15 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved15 : Star.Resolved 4 5158 (pool.extend plan 15) guard 15 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames15 entry15 (pool.extend plan 15) guard 15 ok15

def frames14 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 3, 4], ![[1, 2], [0, 1, 2], [0], [1], [2], [0, 2], [0, 1], [0, 2], [0, 1], [1], [2], [0, 1, 2], [0], [], [1, 2]], ⟨![1, 14, 0, 0, 0, 6, 5, 14, 13, 0, 5, 10, 15, 8, 9], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![1, 4, 5], ![[0, 1, 2], [0], [1, 2], [0, 2], [1], [2], [0, 1], [2], [0, 1], [0, 2], [1], [0], [1, 2], [], [0, 1, 2]], ⟨![9, 0, 6, 8, 0, 0, 11, 8, 3, 8, 5, 4, 9, 8, 1], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

def entry14 : Sparse.Entry 4 := ⟨scheme14, [0], addr14⟩

theorem ok14 :
    LocalDoubleCut.Contraction.test grid4.rotate 5158 frames14 entry14
      (pool.extend plan 14) guard 14 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved14 : Star.Resolved 4 5158 (pool.extend plan 14) guard 14 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames14 entry14 (pool.extend plan 14) guard 14 ok14

def frames13 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 3, 4], ![[1, 2], [0, 1, 2], [0], [1], [2], [0, 2], [0, 1], [2], [1], [0, 1], [0, 2], [1, 2], [], [0], [0, 1, 2]], ⟨![1, 14, 0, 0, 0, 6, 5, 1, 2, 15, 10, 5, 0, 7, 6], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

def entry13 : Sparse.Entry 4 := ⟨scheme13, [2], addr13⟩

theorem ok13 :
    LocalDoubleCut.Contraction.test grid4.rotate 5158 frames13 entry13
      (pool.extend plan 13) guard 13 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved13 : Star.Resolved 4 5158 (pool.extend plan 13) guard 13 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames13 entry13 (pool.extend plan 13) guard 13 ok13

def frames12 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 2, 4], ![[0], [0, 1], [1], [0, 2], [2], [1, 2], [0, 1, 2], [0, 2], [2], [1, 2], [0, 1, 2], [], [0], [0, 1], [1]], ⟨![0, 15, 0, 1, 0, 6, 4, 1, 3, 14, 10, 4, 0, 7, 7], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

def entry12 : Sparse.Entry 4 := ⟨scheme12, [0], addr12⟩

theorem ok12 :
    LocalDoubleCut.Contraction.test grid4.rotate 5158 frames12 entry12
      (pool.extend plan 12) guard 12 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved12 : Star.Resolved 4 5158 (pool.extend plan 12) guard 12 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames12 entry12 (pool.extend plan 12) guard 12 ok12

def frames11 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 3, 4], ![[1, 2], [0, 1, 2], [0], [1], [2], [0, 2], [0, 1], [0], [0, 1, 2], [1, 2], [], [0, 1], [0, 2], [2], [1]], ⟨![1, 14, 0, 0, 0, 6, 5, 15, 12, 1, 4, 11, 14, 9, 8], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

def entry11 : Sparse.Entry 4 := ⟨scheme11, [2], addr11⟩

theorem ok11 :
    LocalDoubleCut.Contraction.test grid4.rotate 5158 frames11 entry11
      (pool.extend plan 11) guard 11 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved11 : Star.Resolved 4 5158 (pool.extend plan 11) guard 11 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames11 entry11 (pool.extend plan 11) guard 11 ok11

def frames10 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 3, 4], ![[1, 2], [0, 1, 2], [0], [1], [2], [0, 2], [0, 1], [0, 1, 2], [0], [], [1, 2], [0, 2], [0, 1], [1], [2]], ⟨![1, 14, 0, 0, 0, 6, 5, 14, 13, 0, 5, 10, 15, 8, 9], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

def entry10 : Sparse.Entry 4 := ⟨scheme10, [2], addr10⟩

theorem ok10 :
    LocalDoubleCut.Contraction.test grid4.rotate 5158 frames10 entry10
      (pool.extend plan 10) guard 10 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved10 : Star.Resolved 4 5158 (pool.extend plan 10) guard 10 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames10 entry10 (pool.extend plan 10) guard 10 ok10

def frames9 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 3, 4], ![[1, 2], [0, 1, 2], [0], [1], [2], [0, 2], [0, 1], [1, 2], [], [0], [0, 1, 2], [2], [1], [0, 1], [0, 2]], ⟨![1, 14, 0, 0, 0, 6, 5, 1, 2, 15, 10, 5, 0, 7, 6], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![0, 1, 4], ![[0], [1], [0, 1], [0, 2], [2], [0, 1, 2], [1, 2], [0], [], [0, 1], [1], [2], [0, 2], [1, 2], [0, 1, 2]], ⟨![0, 0, 15, 1, 0, 9, 11, 0, 2, 0, 4, 5, 1, 9, 9], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

def entry9 : Sparse.Entry 4 := ⟨scheme9, [1], addr9⟩

theorem ok9 :
    LocalDoubleCut.Contraction.test grid4.rotate 5158 frames9 entry9
      (pool.extend plan 9) guard 9 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved9 : Star.Resolved 4 5158 (pool.extend plan 9) guard 9 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames9 entry9 (pool.extend plan 9) guard 9 ok9

def frames8 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 3, 4], ![[1, 2], [0, 1, 2], [0], [1], [2], [0, 2], [0, 1], [], [1, 2], [0, 1, 2], [0], [1], [2], [0, 2], [0, 1]], ⟨![1, 14, 0, 0, 0, 6, 5, 0, 3, 14, 11, 4, 1, 6, 7], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![1, 2, 11], ![[0, 1], [0], [1], [2], [0, 1, 2], [0, 2], [1, 2], [], [0, 1], [0], [1], [2], [0, 1, 2], [0, 2], [1, 2]], ⟨![15, 0, 0, 4, 10, 12, 1, 0, 13, 0, 11, 0, 11, 12, 3], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![0, 2, 5], ![[0], [0, 1], [1], [0, 1, 2], [1, 2], [2], [0, 2], [], [0], [0, 1], [1], [0, 1, 2], [1, 2], [2], [0, 2]], ⟨![0, 15, 0, 7, 6, 0, 2, 0, 2, 15, 11, 3, 7, 0, 0], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

def entry8 : Sparse.Entry 4 := ⟨scheme8, [1], addr8⟩

theorem ok8 :
    LocalDoubleCut.Contraction.test grid4.rotate 5158 frames8 entry8
      (pool.extend plan 8) guard 8 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved8 : Star.Resolved 4 5158 (pool.extend plan 8) guard 8 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames8 entry8 (pool.extend plan 8) guard 8 ok8

def frames7 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![3, 4, 8], ![[0, 1], [1], [0], [0], [1], [0, 1], [], [0, 1, 2], [2], [0, 2], [1, 2], [1, 2], [0, 2], [2], [0, 1, 2]], ⟨![1, 1, 15, 0, 0, 9, 10, 3, 0, 2, 7, 7, 2, 10, 11], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![0, 1, 10], ![[0], [1], [0, 1], [0, 1], [1], [0], [], [0, 1, 2], [1, 2], [0, 2], [2], [2], [0, 2], [1, 2], [0, 1, 2]], ⟨![0, 0, 15, 0, 1, 8, 10, 4, 6, 4, 0, 0, 4, 12, 12], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

def entry7 : Sparse.Entry 4 := ⟨scheme7, [0], addr7⟩

theorem ok7 :
    LocalDoubleCut.Contraction.test grid4.rotate 5158 frames7 entry7
      (pool.extend plan 7) guard 7 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved7 : Star.Resolved 4 5158 (pool.extend plan 7) guard 7 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames7 entry7 (pool.extend plan 7) guard 7 ok7

def frames6 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 3, 8], ![[0, 1], [1], [0], [1], [0], [], [0, 1], [0, 1, 2], [2], [0, 2], [1, 2], [0, 2], [1, 2], [0, 1, 2], [2]], ⟨![15, 0, 0, 0, 14, 8, 5, 13, 0, 13, 6, 9, 2, 5, 10], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![0, 4, 8], ![[0], [0, 1], [1], [0, 1], [1], [], [0], [0, 2], [2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2], [0, 2], [2]], ⟨![0, 1, 14, 1, 0, 8, 10, 2, 0, 3, 7, 7, 3, 10, 10], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

def entry6 : Sparse.Entry 4 := ⟨scheme6, [1], addr6⟩

theorem ok6 :
    LocalDoubleCut.Contraction.test grid4.rotate 5158 frames6 entry6
      (pool.extend plan 6) guard 6 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved6 : Star.Resolved 4 5158 (pool.extend plan 6) guard 6 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames6 entry6 (pool.extend plan 6) guard 6 ok6

def frames5 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 3, 8], ![[1], [0, 1], [0], [1], [], [0], [0, 1], [1, 2], [2], [0, 2], [0, 1, 2], [2], [1, 2], [0, 1, 2], [0, 2]], ⟨![0, 15, 0, 0, 1, 7, 5, 2, 0, 13, 9, 6, 2, 5, 5], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

def entry5 : Sparse.Entry 4 := ⟨scheme5, [2], addr5⟩

theorem ok5 :
    LocalDoubleCut.Contraction.test grid4.rotate 5158 frames5 entry5
      (pool.extend plan 5) guard 5 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved5 : Star.Resolved 4 5158 (pool.extend plan 5) guard 5 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames5 entry5 (pool.extend plan 5) guard 5 ok5

def frames4 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![1, 6, 10], ![[0, 1], [0], [1], [], [0, 1], [0], [1], [1, 2], [0, 2], [0, 1, 2], [2], [1, 2], [0, 2], [0, 1, 2], [2]], ⟨![10, 0, 5, 0, 11, 8, 0, 14, 6, 14, 0, 10, 4, 6, 12], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

def entry4 : Sparse.Entry 4 := ⟨scheme4, [3], addr4⟩

theorem ok4 :
    LocalDoubleCut.Contraction.test grid4.rotate 5158 frames4 entry4
      (pool.extend plan 4) guard 4 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved4 : Star.Resolved 4 5158 (pool.extend plan 4) guard 4 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames4 entry4 (pool.extend plan 4) guard 4 ok4

def frames3 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![3, 4, 8], ![[0, 1], [0, 1], [], [0], [1], [1], [0], [0, 1, 2], [2], [2], [0, 1, 2], [1, 2], [0, 2], [0, 2], [1, 2]], ⟨![1, 1, 15, 0, 0, 9, 10, 3, 0, 2, 7, 7, 2, 10, 11], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

def entry3 : Sparse.Entry 4 := ⟨scheme3, [2], addr3⟩

theorem ok3 :
    LocalDoubleCut.Contraction.test grid4.rotate 5158 frames3 entry3
      (pool.extend plan 3) guard 3 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved3 : Star.Resolved 4 5158 (pool.extend plan 3) guard 3 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames3 entry3 (pool.extend plan 3) guard 3 ok3

def frames2 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 3, 8], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [0, 2], [2], [0, 2], [2], [0, 1, 2], [1, 2], [0, 1, 2], [1, 2]], ⟨![15, 0, 0, 0, 14, 8, 5, 13, 0, 13, 6, 9, 2, 5, 10], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

def entry2 : Sparse.Entry 4 := ⟨scheme2, [3], addr2⟩

theorem ok2 :
    LocalDoubleCut.Contraction.test grid4.rotate 5158 frames2 entry2
      (pool.extend plan 2) guard 2 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved2 : Star.Resolved 4 5158 (pool.extend plan 2) guard 2 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames2 entry2 (pool.extend plan 2) guard 2 ok2

def frames1 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 3, 8], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], ⟨![0, 15, 0, 0, 1, 7, 5, 2, 0, 13, 9, 6, 2, 5, 5], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![1, 4, 10], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [0, 2], [0, 2], [2], [2], [0, 1, 2], [0, 1, 2], [1, 2], [1, 2]], ⟨![0, 0, 15, 1, 0, 9, 11, 4, 6, 4, 0, 1, 5, 13, 13], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

def entry1 : Sparse.Entry 4 := ⟨scheme1, [2], addr1⟩

theorem ok1 :
    LocalDoubleCut.Contraction.test grid4.rotate 5158 frames1 entry1
      (pool.extend plan 1) guard 1 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved1 : Star.Resolved 4 5158 (pool.extend plan 1) guard 1 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames1 entry1 (pool.extend plan 1) guard 1 ok1

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [2], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [3], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [2], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [3], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [2], addr5⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [1], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [0], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [1], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [1], addr9⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [2], addr10⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [2], addr11⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [0], addr12⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [2], addr13⟩⟩
  | 14 => ⟨4, some ⟨scheme14, [0], addr14⟩⟩
  | 15 => ⟨4, some ⟨scheme15, [0], addr15⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [0], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [0], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [0], addr20⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [0], addr21⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [0], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [0], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [0], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [0], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [0], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [0], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [0], addr28⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [0, 1], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [1, 2], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [2], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [0], addr32⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [0], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [0], addr34⟩⟩
  | 35 => ⟨8, some ⟨scheme35, [0], addr35⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [1], addr36⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [0], addr37⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [0], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [0], addr39⟩⟩
  | 40 => ⟨8, some ⟨scheme40, [0], addr40⟩⟩
  | 41 => ⟨8, some ⟨scheme41, [0], addr41⟩⟩
  | 42 => ⟨8, some ⟨scheme42, [0, 1, 2], addr42⟩⟩
  | 43 => ⟨8, some ⟨scheme43, [0], addr43⟩⟩
  | 44 => ⟨8, some ⟨scheme44, [0], addr44⟩⟩
  | 45 => ⟨8, some ⟨scheme45, [0], addr45⟩⟩
  | 46 => ⟨8, some ⟨scheme46, [0], addr46⟩⟩
  | 47 => ⟨8, some ⟨scheme47, [0], addr47⟩⟩
  | 48 => ⟨8, some ⟨scheme48, [2], addr48⟩⟩
  | 49 => ⟨8, some ⟨scheme49, [0], addr49⟩⟩
  | 50 => ⟨8, some ⟨scheme50, [0], addr50⟩⟩
  | _ => ⟨0, none⟩


end Levine.ChartWalshPrice.SignedPivot4_5158
