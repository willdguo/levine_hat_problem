import Levine.ChartWalshData.SignedPivot4_5844Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_5844

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem resolved19 : Star.Resolved 4 5844 (pool.extend plan 19) guard 19 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames19 entry19 (pool.extend plan 19) guard 19 ok19

def frames18 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![0, 12], ![[0], [], [0], [], [0], [], [0], [0, 1], [1], [0, 1], [1], [0, 1], [1], [0, 1], [1]], ⟨![0, 0, 7, 0, 13, 1, 10, 4, 6, 4, 8, 4, 0, 4, 12], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

def entry18 : Sparse.Entry 8 := ⟨scheme18, [0], addr18⟩

theorem ok18 :
    LocalDoubleCut.Contraction.test grid4.rotate 5844 frames18 entry18
      (pool.extend plan 18) guard 18 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved18 : Star.Resolved 4 5844 (pool.extend plan 18) guard 18 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames18 entry18 (pool.extend plan 18) guard 18 ok18

def frames17 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 10], ![[], [0], [0], [], [], [0], [0], [0, 1], [0, 1], [1], [1], [0, 1], [0, 1], [1], [1]], ⟨![0, 7, 0, 0, 13, 6, 13, 11, 9, 12, 0, 11, 15, 12, 4], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩]

def entry17 : Sparse.Entry 8 := ⟨scheme17, [0], addr17⟩

theorem ok17 :
    LocalDoubleCut.Contraction.test grid4.rotate 5844 frames17 entry17
      (pool.extend plan 17) guard 17 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved17 : Star.Resolved 4 5844 (pool.extend plan 17) guard 17 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames17 entry17 (pool.extend plan 17) guard 17 ok17

def frames16 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![5, 10], ![[], [], [], [0], [0], [0], [0], [1], [1], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1]], ⟨![0, 0, 7, 1, 12, 0, 11, 12, 14, 12, 0, 13, 9, 13, 5], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩]

def entry16 : Sparse.Entry 8 := ⟨scheme16, [0], addr16⟩

theorem ok16 :
    LocalDoubleCut.Contraction.test grid4.rotate 5844 frames16 entry16
      (pool.extend plan 16) guard 16 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved16 : Star.Resolved 4 5844 (pool.extend plan 16) guard 16 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames16 entry16 (pool.extend plan 16) guard 16 ok16

def frames14 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![1, 2, 7], ![[0, 1], [0], [1], [0, 2], [1, 2], [2], [0, 1, 2], [2], [0, 1, 2], [0, 2], [1, 2], [0], [1], [], [0, 1]], ⟨![7, 0, 0, 0, 10, 1, 13, 0, 5, 0, 11, 0, 3, 0, 15], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![1, 3, 12], ![[0, 2], [0], [2], [1], [0, 1, 2], [0, 1], [1, 2], [0, 1], [1, 2], [1], [0, 1, 2], [0], [2], [], [0, 2]], ⟨![4, 0, 3, 0, 9, 1, 14, 0, 6, 0, 8, 0, 0, 0, 12], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![2, 3, 7], ![[0, 1, 2], [1, 2], [0], [1], [0, 2], [2], [0, 1], [2], [0, 1], [1], [0, 2], [1, 2], [0], [], [0, 1, 2]], ⟨![7, 0, 0, 0, 10, 1, 13, 0, 5, 0, 11, 0, 3, 0, 15], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

def entry14 : Sparse.Entry 4 := ⟨scheme14, [3], addr14⟩

theorem ok14 :
    LocalDoubleCut.Contraction.test grid4.rotate 5844 frames14 entry14
      (pool.extend plan 14) guard 14 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved14 : Star.Resolved 4 5844 (pool.extend plan 14) guard 14 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames14 entry14 (pool.extend plan 14) guard 14 ok14

