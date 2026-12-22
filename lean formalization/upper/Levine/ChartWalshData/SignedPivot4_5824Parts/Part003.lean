import Levine.ChartWalshData.SignedPivot4_5824Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_5824

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def frames23 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![6, 9], ![[], [1], [1], [0, 1], [0, 1], [0], [0], [], [], [1], [1], [0, 1], [0, 1], [0], [0]], ⟨![0, 0, 7, 6, 11, 7, 0, 0, 2, 0, 8, 2, 6, 14, 14], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩]

def entry23 : Sparse.Entry 8 := ⟨scheme23, [0], addr23⟩

theorem ok23 :
    LocalDoubleCut.Contraction.test grid4.rotate 5824 frames23 entry23
      (pool.extend plan 23) guard 23 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved23 : Star.Resolved 4 5824 (pool.extend plan 23) guard 23 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames23 entry23 (pool.extend plan 23) guard 23 ok23

def frames21 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![0, 13], ![[0], [], [0], [0], [], [0], [], [0, 1], [1], [0, 1], [1], [1], [0, 1], [1], [0, 1]], ⟨![0, 0, 7, 0, 13, 1, 6, 8, 10, 8, 0, 12, 8, 0, 0], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![2, 7], ![[0], [], [0], [0], [], [0], [], [1], [0, 1], [1], [0, 1], [0, 1], [1], [0, 1], [1]], ⟨![7, 0, 0, 7, 13, 6, 6, 0, 5, 0, 15, 3, 0, 15, 8], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

def entry21 : Sparse.Entry 8 := ⟨scheme21, [0], addr21⟩

theorem ok21 :
    LocalDoubleCut.Contraction.test grid4.rotate 5824 frames21 entry21
      (pool.extend plan 21) guard 21 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved21 : Star.Resolved 4 5824 (pool.extend plan 21) guard 21 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames21 entry21 (pool.extend plan 21) guard 21 ok21

def frames20 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![4, 7], ![[0], [0], [], [], [0], [0], [], [1], [0, 1], [0, 1], [1], [1], [0, 1], [0, 1], [1]], ⟨![13, 13, 7, 0, 0, 12, 6, 0, 15, 13, 8, 4, 13, 5, 8], ![⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩]⟩⟩]

def entry20 : Sparse.Entry 8 := ⟨scheme20, [0], addr20⟩

theorem ok20 :
    LocalDoubleCut.Contraction.test grid4.rotate 5824 frames20 entry20
      (pool.extend plan 20) guard 20 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved20 : Star.Resolved 4 5824 (pool.extend plan 20) guard 20 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames20 entry20 (pool.extend plan 20) guard 20 ok20

def frames19 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![6, 9], ![[0], [0], [], [0], [], [], [0], [0, 1], [1], [1], [0, 1], [1], [0, 1], [0, 1], [1]], ⟨![6, 6, 7, 6, 13, 1, 0, 6, 2, 0, 14, 4, 6, 14, 8], ![⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩]⟩⟩]

def entry19 : Sparse.Entry 8 := ⟨scheme19, [0], addr19⟩

theorem ok19 :
    LocalDoubleCut.Contraction.test grid4.rotate 5824 frames19 entry19
      (pool.extend plan 19) guard 19 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved19 : Star.Resolved 4 5824 (pool.extend plan 19) guard 19 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames19 entry19 (pool.extend plan 19) guard 19 ok19

def frames17 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![1, 7], ![[], [0], [0], [], [], [0], [0], [1], [1], [0, 1], [0, 1], [1], [1], [0, 1], [0, 1]], ⟨![0, 0, 7, 0, 13, 1, 6, 0, 2, 0, 8, 4, 0, 8, 8], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

def entry17 : Sparse.Entry 8 := ⟨scheme17, [0], addr17⟩

theorem ok17 :
    LocalDoubleCut.Contraction.test grid4.rotate 5824 frames17 entry17
      (pool.extend plan 17) guard 17 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved17 : Star.Resolved 4 5824 (pool.extend plan 17) guard 17 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames17 entry17 (pool.extend plan 17) guard 17 ok17

def frames16 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![6, 9], ![[], [], [], [0], [0], [0], [0], [1], [1], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1]], ⟨![0, 0, 7, 6, 11, 7, 0, 0, 2, 0, 8, 2, 6, 14, 14], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩]

