import Levine.ChartWalshData.SignedPivot4_4754Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_4754

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def entry16 : Sparse.Entry 8 := ⟨scheme16, [0], addr16⟩

theorem ok16 :
    LocalDoubleCut.Contraction.test grid4.rotate 4754 frames16 entry16
      (pool.extend plan 16) guard 16 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved16 : Star.Resolved 4 4754 (pool.extend plan 16) guard 16 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames16 entry16 (pool.extend plan 16) guard 16 ok16

def frames15 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 4, 6], ![[0, 1, 2], [1, 2], [0], [0, 2], [1], [0, 1], [2], [2], [0, 1], [1], [0, 2], [0], [1, 2], [0, 1, 2], []], ⟨![12, 7, 0, 13, 0, 14, 0, 6, 8, 5, 13, 11, 15, 4, 0], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

def entry15 : Sparse.Entry 4 := ⟨scheme15, [1], addr15⟩

theorem ok15 :
    LocalDoubleCut.Contraction.test grid4.rotate 4754 frames15 entry15
      (pool.extend plan 15) guard 15 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved15 : Star.Resolved 4 4754 (pool.extend plan 15) guard 15 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames15 entry15 (pool.extend plan 15) guard 15 ok15

def frames14 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 2, 4], ![[0], [0, 1], [1], [0, 2], [2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2], [0, 2], [2], [0, 1], [1], [], [0]], ⟨![0, 11, 0, 1, 0, 14, 12, 10, 8, 5, 1, 11, 3, 8, 0], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

def entry14 : Sparse.Entry 4 := ⟨scheme14, [6], addr14⟩

theorem ok14 :
    LocalDoubleCut.Contraction.test grid4.rotate 4754 frames14 entry14
      (pool.extend plan 14) guard 14 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved14 : Star.Resolved 4 4754 (pool.extend plan 14) guard 14 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames14 entry14 (pool.extend plan 14) guard 14 ok14

def frames13 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 4, 6], ![[0, 1, 2], [1, 2], [0], [0, 2], [1], [0, 1], [2], [1], [0, 2], [2], [0, 1], [0, 1, 2], [], [0], [1, 2]], ⟨![12, 7, 0, 13, 0, 14, 0, 1, 15, 2, 10, 12, 8, 3, 7], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

def entry13 : Sparse.Entry 4 := ⟨scheme13, [5], addr13⟩

theorem ok13 :
    LocalDoubleCut.Contraction.test grid4.rotate 4754 frames13 entry13
      (pool.extend plan 13) guard 13 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved13 : Star.Resolved 4 4754 (pool.extend plan 13) guard 13 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames13 entry13 (pool.extend plan 13) guard 13 ok13

def frames12 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 4, 6], ![[0, 1, 2], [1, 2], [0], [0, 2], [1], [0, 1], [2], [0, 2], [1], [0, 1], [2], [], [0, 1, 2], [1, 2], [0]], ⟨![12, 7, 0, 13, 0, 14, 0, 13, 3, 14, 6, 0, 4, 15, 11], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

def entry12 : Sparse.Entry 4 := ⟨scheme12, [1], addr12⟩

theorem ok12 :
    LocalDoubleCut.Contraction.test grid4.rotate 4754 frames12 entry12
      (pool.extend plan 12) guard 12 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved12 : Star.Resolved 4 4754 (pool.extend plan 12) guard 12 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames12 entry12 (pool.extend plan 12) guard 12 ok12

def frames11 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 2, 4], ![[0], [0, 1], [1], [0, 2], [2], [1, 2], [0, 1, 2], [1], [0, 1], [0], [], [0, 1, 2], [1, 2], [2], [0, 2]], ⟨![0, 11, 0, 1, 0, 14, 12, 11, 9, 4, 0, 10, 2, 9, 1], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

def entry11 : Sparse.Entry 4 := ⟨scheme11, [3], addr11⟩

theorem ok11 :
    LocalDoubleCut.Contraction.test grid4.rotate 4754 frames11 entry11
      (pool.extend plan 11) guard 11 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved11 : Star.Resolved 4 4754 (pool.extend plan 11) guard 11 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames11 entry11 (pool.extend plan 11) guard 11 ok11

def frames10 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 4, 6], ![[0, 1, 2], [1, 2], [0], [0, 2], [1], [0, 1], [2], [1, 2], [0], [], [0, 1, 2], [0, 1], [2], [0, 2], [1]], ⟨![12, 7, 0, 13, 0, 14, 0, 7, 9, 4, 12, 10, 14, 5, 1], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

def entry10 : Sparse.Entry 4 := ⟨scheme10, [1], addr10⟩

theorem ok10 :
    LocalDoubleCut.Contraction.test grid4.rotate 4754 frames10 entry10
      (pool.extend plan 10) guard 10 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved10 : Star.Resolved 4 4754 (pool.extend plan 10) guard 10 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames10 entry10 (pool.extend plan 10) guard 10 ok10