def frames13 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![1, 2, 7], ![[0, 1], [0], [1], [0, 1, 2], [2], [1, 2], [0, 2], [2], [0, 1, 2], [0, 2], [1, 2], [0, 1], [], [1], [0]], ⟨![7, 0, 0, 7, 13, 6, 10, 0, 5, 0, 11, 7, 4, 7, 8], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![1, 5, 11], ![[2], [0], [0, 2], [0, 1], [0, 1, 2], [1], [1, 2], [0, 1, 2], [0, 1], [1, 2], [1], [2], [], [0, 2], [0]], ⟨![0, 0, 7, 1, 12, 0, 11, 1, 3, 1, 13, 0, 4, 0, 8], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![2, 3, 7], ![[1, 2], [0, 1, 2], [0], [1], [2], [0, 2], [0, 1], [2], [1], [0, 1], [0, 2], [1, 2], [], [0], [0, 1, 2]], ⟨![0, 7, 0, 0, 13, 6, 13, 0, 2, 7, 11, 0, 4, 7, 15], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

def entry13 : Sparse.Entry 4 := ⟨scheme13, [], addr13⟩

theorem ok13 :
    LocalDoubleCut.Contraction.test grid4.rotate 5844 frames13 entry13
      (pool.extend plan 13) guard 13 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved13 : Star.Resolved 4 5844 (pool.extend plan 13) guard 13 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames13 entry13 (pool.extend plan 13) guard 13 ok13

def frames11 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![1, 2, 12], ![[0, 1], [0], [1], [0, 2], [1, 2], [2], [0, 1, 2], [1], [0], [0, 1], [], [0, 1, 2], [2], [1, 2], [0, 2]], ⟨![7, 0, 0, 4, 14, 5, 9, 7, 2, 7, 12, 3, 0, 3, 12], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![0, 3, 7], ![[0], [0, 2], [2], [1], [0, 1], [0, 1, 2], [1, 2], [2], [0, 2], [0], [], [1, 2], [0, 1, 2], [0, 1], [1]], ⟨![0, 0, 7, 0, 13, 1, 10, 0, 2, 0, 12, 0, 4, 0, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

def entry11 : Sparse.Entry 4 := ⟨scheme11, [0], addr11⟩

theorem ok11 :
    LocalDoubleCut.Contraction.test grid4.rotate 5844 frames11 entry11
      (pool.extend plan 11) guard 11 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved11 : Star.Resolved 4 5844 (pool.extend plan 11) guard 11 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames11 entry11 (pool.extend plan 11) guard 11 ok11

def frames8 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![1, 2, 12], ![[0, 1], [0], [1], [0, 1, 2], [2], [1, 2], [0, 2], [], [0, 1], [0], [1], [0, 1, 2], [2], [1, 2], [0, 2]], ⟨![7, 0, 0, 3, 9, 2, 14, 0, 5, 0, 11, 3, 0, 3, 12], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![2, 3, 12], ![[1, 2], [0, 1, 2], [0], [1], [2], [0, 2], [0, 1], [], [1, 2], [0, 1, 2], [0], [1], [2], [0, 2], [0, 1]], ⟨![4, 3, 0, 0, 9, 2, 13, 0, 6, 3, 11, 0, 0, 3, 15], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

def entry8 : Sparse.Entry 4 := ⟨scheme8, [0], addr8⟩

theorem ok8 :
    LocalDoubleCut.Contraction.test grid4.rotate 5844 frames8 entry8
      (pool.extend plan 8) guard 8 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved8 : Star.Resolved 4 5844 (pool.extend plan 8) guard 8 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames8 entry8 (pool.extend plan 8) guard 8 ok8

def frames6 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![1, 2, 7], ![[0, 1], [0], [1], [0], [1], [], [0, 1], [2], [0, 1, 2], [0, 2], [1, 2], [0, 2], [1, 2], [2], [0, 1, 2]], ⟨![7, 0, 0, 0, 10, 1, 13, 0, 5, 0, 11, 0, 3, 0, 15], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![2, 3, 7], ![[0, 1], [1], [0], [1], [0], [], [0, 1], [2], [0, 1, 2], [1, 2], [0, 2], [1, 2], [0, 2], [2], [0, 1, 2]], ⟨![7, 0, 0, 0, 10, 1, 13, 0, 5, 0, 11, 0, 3, 0, 15], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

def entry6 : Sparse.Entry 4 := ⟨scheme6, [0], addr6⟩

theorem ok6 :
    LocalDoubleCut.Contraction.test grid4.rotate 5844 frames6 entry6
      (pool.extend plan 6) guard 6 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved6 : Star.Resolved 4 5844 (pool.extend plan 6) guard 6 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames6 entry6 (pool.extend plan 6) guard 6 ok6

def frames5 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![1, 2, 10], ![[0, 1], [0], [1], [0, 1], [], [1], [0], [1, 2], [0, 2], [0, 1, 2], [2], [0, 2], [1, 2], [2], [0, 1, 2]], ⟨![7, 0, 0, 7, 13, 6, 10, 11, 14, 11, 0, 12, 15, 12, 3], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![2, 3, 7], ![[1], [0, 1], [0], [1], [], [0], [0, 1], [2], [1, 2], [0, 1, 2], [0, 2], [1, 2], [2], [0, 2], [0, 1, 2]], ⟨![0, 7, 0, 0, 13, 6, 13, 0, 2, 7, 11, 0, 4, 7, 15], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

def entry5 : Sparse.Entry 4 := ⟨scheme5, [0], addr5⟩

theorem ok5 :
    LocalDoubleCut.Contraction.test grid4.rotate 5844 frames5 entry5
      (pool.extend plan 5) guard 5 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved5 : Star.Resolved 4 5844 (pool.extend plan 5) guard 5 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames5 entry5 (pool.extend plan 5) guard 5 ok5

def frames3 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![1, 5, 7], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [2], [0, 2], [0, 2], [2], [0, 1, 2], [1, 2], [1, 2], [0, 1, 2]], ⟨![0, 0, 7, 1, 12, 0, 11, 0, 2, 0, 12, 1, 5, 1, 9], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![0, 3, 7], ![[0], [0], [], [1], [0, 1], [0, 1], [1], [2], [0, 2], [0, 2], [2], [1, 2], [0, 1, 2], [0, 1, 2], [1, 2]], ⟨![0, 0, 7, 0, 13, 1, 10, 0, 2, 0, 12, 0, 4, 0, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

def entry3 : Sparse.Entry 4 := ⟨scheme3, [0], addr3⟩

theorem ok3 :
    LocalDoubleCut.Contraction.test grid4.rotate 5844 frames3 entry3
      (pool.extend plan 3) guard 3 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved3 : Star.Resolved 4 5844 (pool.extend plan 3) guard 3 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames3 entry3 (pool.extend plan 3) guard 3 ok3

def frames2 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 7, 12], ![[0], [], [0], [0, 1, 2], [1, 2], [0, 1, 2], [1, 2], [1], [0, 1], [1], [0, 1], [0, 2], [2], [0, 2], [2]], ⟨![7, 0, 0, 3, 9, 2, 14, 0, 5, 0, 11, 3, 0, 3, 12], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