def entry16 : Sparse.Entry 8 := ⟨scheme16, [0], addr16⟩

theorem ok16 :
    LocalDoubleCut.Contraction.test grid4.rotate 5824 frames16 entry16
      (pool.extend plan 16) guard 16 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved16 : Star.Resolved 4 5824 (pool.extend plan 16) guard 16 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames16 entry16 (pool.extend plan 16) guard 16 ok16

def frames15 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 4, 6], ![[0], [1, 2], [0, 1, 2], [0, 1], [1], [0, 2], [2], [2], [0, 2], [1], [0, 1], [0, 1, 2], [1, 2], [0], []], ⟨![0, 11, 12, 13, 0, 7, 0, 6, 4, 13, 5, 15, 11, 8, 8], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![2, 4, 12], ![[0, 2], [2], [0], [0, 1, 2], [1], [0, 1], [1, 2], [1, 2], [0, 1], [1], [0, 1, 2], [0], [2], [0, 2], []], ⟨![7, 0, 0, 10, 0, 11, 11, 13, 8, 13, 2, 3, 0, 15, 8], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

def entry15 : Sparse.Entry 4 := ⟨scheme15, [0, 1], addr15⟩

theorem ok15 :
    LocalDoubleCut.Contraction.test grid4.rotate 5824 frames15 entry15
      (pool.extend plan 15) guard 15 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved15 : Star.Resolved 4 5824 (pool.extend plan 15) guard 15 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames15 entry15 (pool.extend plan 15) guard 15 ok15

def frames13 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 9, 11], ![[2], [0, 2], [0], [0, 1], [0, 1, 2], [1, 2], [1], [0, 1, 2], [0, 1], [1], [1, 2], [2], [], [0], [0, 2]], ⟨![4, 3, 0, 7, 14, 5, 6, 3, 5, 0, 12, 0, 0, 15, 11], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

def entry13 : Sparse.Entry 4 := ⟨scheme13, [0], addr13⟩

theorem ok13 :
    LocalDoubleCut.Contraction.test grid4.rotate 5824 frames13 entry13
      (pool.extend plan 13) guard 13 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved13 : Star.Resolved 4 5824 (pool.extend plan 13) guard 13 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames13 entry13 (pool.extend plan 13) guard 13 ok13

def frames10 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 6, 13], ![[0], [0, 1, 2], [1, 2], [2], [0, 2], [0, 1], [1], [0, 1, 2], [1, 2], [], [0], [0, 1], [1], [2], [0, 2]], ⟨![0, 14, 9, 8, 5, 7, 0, 14, 12, 0, 8, 2, 6, 0, 0], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩]⟩⟩]

def entry10 : Sparse.Entry 4 := ⟨scheme10, [0], addr10⟩

theorem ok10 :
    LocalDoubleCut.Contraction.test grid4.rotate 5824 frames10 entry10
      (pool.extend plan 10) guard 10 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved10 : Star.Resolved 4 5824 (pool.extend plan 10) guard 10 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames10 entry10 (pool.extend plan 10) guard 10 ok10

def frames8 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 4, 6], ![[0], [1, 2], [0, 1, 2], [0, 1], [1], [0, 2], [2], [], [0], [1, 2], [0, 1, 2], [0, 1], [1], [0, 2], [2]], ⟨![0, 11, 12, 13, 0, 7, 0, 0, 2, 11, 3, 9, 13, 14, 14], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

def entry8 : Sparse.Entry 4 := ⟨scheme8, [0], addr8⟩

theorem ok8 :
    LocalDoubleCut.Contraction.test grid4.rotate 5824 frames8 entry8
      (pool.extend plan 8) guard 8 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved8 : Star.Resolved 4 5824 (pool.extend plan 8) guard 8 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames8 entry8 (pool.extend plan 8) guard 8 ok8

