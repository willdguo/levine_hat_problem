import Levine.ChartWalshData.SignedPivot4_5022Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_5022

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def entry27 : Sparse.Entry 8 := ⟨scheme27, [0], addr27⟩

theorem ok27 :
    LocalDoubleCut.Contraction.test grid4.rotate 5022 frames27 entry27
      (pool.extend plan 27) guard 27 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved27 : Star.Resolved 4 5022 (pool.extend plan 27) guard 27 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames27 entry27 (pool.extend plan 27) guard 27 ok27

def frames26 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![6, 9], ![[1], [1], [], [0], [0, 1], [0, 1], [0], [], [1], [1], [], [0], [0, 1], [0, 1], [0]], ⟨![4, 4, 11, 10, 15, 14, 0, 0, 6, 0, 8, 14, 6, 14, 10], ![⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![4, 6], ![[0, 1], [0, 1], [], [1], [0], [0], [1], [], [0, 1], [0, 1], [], [1], [0], [0], [1]], ⟨![11, 11, 11, 10, 0, 1, 0, 0, 9, 15, 8, 14, 9, 1, 10], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩]

def entry26 : Sparse.Entry 8 := ⟨scheme26, [0], addr26⟩

theorem ok26 :
    LocalDoubleCut.Contraction.test grid4.rotate 5022 frames26 entry26
      (pool.extend plan 26) guard 26 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved26 : Star.Resolved 4 5022 (pool.extend plan 26) guard 26 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames26 entry26 (pool.extend plan 26) guard 26 ok26

def frames25 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![6, 7], ![[1], [1], [], [0], [0, 1], [0, 1], [0], [1], [], [], [1], [0, 1], [0], [0], [0, 1]], ⟨![0, 0, 11, 10, 11, 10, 0, 0, 2, 4, 8, 14, 2, 10, 10], ![⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩]⟩⟩]

def entry25 : Sparse.Entry 8 := ⟨scheme25, [0], addr25⟩

theorem ok25 :
    LocalDoubleCut.Contraction.test grid4.rotate 5022 frames25 entry25
      (pool.extend plan 25) guard 25 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved25 : Star.Resolved 4 5022 (pool.extend plan 25) guard 25 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames25 entry25 (pool.extend plan 25) guard 25 ok25

def frames24 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![6, 11], ![[0, 1], [], [0, 1], [1], [0], [1], [0], [], [0, 1], [], [0, 1], [1], [0], [1], [0]], ⟨![14, 0, 5, 4, 11, 4, 0, 0, 12, 4, 6, 0, 2, 4, 10], ![⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![2, 6], ![[0], [], [0], [0, 1], [1], [0, 1], [1], [], [0], [], [0], [0, 1], [1], [0, 1], [1]], ⟨![11, 0, 0, 1, 11, 1, 0, 0, 9, 4, 3, 5, 2, 1, 10], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩]

def entry24 : Sparse.Entry 8 := ⟨scheme24, [0], addr24⟩

theorem ok24 :
    LocalDoubleCut.Contraction.test grid4.rotate 5022 frames24 entry24
      (pool.extend plan 24) guard 24 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved24 : Star.Resolved 4 5022 (pool.extend plan 24) guard 24 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames24 entry24 (pool.extend plan 24) guard 24 ok24

def frames23 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![6, 9], ![[], [1], [1], [0, 1], [0, 1], [0], [0], [], [], [1], [1], [0, 1], [0, 1], [0], [0]], ⟨![0, 4, 15, 14, 15, 10, 0, 0, 2, 0, 12, 10, 6, 10, 10], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![2, 4], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [], [], [0], [0], [1], [1], [0, 1], [0, 1]], ⟨![0, 11, 0, 1, 0, 10, 0, 0, 2, 15, 3, 5, 9, 10, 10], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![1, 6], ![[], [0], [0], [0, 1], [0, 1], [1], [1], [], [], [0], [0], [0, 1], [0, 1], [1], [1]], ⟨![0, 0, 11, 10, 11, 10, 0, 0, 2, 4, 8, 14, 2, 10, 10], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩]

def entry23 : Sparse.Entry 8 := ⟨scheme23, [0], addr23⟩

theorem ok23 :
    LocalDoubleCut.Contraction.test grid4.rotate 5022 frames23 entry23
      (pool.extend plan 23) guard 23 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved23 : Star.Resolved 4 5022 (pool.extend plan 23) guard 23 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames23 entry23 (pool.extend plan 23) guard 23 ok23