def frames9 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 4, 6], ![[0, 1, 2], [1, 2], [0], [0, 2], [1], [0, 1], [2], [0, 1, 2], [], [0], [1, 2], [1], [0, 2], [2], [0, 1]], ⟨![12, 7, 0, 13, 0, 14, 0, 12, 2, 15, 7, 1, 5, 14, 10], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

def entry9 : Sparse.Entry 4 := ⟨scheme9, [1], addr9⟩

theorem ok9 :
    LocalDoubleCut.Contraction.test grid4.rotate 4754 frames9 entry9
      (pool.extend plan 9) guard 9 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved9 : Star.Resolved 4 4754 (pool.extend plan 9) guard 9 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames9 entry9 (pool.extend plan 9) guard 9 ok9

def frames7 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![1, 2, 12], ![[0, 1], [0], [1], [1], [0], [0, 1], [], [0, 2], [1, 2], [2], [0, 1, 2], [0, 1, 2], [2], [1, 2], [0, 2]], ⟨![11, 0, 0, 11, 1, 15, 6, 8, 1, 12, 3, 3, 0, 11, 8], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![2, 4, 9], ![[0, 1], [1], [0], [0], [1], [0, 1], [], [1, 2], [0, 2], [2], [0, 1, 2], [0, 1, 2], [2], [0, 2], [1, 2]], ⟨![10, 1, 0, 11, 0, 14, 6, 5, 13, 0, 14, 14, 12, 7, 5], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

def entry7 : Sparse.Entry 4 := ⟨scheme7, [1], addr7⟩

theorem ok7 :
    LocalDoubleCut.Contraction.test grid4.rotate 4754 frames7 entry7
      (pool.extend plan 7) guard 7 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved7 : Star.Resolved 4 4754 (pool.extend plan 7) guard 7 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames7 entry7 (pool.extend plan 7) guard 7 ok7

def frames6 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 6, 14], ![[1], [0, 1], [0], [0, 1], [0], [], [1], [1, 2], [2], [0, 2], [0, 1, 2], [0, 2], [0, 1, 2], [1, 2], [2]], ⟨![6, 13, 0, 13, 10, 4, 0, 6, 2, 15, 13, 11, 5, 14, 0], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

def entry6 : Sparse.Entry 4 := ⟨scheme6, [1], addr6⟩

theorem ok6 :
    LocalDoubleCut.Contraction.test grid4.rotate 4754 frames6 entry6
      (pool.extend plan 6) guard 6 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved6 : Star.Resolved 4 4754 (pool.extend plan 6) guard 6 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames6 entry6 (pool.extend plan 6) guard 6 ok6

def frames5 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 2, 12], ![[0], [0, 1], [1], [0], [], [1], [0, 1], [2], [0, 2], [0, 1, 2], [1, 2], [0, 2], [2], [1, 2], [0, 1, 2]], ⟨![0, 11, 0, 0, 1, 15, 13, 8, 10, 7, 3, 8, 0, 11, 3], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![0, 2, 9], ![[0], [0, 1], [1], [0], [], [1], [0, 1], [0, 1, 2], [1, 2], [2], [0, 2], [1, 2], [0, 1, 2], [0, 2], [2]], ⟨![0, 11, 0, 0, 1, 15, 13, 15, 13, 0, 4, 15, 7, 12, 4], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

def entry5 : Sparse.Entry 4 := ⟨scheme5, [1], addr5⟩

theorem ok5 :
    LocalDoubleCut.Contraction.test grid4.rotate 4754 frames5 entry5
      (pool.extend plan 5) guard 5 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved5 : Star.Resolved 4 4754 (pool.extend plan 5) guard 5 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames5 entry5 (pool.extend plan 5) guard 5 ok5

def frames4 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 2, 12], ![[0], [0, 1], [1], [], [0], [0, 1], [1], [0, 2], [2], [1, 2], [0, 1, 2], [0, 2], [2], [1, 2], [0, 1, 2]], ⟨![0, 11, 0, 0, 1, 15, 13, 8, 10, 7, 3, 8, 0, 11, 3], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![2, 4, 9], ![[1], [0, 1], [0], [], [1], [0, 1], [0], [0, 1, 2], [0, 2], [2], [1, 2], [0, 1, 2], [0, 2], [2], [1, 2]], ⟨![1, 10, 0, 0, 0, 14, 13, 14, 13, 0, 5, 14, 7, 12, 5], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

def entry4 : Sparse.Entry 4 := ⟨scheme4, [1], addr4⟩

theorem ok4 :
    LocalDoubleCut.Contraction.test grid4.rotate 4754 frames4 entry4
      (pool.extend plan 4) guard 4 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved4 : Star.Resolved 4 4754 (pool.extend plan 4) guard 4 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames4 entry4 (pool.extend plan 4) guard 4 ok4