def frames7 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 3, 9], ![[0], [0, 1], [1], [1], [0, 1], [0], [], [0, 1, 2], [1, 2], [2], [0, 2], [0, 2], [2], [1, 2], [0, 1, 2]], ⟨![0, 0, 7, 0, 13, 1, 6, 0, 2, 0, 8, 4, 0, 8, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![0, 1, 10], ![[0], [1], [0, 1], [0, 1], [1], [0], [], [0, 1, 2], [1, 2], [0, 2], [2], [2], [0, 2], [1, 2], [0, 1, 2]], ⟨![0, 0, 7, 0, 13, 1, 6, 8, 10, 8, 0, 12, 8, 0, 0], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

def entry7 : Sparse.Entry 4 := ⟨scheme7, [0], addr7⟩

theorem ok7 :
    LocalDoubleCut.Contraction.test grid4.rotate 5824 frames7 entry7
      (pool.extend plan 7) guard 7 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved7 : Star.Resolved 4 5824 (pool.extend plan 7) guard 7 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames7 entry7 (pool.extend plan 7) guard 7 ok7

def frames5 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 6, 9], ![[0], [1], [0, 1], [0], [], [0, 1], [1], [1, 2], [0, 1, 2], [2], [0, 2], [0, 1, 2], [1, 2], [0, 2], [2]], ⟨![0, 6, 1, 0, 13, 7, 0, 6, 4, 0, 8, 2, 6, 8, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

def entry5 : Sparse.Entry 4 := ⟨scheme5, [0], addr5⟩

theorem ok5 :
    LocalDoubleCut.Contraction.test grid4.rotate 5824 frames5 entry5
      (pool.extend plan 5) guard 5 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved5 : Star.Resolved 4 5824 (pool.extend plan 5) guard 5 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames5 entry5 (pool.extend plan 5) guard 5 ok5

def frames3 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![4, 6, 9], ![[0, 1], [0, 1], [], [1], [0], [0], [1], [0, 1, 2], [2], [2], [0, 1, 2], [0, 2], [1, 2], [1, 2], [0, 2]], ⟨![11, 11, 7, 6, 0, 12, 0, 11, 2, 0, 3, 9, 6, 14, 5], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

def entry3 : Sparse.Entry 4 := ⟨scheme3, [], addr3⟩

theorem ok3 :
    LocalDoubleCut.Contraction.test grid4.rotate 5824 frames3 entry3
      (pool.extend plan 3) guard 3 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved3 : Star.Resolved 4 5824 (pool.extend plan 3) guard 3 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames3 entry3 (pool.extend plan 3) guard 3 ok3

def frames2 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 4, 9], ![[0], [], [0], [0, 1], [1], [0, 1], [1], [2], [0, 2], [2], [0, 2], [0, 1, 2], [1, 2], [0, 1, 2], [1, 2]], ⟨![0, 0, 7, 13, 0, 12, 11, 0, 2, 0, 8, 9, 13, 5, 5], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩]⟩⟩]

def entry2 : Sparse.Entry 4 := ⟨scheme2, [0], addr2⟩

theorem ok2 :
    LocalDoubleCut.Contraction.test grid4.rotate 5824 frames2 entry2
      (pool.extend plan 2) guard 2 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved2 : Star.Resolved 4 5824 (pool.extend plan 2) guard 2 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames2 entry2 (pool.extend plan 2) guard 2 ok2

def frames1 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![4, 6, 9], ![[], [0, 1], [0, 1], [0], [0], [1], [1], [0, 1, 2], [0, 1, 2], [2], [2], [1, 2], [1, 2], [0, 2], [0, 2]], ⟨![0, 11, 12, 13, 0, 7, 0, 11, 9, 0, 8, 2, 6, 5, 5], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

def entry1 : Sparse.Entry 4 := ⟨scheme1, [], addr1⟩

theorem ok1 :
    LocalDoubleCut.Contraction.test grid4.rotate 5824 frames1 entry1
      (pool.extend plan 1) guard 1 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved1 : Star.Resolved 4 5824 (pool.extend plan 1) guard 1 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames1 entry1 (pool.extend plan 1) guard 1 ok1

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [0], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [], addr3⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [0], addr5⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [0], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [0], addr8⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [0], addr10⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [0], addr13⟩⟩
  | 15 => ⟨4, some ⟨scheme15, [0, 1], addr15⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [0], addr17⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [0], addr20⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [0], addr21⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [0], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [0], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [0], addr25⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [0], addr28⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [0], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [0], addr34⟩⟩
  | 35 => ⟨8, some ⟨scheme35, [0], addr35⟩⟩
  | 44 => ⟨8, some ⟨scheme44, [1, 2], addr44⟩⟩
  | 45 => ⟨8, some ⟨scheme45, [1, 3, 4], addr45⟩⟩
  | 46 => ⟨8, some ⟨scheme46, [1, 5], addr46⟩⟩
  | 47 => ⟨8, some ⟨scheme47, [1, 3, 6], addr47⟩⟩
  | 49 => ⟨8, some ⟨scheme49, [1, 0], addr49⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x10000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 1, 0], [(6, 5), (5, 6), (5, 4), (6, 5), (2, 0), (0, 2), (2, 0)]⟩