def entry2 : Sparse.Entry 4 := ⟨scheme2, [0], addr2⟩

theorem ok2 :
    LocalDoubleCut.Contraction.test grid4.rotate 5844 frames2 entry2
      (pool.extend plan 2) guard 2 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved2 : Star.Resolved 4 5844 (pool.extend plan 2) guard 2 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames2 entry2 (pool.extend plan 2) guard 2 ok2

def frames1 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 7, 12], ![[], [0], [0], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2]], ⟨![0, 7, 0, 4, 9, 2, 9, 0, 2, 7, 11, 4, 0, 3, 11], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

def entry1 : Sparse.Entry 4 := ⟨scheme1, [6], addr1⟩

theorem ok1 :
    LocalDoubleCut.Contraction.test grid4.rotate 5844 frames1 entry1
      (pool.extend plan 1) guard 1 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved1 : Star.Resolved 4 5844 (pool.extend plan 1) guard 1 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames1 entry1 (pool.extend plan 1) guard 1 ok1

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [6], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [0], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [0], addr3⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [0], addr5⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [0], addr6⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [0], addr8⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [0], addr11⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [], addr13⟩⟩
  | 14 => ⟨4, some ⟨scheme14, [3], addr14⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [0], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [0], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0], addr19⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [0], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [0], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [0], addr24⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [0], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [0], addr27⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [0], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [0], addr34⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [0], addr36⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [1, 0], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [1, 2], addr39⟩⟩
  | 40 => ⟨8, some ⟨scheme40, [1, 2, 3], addr40⟩⟩
  | 41 => ⟨8, some ⟨scheme41, [0, 3], addr41⟩⟩
  | 43 => ⟨8, some ⟨scheme43, [1, 2, 4, 5], addr43⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x10000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 3, 0, 1, 0, 3, 0], [(7, 6), (7, 0), (5, 6), (5, 0), (2, 1), (1, 2), (1, 0), (2, 1)]⟩