def frames22 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![8, 10], ![[], [0, 1], [0, 1], [0, 1], [0, 1], [], [], [0], [0], [1], [1], [1], [1], [0], [0]], ⟨![0, 10, 1, 10, 11, 0, 10, 2, 0, 12, 0, 12, 0, 2, 2], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![4, 7], ![[], [0], [0], [0], [0], [], [], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1], [1], [1]], ⟨![0, 1, 10, 1, 0, 0, 10, 0, 2, 5, 9, 5, 9, 0, 0], ![⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![8, 11], ![[], [0, 1], [0, 1], [0, 1], [0, 1], [], [], [0], [0], [1], [1], [1], [1], [0], [0]], ⟨![0, 6, 13, 6, 7, 0, 10, 2, 0, 0, 12, 0, 12, 2, 2], ![⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩]

def entry22 : Sparse.Entry 8 := ⟨scheme22, [0, 2], addr22⟩

theorem ok22 :
    LocalDoubleCut.Contraction.test grid4.rotate 5022 frames22 entry22
      (pool.extend plan 22) guard 22 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved22 : Star.Resolved 4 5022 (pool.extend plan 22) guard 22 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames22 entry22 (pool.extend plan 22) guard 22 ok22

def frames20 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![1, 8], ![[0], [0], [], [], [0], [0], [], [0, 1], [1], [1], [0, 1], [0, 1], [1], [1], [0, 1]], ⟨![0, 0, 11, 0, 1, 0, 10, 2, 0, 6, 10, 6, 10, 2, 2], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![0, 7], ![[0], [0], [], [], [0], [0], [], [1], [0, 1], [0, 1], [1], [1], [0, 1], [0, 1], [1]], ⟨![0, 0, 11, 0, 1, 0, 10, 0, 2, 4, 8, 4, 8, 0, 0], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

def entry20 : Sparse.Entry 8 := ⟨scheme20, [0, 1], addr20⟩

theorem ok20 :
    LocalDoubleCut.Contraction.test grid4.rotate 5022 frames20 entry20
      (pool.extend plan 20) guard 20 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved20 : Star.Resolved 4 5022 (pool.extend plan 20) guard 20 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames20 entry20 (pool.extend plan 20) guard 20 ok20

def frames19 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![6, 7], ![[0], [0], [], [0], [], [], [0], [1], [0, 1], [0, 1], [1], [0, 1], [1], [1], [0, 1]], ⟨![10, 10, 11, 10, 1, 0, 0, 0, 8, 14, 8, 14, 8, 0, 10], ![⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩]⟩⟩]

def entry19 : Sparse.Entry 8 := ⟨scheme19, [0], addr19⟩

theorem ok19 :
    LocalDoubleCut.Contraction.test grid4.rotate 5022 frames19 entry19
      (pool.extend plan 19) guard 19 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved19 : Star.Resolved 4 5022 (pool.extend plan 19) guard 19 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames19 entry19 (pool.extend plan 19) guard 19 ok19

def frames18 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![6, 7], ![[0], [], [0], [], [0], [], [0], [1], [0, 1], [1], [0, 1], [1], [0, 1], [1], [0, 1]], ⟨![10, 0, 1, 0, 11, 0, 0, 0, 8, 4, 2, 4, 2, 0, 10], ![⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩]⟩⟩]

def entry18 : Sparse.Entry 8 := ⟨scheme18, [0], addr18⟩

theorem ok18 :
    LocalDoubleCut.Contraction.test grid4.rotate 5022 frames18 entry18
      (pool.extend plan 18) guard 18 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved18 : Star.Resolved 4 5022 (pool.extend plan 18) guard 18 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames18 entry18 (pool.extend plan 18) guard 18 ok18

def frames16 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![6, 7], ![[], [], [], [0], [0], [0], [0], [1], [1], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1]], ⟨![0, 0, 11, 10, 11, 10, 0, 0, 2, 4, 8, 14, 2, 10, 10], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

def entry16 : Sparse.Entry 8 := ⟨scheme16, [0], addr16⟩

theorem ok16 :
    LocalDoubleCut.Contraction.test grid4.rotate 5022 frames16 entry16
      (pool.extend plan 16) guard 16 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved16 : Star.Resolved 4 5022 (pool.extend plan 16) guard 16 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames16 entry16 (pool.extend plan 16) guard 16 ok16

def frames15 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 6, 8], ![[1, 2], [0, 1, 2], [0], [0, 1], [0, 2], [2], [1], [1], [2], [0, 2], [0, 1], [0], [0, 1, 2], [1, 2], []], ⟨![8, 3, 0, 1, 8, 2, 0, 10, 0, 13, 9, 15, 11, 8, 0], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![6, 8, 9], ![[0, 1], [0, 2], [1, 2], [0, 1, 2], [2], [1], [0], [0], [1], [2], [0, 1, 2], [1, 2], [0, 2], [0, 1], []], ⟨![8, 14, 13, 12, 5, 2, 0, 10, 0, 0, 4, 2, 6, 8, 0], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