theorem descent0_ok : descent0.valid 5824 = true := by kernel_check_true

def descent1 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 3, 1, 2, 3, 0, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2], [(7, 6), (7, 5), (7, 4), (7, 2), (7, 0), (6, 5), (6, 4), (5, 6), (5, 4), (6, 5), (4, 6), (4, 5), (5, 4), (3, 2), (3, 0), (1, 2), (1, 0)]⟩
theorem descent1_ok : descent1.valid 5824 = true := by kernel_check_true

def descent2 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 3, 1, 3, 0, 1, 2, 3, 1, 0, 3, 0, 1, 2, 3, 1], [(7, 6), (7, 5), (7, 4), (7, 2), (7, 0), (5, 4), (4, 6), (4, 5), (5, 4), (3, 2), (3, 0), (2, 0), (1, 2), (0, 2), (2, 0)]⟩
theorem descent2_ok : descent2.valid 5824 = true := by kernel_check_true

theorem finished : Star.Tail (fun p =>
    (Star.test grid4.rotate plan pool guard hints bank p = true ∨
      Star.Resolved 4 5824 (pool.extend plan p) guard p) ∨ Star.Redirect 4 5824 (pool.extend plan p) p) 0 :=
    (Star.Tail.step (a:=0) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=1) (by decide) (Or.inl (Or.inr resolved1))
      (Star.Tail.step (a:=2) (by decide) (Or.inl (Or.inr resolved2))
      (Star.Tail.step (a:=3) (by decide) (Or.inl (Or.inr resolved3))
      (Star.Tail.step (a:=4) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=5) (by decide) (Or.inl (Or.inr resolved5))
      (Star.Tail.step (a:=6) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=7) (by decide) (Or.inl (Or.inr resolved7))
      (Star.Tail.step (a:=8) (by decide) (Or.inl (Or.inr resolved8))
      (Star.Tail.step (a:=9) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=10) (by decide) (Or.inl (Or.inr resolved10))
      (Star.Tail.step (a:=11) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=12) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=13) (by decide) (Or.inl (Or.inr resolved13))
      (Star.Tail.step (a:=14) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=15) (by decide) (Or.inl (Or.inr resolved15))
      (Star.Tail.step (a:=16) (by decide) (Or.inl (Or.inr resolved16))
      (Star.Tail.step (a:=17) (by decide) (Or.inl (Or.inr resolved17))
      (Star.Tail.step (a:=18) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=19) (by decide) (Or.inl (Or.inr resolved19))
      (Star.Tail.step (a:=20) (by decide) (Or.inl (Or.inr resolved20))
      (Star.Tail.step (a:=21) (by decide) (Or.inl (Or.inr resolved21))
      (Star.Tail.step (a:=22) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=23) (by decide) (Or.inl (Or.inr resolved23))
      (Star.Tail.step (a:=24) (by decide) (Or.inl (Or.inr resolved24))
      (Star.Tail.step (a:=25) (by decide) (Or.inl (Or.inr resolved25))
      (Star.Tail.step (a:=26) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=27) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=28) (by decide) (Or.inl (Or.inr resolved28))
      (Star.Tail.step (a:=29) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=30) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=31) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=32) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=33) (by decide) (Or.inl (Or.inr resolved33))
      (Star.Tail.step (a:=34) (by decide) (Or.inl (Or.inr resolved34))
      (Star.Tail.step (a:=35) (by decide) (Or.inl (Or.inr resolved35))
      (Star.Tail.step (a:=36) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=37) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=38) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=39) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=40) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=41) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=42) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=43) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=44) (by decide) (Or.inl (Or.inr resolved44))
      (Star.Tail.step (a:=45) (by decide) (Or.inl (Or.inr resolved45))
      (Star.Tail.step (a:=46) (by decide) (Or.inl (Or.inr resolved46))
      (Star.Tail.step (a:=47) (by decide) (Or.inl (Or.inr resolved47))
      (Star.Tail.step (a:=48) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=49) (by decide) (Or.inl (Or.inr resolved49))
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


end Levine.ChartWalshPrice.SignedPivot4_5824