def frames3 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 4, 12], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [1, 2], [0, 1, 2], [0, 1, 2], [1, 2], [0, 2], [2], [2], [0, 2]], ⟨![0, 0, 11, 1, 0, 5, 7, 9, 11, 13, 9, 8, 0, 0, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![3, 4, 7], ![[0, 1], [0, 1], [], [0], [1], [1], [0], [2], [0, 1, 2], [0, 1, 2], [2], [0, 2], [1, 2], [1, 2], [0, 2]], ⟨![1, 1, 11, 0, 0, 5, 6, 0, 3, 5, 0, 0, 9, 9, 0], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

def entry3 : Sparse.Entry 4 := ⟨scheme3, [3], addr3⟩

theorem ok3 :
    LocalDoubleCut.Contraction.test grid4.rotate 4754 frames3 entry3
      (pool.extend plan 3) guard 3 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved3 : Star.Resolved 4 4754 (pool.extend plan 3) guard 3 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames3 entry3 (pool.extend plan 3) guard 3 ok3

def frames2 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 4, 10], ![[0], [], [0], [0, 1], [1], [0, 1], [1], [0, 2], [2], [0, 2], [2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2]], ⟨![11, 0, 0, 10, 0, 14, 7, 11, 2, 15, 0, 1, 2, 9, 10], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

def entry2 : Sparse.Entry 4 := ⟨scheme2, [3], addr2⟩

theorem ok2 :
    LocalDoubleCut.Contraction.test grid4.rotate 4754 frames2 entry2
      (pool.extend plan 2) guard 2 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved2 : Star.Resolved 4 4754 (pool.extend plan 2) guard 2 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames2 entry2 (pool.extend plan 2) guard 2 ok2

def frames1 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 4, 9], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [0, 2], [0, 2], [2], [2], [0, 1, 2], [0, 1, 2], [1, 2], [1, 2]], ⟨![0, 11, 0, 1, 0, 14, 12, 15, 13, 0, 4, 14, 6, 13, 5], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![1, 4, 12], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2], [2], [2], [0, 2], [0, 2]], ⟨![0, 0, 11, 1, 0, 5, 7, 9, 11, 13, 9, 8, 0, 0, 8], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

def entry1 : Sparse.Entry 4 := ⟨scheme1, [5], addr1⟩

theorem ok1 :
    LocalDoubleCut.Contraction.test grid4.rotate 4754 frames1 entry1
      (pool.extend plan 1) guard 1 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved1 : Star.Resolved 4 4754 (pool.extend plan 1) guard 1 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames1 entry1 (pool.extend plan 1) guard 1 ok1

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [5], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [3], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [3], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [1], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [1], addr5⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [1], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [1], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [6], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [1], addr9⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [1], addr10⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [3], addr11⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [1], addr12⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [5], addr13⟩⟩
  | 14 => ⟨4, some ⟨scheme14, [6], addr14⟩⟩
  | 15 => ⟨4, some ⟨scheme15, [1], addr15⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [0, 1], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [1], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0, 2], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [1], addr20⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [1], addr21⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [1], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [1], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [1], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [1], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [2, 3], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [1], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [1], addr28⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [1], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [1], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [1], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [1], addr32⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [1], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [1], addr34⟩⟩
  | 35 => ⟨8, some ⟨scheme35, [1], addr35⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [1], addr36⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [1], addr37⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [1], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [1], addr39⟩⟩
  | 40 => ⟨8, some ⟨scheme40, [1], addr40⟩⟩
  | 41 => ⟨8, some ⟨scheme41, [1], addr41⟩⟩
  | 42 => ⟨8, some ⟨scheme42, [1], addr42⟩⟩
  | 43 => ⟨8, some ⟨scheme43, [3], addr43⟩⟩
  | 44 => ⟨8, some ⟨scheme44, [1], addr44⟩⟩
  | 45 => ⟨8, some ⟨scheme45, [1], addr45⟩⟩
  | 46 => ⟨8, some ⟨scheme46, [1], addr46⟩⟩
  | 47 => ⟨8, some ⟨scheme47, [1], addr47⟩⟩
  | 48 => ⟨8, some ⟨scheme48, [1, 4], addr48⟩⟩
  | 49 => ⟨8, some ⟨scheme49, [1], addr49⟩⟩
  | 50 => ⟨8, some ⟨scheme50, [1], addr50⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x6]

theorem paidImage0 : Star.test grid4.rotate plan pool guard hints bank ⟨0, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage8 : Star.test grid4.rotate plan pool guard hints bank ⟨8, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage51 : Star.test grid4.rotate plan pool guard hints bank ⟨51, by decide⟩ = true :=
  by kernel_check_true


end Levine.ChartWalshPrice.SignedPivot4_4754