def entry15 : Sparse.Entry 4 := ⟨scheme15, [0], addr15⟩

theorem ok15 :
    LocalDoubleCut.Contraction.test grid4.rotate 5022 frames15 entry15
      (pool.extend plan 15) guard 15 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved15 : Star.Resolved 4 5022 (pool.extend plan 15) guard 15 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames15 entry15 (pool.extend plan 15) guard 15 ok15

def frames14 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 8, 14], ![[2], [0, 2], [0], [0, 1], [0, 1, 2], [1, 2], [1], [1, 2], [1], [0, 1], [0, 1, 2], [0, 2], [0], [], [2]], ⟨![0, 11, 0, 9, 8, 2, 8, 2, 0, 13, 1, 15, 3, 0, 0], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![6, 7, 9], ![[0, 1], [1, 2], [0, 2], [2], [0, 1, 2], [1], [0], [1], [0], [2], [0, 1, 2], [1, 2], [0, 2], [], [0, 1]], ⟨![10, 4, 5, 4, 15, 0, 0, 0, 8, 0, 6, 0, 6, 0, 10], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

def entry14 : Sparse.Entry 4 := ⟨scheme14, [2], addr14⟩

theorem ok14 :
    LocalDoubleCut.Contraction.test grid4.rotate 5022 frames14 entry14
      (pool.extend plan 14) guard 14 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved14 : Star.Resolved 4 5022 (pool.extend plan 14) guard 14 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames14 entry14 (pool.extend plan 14) guard 14 ok14

def frames11 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![6, 7, 8], ![[1, 2], [2], [1], [0, 1], [0, 2], [0, 1, 2], [0], [1], [2], [1, 2], [], [0], [0, 1, 2], [0, 2], [0, 1]], ⟨![2, 2, 11, 10, 9, 8, 0, 0, 0, 6, 8, 14, 0, 8, 10], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩]⟩⟩]

def entry11 : Sparse.Entry 4 := ⟨scheme11, [0], addr11⟩

theorem ok11 :
    LocalDoubleCut.Contraction.test grid4.rotate 5022 frames11 entry11
      (pool.extend plan 11) guard 11 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved11 : Star.Resolved 4 5022 (pool.extend plan 11) guard 11 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames11 entry11 (pool.extend plan 11) guard 11 ok11

def frames10 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![6, 7, 8], ![[1, 2], [1], [2], [0, 2], [0, 1], [0, 1, 2], [0], [1], [2], [], [1, 2], [0, 1, 2], [0], [0, 2], [0, 1]], ⟨![2, 0, 9, 8, 11, 8, 0, 0, 0, 4, 10, 12, 2, 8, 10], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩]⟩⟩]

def entry10 : Sparse.Entry 4 := ⟨scheme10, [0], addr10⟩

theorem ok10 :
    LocalDoubleCut.Contraction.test grid4.rotate 5022 frames10 entry10
      (pool.extend plan 10) guard 10 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved10 : Star.Resolved 4 5022 (pool.extend plan 10) guard 10 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames10 entry10 (pool.extend plan 10) guard 10 ok10

def frames9 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 6, 7], ![[2], [0, 2], [0], [0, 1], [0, 1, 2], [1, 2], [1], [2], [], [0], [0, 2], [0, 1, 2], [0, 1], [1], [1, 2]], ⟨![0, 11, 0, 1, 0, 10, 0, 0, 2, 15, 3, 5, 9, 10, 10], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![6, 7, 9], ![[1], [1, 2], [2], [0, 2], [0, 1, 2], [0, 1], [0], [1], [], [2], [1, 2], [0, 1, 2], [0, 2], [0], [0, 1]], ⟨![0, 4, 15, 14, 15, 10, 0, 0, 2, 0, 12, 10, 6, 10, 10], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

def entry9 : Sparse.Entry 4 := ⟨scheme9, [0], addr9⟩

theorem ok9 :
    LocalDoubleCut.Contraction.test grid4.rotate 5022 frames9 entry9
      (pool.extend plan 9) guard 9 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved9 : Star.Resolved 4 5022 (pool.extend plan 9) guard 9 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames9 entry9 (pool.extend plan 9) guard 9 ok9

def frames8 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 8, 14], ![[1], [0, 1], [0], [0, 2], [0, 1, 2], [1, 2], [2], [], [1], [0, 1], [0], [0, 2], [0, 1, 2], [1, 2], [2]], ⟨![2, 9, 0, 11, 8, 2, 10, 0, 0, 13, 3, 15, 1, 2, 0], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![6, 8, 9], ![[1], [2], [1, 2], [0, 1, 2], [0, 2], [0, 1], [0], [], [1], [2], [1, 2], [0, 1, 2], [0, 2], [0, 1], [0]], ⟨![2, 4, 13, 12, 15, 8, 0, 0, 0, 0, 14, 8, 6, 8, 10], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![2, 4, 9], ![[0, 2], [2], [0], [0, 1, 2], [1], [0, 1], [1, 2], [], [0, 2], [2], [0], [0, 1, 2], [1], [0, 1], [1, 2]], ⟨![15, 4, 0, 14, 0, 10, 15, 0, 13, 0, 3, 10, 9, 10, 5], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