theorem descent0_ok : descent0.valid 5844 = true := by kernel_check_true

def descent1 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[3, 1, 2, 3, 1, 0, 3, 0, 1, 2, 3, 1, 3], [(5, 6), (5, 0), (3, 2), (3, 1), (3, 0)]⟩
theorem descent1_ok : descent1.valid 5844 = true := by kernel_check_true

def descent2 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 0], [(7, 6), (7, 0), (3, 2), (3, 1), (3, 0), (2, 1), (1, 2), (1, 0), (2, 1)]⟩
theorem descent2_ok : descent2.valid 5844 = true := by kernel_check_true

theorem finished : Star.Tail (fun p =>
    (Star.test grid4.rotate plan pool guard hints bank p = true ∨
      Star.Resolved 4 5844 (pool.extend plan p) guard p) ∨ Star.Redirect 4 5844 (pool.extend plan p) p) 0 :=
    (Star.Tail.step (a:=0) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=1) (by decide) (Or.inl (Or.inr resolved1))
      (Star.Tail.step (a:=2) (by decide) (Or.inl (Or.inr resolved2))
      (Star.Tail.step (a:=3) (by decide) (Or.inl (Or.inr resolved3))
      (Star.Tail.step (a:=4) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=5) (by decide) (Or.inl (Or.inr resolved5))
      (Star.Tail.step (a:=6) (by decide) (Or.inl (Or.inr resolved6))
      (Star.Tail.step (a:=7) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=8) (by decide) (Or.inl (Or.inr resolved8))
      (Star.Tail.step (a:=9) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=10) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=11) (by decide) (Or.inl (Or.inr resolved11))
      (Star.Tail.step (a:=12) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=13) (by decide) (Or.inl (Or.inr resolved13))
      (Star.Tail.step (a:=14) (by decide) (Or.inl (Or.inr resolved14))
      (Star.Tail.step (a:=15) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=16) (by decide) (Or.inl (Or.inr resolved16))
      (Star.Tail.step (a:=17) (by decide) (Or.inl (Or.inr resolved17))
      (Star.Tail.step (a:=18) (by decide) (Or.inl (Or.inr resolved18))
      (Star.Tail.step (a:=19) (by decide) (Or.inl (Or.inr resolved19))
      (Star.Tail.step (a:=20) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=21) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=22) (by decide) (Or.inl (Or.inr resolved22))
      (Star.Tail.step (a:=23) (by decide) (Or.inl (Or.inr resolved23))
      (Star.Tail.step (a:=24) (by decide) (Or.inl (Or.inr resolved24))
      (Star.Tail.step (a:=25) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=26) (by decide) (Or.inl (Or.inr resolved26))
      (Star.Tail.step (a:=27) (by decide) (Or.inl (Or.inr resolved27))
      (Star.Tail.step (a:=28) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=29) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=30) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=31) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=32) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=33) (by decide) (Or.inl (Or.inr resolved33))
      (Star.Tail.step (a:=34) (by decide) (Or.inl (Or.inr resolved34))
      (Star.Tail.step (a:=35) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=36) (by decide) (Or.inl (Or.inr resolved36))
      (Star.Tail.step (a:=37) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=38) (by decide) (Or.inl (Or.inr resolved38))
      (Star.Tail.step (a:=39) (by decide) (Or.inl (Or.inr resolved39))
      (Star.Tail.step (a:=40) (by decide) (Or.inl (Or.inr resolved40))
      (Star.Tail.step (a:=41) (by decide) (Or.inl (Or.inr resolved41))
      (Star.Tail.step (a:=42) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=43) (by decide) (Or.inl (Or.inr resolved43))
      (Star.Tail.step (a:=44) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=45) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=46) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=47) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=48) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=49) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=50) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=51) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=52) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=53) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=54) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=55) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=56) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=57) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=58) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=59) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=60) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=61) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=62) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=63) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=64) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=65) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=66) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      Star.Tail.done)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))


end Levine.ChartWalshPrice.SignedPivot4_5844