def entry8 : Sparse.Entry 4 := ⟨scheme8, [], addr8⟩

theorem ok8 :
    LocalDoubleCut.Contraction.test grid4.rotate 5022 frames8 entry8
      (pool.extend plan 8) guard 8 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved8 : Star.Resolved 4 5022 (pool.extend plan 8) guard 8 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames8 entry8 (pool.extend plan 8) guard 8 ok8

def frames7 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 8, 14], ![[1, 2], [0, 1, 2], [0], [0], [0, 1, 2], [1, 2], [], [2], [1], [0, 1], [0, 2], [0, 2], [0, 1], [1], [2]], ⟨![2, 9, 0, 11, 8, 2, 10, 0, 0, 13, 3, 15, 1, 2, 0], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![7, 8, 9], ![[0, 1], [0, 2], [1, 2], [1, 2], [0, 2], [0, 1], [], [0], [1], [2], [0, 1, 2], [0, 1, 2], [2], [1], [0]], ⟨![2, 4, 13, 6, 5, 2, 10, 0, 0, 0, 14, 2, 12, 2, 0], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![0, 2, 9], ![[0], [0, 1], [1], [1], [0, 1], [0], [], [0, 1, 2], [1, 2], [2], [0, 2], [0, 2], [2], [1, 2], [0, 1, 2]], ⟨![0, 11, 0, 11, 10, 0, 10, 15, 13, 0, 12, 0, 12, 15, 15], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

def entry7 : Sparse.Entry 4 := ⟨scheme7, [], addr7⟩

theorem ok7 :
    LocalDoubleCut.Contraction.test grid4.rotate 5022 frames7 entry7
      (pool.extend plan 7) guard 7 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved7 : Star.Resolved 4 5022 (pool.extend plan 7) guard 7 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames7 entry7 (pool.extend plan 7) guard 7 ok7

def frames6 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 6, 8], ![[1], [0, 1], [0], [0, 1], [0], [], [1], [1, 2], [2], [0, 2], [0, 1, 2], [0, 2], [0, 1, 2], [1, 2], [2]], ⟨![10, 1, 0, 1, 10, 0, 0, 8, 0, 13, 11, 13, 11, 8, 2], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![6, 7, 9], ![[0], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2], [], [0], [1], [0, 1], [2], [0, 2], [2], [0, 2], [1], [0, 1]], ⟨![10, 4, 5, 4, 15, 0, 0, 0, 8, 0, 6, 0, 6, 0, 10], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

def entry6 : Sparse.Entry 4 := ⟨scheme6, [0], addr6⟩

theorem ok6 :
    LocalDoubleCut.Contraction.test grid4.rotate 5022 frames6 entry6
      (pool.extend plan 6) guard 6 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved6 : Star.Resolved 4 5022 (pool.extend plan 6) guard 6 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames6 entry6 (pool.extend plan 6) guard 6 ok6

def frames3 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![4, 6, 8], ![[0, 1], [0, 1], [], [1], [0], [0], [1], [0, 1, 2], [2], [2], [0, 1, 2], [0, 2], [1, 2], [1, 2], [0, 2]], ⟨![11, 11, 11, 10, 0, 1, 0, 9, 0, 6, 1, 7, 0, 8, 3], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

def entry3 : Sparse.Entry 4 := ⟨scheme3, [0], addr3⟩

theorem ok3 :
    LocalDoubleCut.Contraction.test grid4.rotate 5022 frames3 entry3
      (pool.extend plan 3) guard 3 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved3 : Star.Resolved 4 5022 (pool.extend plan 3) guard 3 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames3 entry3 (pool.extend plan 3) guard 3 ok3

def frames2 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 6, 8], ![[0], [], [0], [0, 1], [1], [0, 1], [1], [0, 2], [2], [0, 2], [2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2]], ⟨![11, 0, 0, 1, 11, 1, 0, 9, 0, 13, 10, 12, 11, 8, 3], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

def entry2 : Sparse.Entry 4 := ⟨scheme2, [0], addr2⟩

theorem ok2 :
    LocalDoubleCut.Contraction.test grid4.rotate 5022 frames2 entry2
      (pool.extend plan 2) guard 2 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved2 : Star.Resolved 4 5022 (pool.extend plan 2) guard 2 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames2 entry2 (pool.extend plan 2) guard 2 ok2


end Levine.ChartWalshPrice.SignedPivot4_5022
