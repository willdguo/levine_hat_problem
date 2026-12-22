import Levine.ChartWalshData.SignedPivot4_5537Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_5537

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def entry18 : Sparse.Entry 8 := ⟨scheme18, [1, 2], addr18⟩

theorem ok18 :
    LocalDoubleCut.Contraction.test grid4.rotate 5537 frames18 entry18
      (pool.extend plan 18) guard 18 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved18 : Star.Resolved 4 5537 (pool.extend plan 18) guard 18 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames18 entry18 (pool.extend plan 18) guard 18 ok18

def frames16 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![4, 12], ![[], [], [], [0], [0], [0], [0], [0, 1], [0, 1], [0, 1], [0, 1], [1], [1], [1], [1]], ⟨![0, 0, 9, 1, 0, 11, 11, 5, 7, 5, 1, 4, 0, 4, 12], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![5, 10], ![[], [], [], [0], [0], [0], [0], [1], [1], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1]], ⟨![0, 0, 9, 10, 11, 0, 0, 4, 6, 4, 0, 14, 10, 14, 6], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![3, 9], ![[], [], [], [0], [0], [0], [0], [1], [1], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1]], ⟨![0, 0, 9, 0, 1, 10, 10, 0, 2, 0, 4, 0, 4, 0, 8], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

def entry16 : Sparse.Entry 8 := ⟨scheme16, [0, 1], addr16⟩

theorem ok16 :
    LocalDoubleCut.Contraction.test grid4.rotate 5537 frames16 entry16
      (pool.extend plan 16) guard 16 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved16 : Star.Resolved 4 5537 (pool.extend plan 16) guard 16 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames16 entry16 (pool.extend plan 16) guard 16 ok16

def frames14 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 2, 10], ![[0], [0, 1], [1], [0, 2], [2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2], [0, 2], [2], [0, 1], [1], [], [0]], ⟨![0, 9, 0, 4, 5, 7, 7, 13, 15, 4, 0, 9, 13, 0, 8], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![2, 4, 6], ![[0, 1, 2], [1, 2], [0], [0, 2], [1], [0, 1], [2], [0, 1], [2], [0, 2], [1], [1, 2], [0], [], [0, 1, 2]], ⟨![2, 11, 0, 3, 0, 2, 0, 8, 8, 3, 5, 11, 13, 0, 10], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

def entry14 : Sparse.Entry 4 := ⟨scheme14, [2], addr14⟩

theorem ok14 :
    LocalDoubleCut.Contraction.test grid4.rotate 5537 frames14 entry14
      (pool.extend plan 14) guard 14 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved14 : Star.Resolved 4 5537 (pool.extend plan 14) guard 14 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames14 entry14 (pool.extend plan 14) guard 14 ok14

def frames11 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 2, 12], ![[0], [0, 1], [1], [0, 1, 2], [1, 2], [2], [0, 2], [1], [0, 1], [0], [], [0, 2], [2], [1, 2], [0, 1, 2]], ⟨![0, 9, 0, 13, 12, 14, 14, 9, 11, 0, 4, 4, 0, 13, 5], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![0, 4, 5], ![[0], [0, 1, 2], [1, 2], [0, 1], [1], [2], [0, 2], [1, 2], [0, 1, 2], [0], [], [0, 2], [2], [1], [0, 1]], ⟨![0, 11, 2, 1, 0, 0, 0, 11, 9, 0, 4, 10, 14, 1, 9], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![2, 4, 6], ![[0, 1, 2], [1, 2], [0], [0, 2], [1], [0, 1], [2], [0], [1, 2], [0, 1, 2], [], [2], [0, 1], [1], [0, 2]], ⟨![2, 11, 0, 3, 0, 2, 0, 9, 9, 2, 4, 10, 12, 1, 11], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

def entry11 : Sparse.Entry 4 := ⟨scheme11, [], addr11⟩

theorem ok11 :
    LocalDoubleCut.Contraction.test grid4.rotate 5537 frames11 entry11
      (pool.extend plan 11) guard 11 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved11 : Star.Resolved 4 5537 (pool.extend plan 11) guard 11 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames11 entry11 (pool.extend plan 11) guard 11 ok11

def frames8 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 2, 12], ![[0], [0, 1], [1], [0, 2], [2], [1, 2], [0, 1, 2], [], [0], [0, 1], [1], [0, 2], [2], [1, 2], [0, 1, 2]], ⟨![0, 9, 0, 4, 5, 7, 7, 0, 2, 9, 13, 4, 0, 13, 5], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![2, 4, 6], ![[0, 1, 2], [1, 2], [0], [0, 2], [1], [0, 1], [2], [], [0, 1, 2], [1, 2], [0], [0, 2], [1], [0, 1], [2]], ⟨![2, 11, 0, 3, 0, 2, 0, 0, 0, 11, 13, 3, 5, 8, 2], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

def entry8 : Sparse.Entry 4 := ⟨scheme8, [2], addr8⟩

theorem ok8 :
    LocalDoubleCut.Contraction.test grid4.rotate 5537 frames8 entry8
      (pool.extend plan 8) guard 8 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved8 : Star.Resolved 4 5537 (pool.extend plan 8) guard 8 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames8 entry8 (pool.extend plan 8) guard 8 ok8

def frames6 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 2, 10], ![[0], [0, 1], [1], [0, 1], [1], [], [0], [1, 2], [0, 1, 2], [0, 2], [2], [0, 2], [2], [1, 2], [0, 1, 2]], ⟨![0, 9, 0, 9, 8, 10, 10, 13, 15, 4, 0, 4, 0, 13, 5], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![4, 6, 8], ![[1], [0, 1], [0], [0, 1], [0], [], [1], [1, 2], [2], [0, 2], [0, 1, 2], [0, 2], [0, 1, 2], [1, 2], [2]], ⟨![10, 11, 8, 11, 0, 10, 0, 8, 0, 3, 13, 3, 13, 8, 10], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

def entry6 : Sparse.Entry 4 := ⟨scheme6, [5], addr6⟩

theorem ok6 :
    LocalDoubleCut.Contraction.test grid4.rotate 5537 frames6 entry6
      (pool.extend plan 6) guard 6 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved6 : Star.Resolved 4 5537 (pool.extend plan 6) guard 6 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames6 entry6 (pool.extend plan 6) guard 6 ok6

def frames3 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 5, 10], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [2], [0, 2], [0, 2], [2], [0, 1, 2], [1, 2], [1, 2], [0, 1, 2]], ⟨![0, 0, 9, 10, 11, 0, 0, 4, 6, 4, 0, 14, 10, 14, 6], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![4, 8, 10], ![[1, 2], [1, 2], [], [0, 1, 2], [0], [0], [0, 1, 2], [2], [1], [1], [2], [0, 1], [0, 2], [0, 2], [0, 1]], ⟨![6, 6, 9, 7, 0, 11, 13, 4, 0, 2, 0, 3, 1, 5, 11], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

def entry3 : Sparse.Entry 4 := ⟨scheme3, [0], addr3⟩

theorem ok3 :
    LocalDoubleCut.Contraction.test grid4.rotate 5537 frames3 entry3
      (pool.extend plan 3) guard 3 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved3 : Star.Resolved 4 5537 (pool.extend plan 3) guard 3 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames3 entry3 (pool.extend plan 3) guard 3 ok3

def frames2 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 4, 10], ![[0], [], [0], [0, 1], [1], [0, 1], [1], [0, 2], [2], [0, 2], [2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2]], ⟨![0, 0, 9, 1, 0, 11, 11, 4, 6, 4, 0, 5, 1, 5, 13], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![2, 5, 10], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [0, 2], [2], [0, 2], [2], [0, 1, 2], [1, 2], [0, 1, 2], [1, 2]], ⟨![9, 0, 0, 10, 2, 0, 9, 13, 6, 13, 0, 7, 10, 7, 6], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

def entry2 : Sparse.Entry 4 := ⟨scheme2, [2], addr2⟩

theorem ok2 :
    LocalDoubleCut.Contraction.test grid4.rotate 5537 frames2 entry2
      (pool.extend plan 2) guard 2 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved2 : Star.Resolved 4 5537 (pool.extend plan 2) guard 2 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames2 entry2 (pool.extend plan 2) guard 2 ok2

def frames1 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 8, 12], ![[], [0], [0], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2]], ⟨![0, 9, 0, 6, 7, 5, 5, 2, 0, 11, 15, 4, 0, 13, 5], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![4, 5, 8], ![[], [0, 1], [0, 1], [0], [0], [1], [1], [2], [2], [0, 1, 2], [0, 1, 2], [0, 2], [0, 2], [1, 2], [1, 2]], ⟨![0, 11, 2, 1, 0, 0, 0, 2, 0, 9, 13, 3, 7, 8, 0], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

def entry1 : Sparse.Entry 4 := ⟨scheme1, [1], addr1⟩

theorem ok1 :
    LocalDoubleCut.Contraction.test grid4.rotate 5537 frames1 entry1
      (pool.extend plan 1) guard 1 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved1 : Star.Resolved 4 5537 (pool.extend plan 1) guard 1 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames1 entry1 (pool.extend plan 1) guard 1 ok1

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [1], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [2], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [0], addr3⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [5], addr6⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [2], addr8⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [], addr11⟩⟩
  | 14 => ⟨4, some ⟨scheme14, [2], addr14⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 1], addr16⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [1, 2], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0, 3, 2], addr19⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [2, 1, 4, 5], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [1, 6], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [2], addr24⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [0], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [6], addr27⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [5], addr36⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [2], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [4, 6], addr39⟩⟩
  | 40 => ⟨8, some ⟨scheme40, [2], addr40⟩⟩
  | 41 => ⟨8, some ⟨scheme41, [3], addr41⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x10000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[1], [(7, 4), (2, 1), (1, 2), (2, 1)]⟩
theorem descent0_ok : descent0.valid 5537 = true := by kernel_check_true

def descent1 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 3, 0, 1, 0, 3, 0], [(7, 6), (7, 4), (7, 0), (5, 6), (5, 4), (5, 0), (2, 1), (1, 2), (1, 0), (2, 1)]⟩
theorem descent1_ok : descent1.valid 5537 = true := by kernel_check_true

def descent2 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[3, 1, 2, 3, 1, 0, 3, 0, 1, 2, 3, 1, 3], [(5, 6), (5, 4), (5, 0), (3, 2), (3, 1), (3, 0)]⟩
theorem descent2_ok : descent2.valid 5537 = true := by kernel_check_true

def descent3 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 1, 2, 1, 0, 3, 1, 2, 3, 1, 3, 0, 1, 2], [(7, 4), (5, 6), (5, 4), (5, 0), (3, 2), (3, 1), (3, 0), (2, 1), (1, 2), (2, 1)]⟩
theorem descent3_ok : descent3.valid 5537 = true := by kernel_check_true

theorem paidImage0 : Star.test grid4.rotate plan pool guard hints bank ⟨0, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage51 : Star.test grid4.rotate plan pool guard hints bank ⟨51, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage52 : Star.test grid4.rotate plan pool guard hints bank ⟨52, by decide⟩ = true :=
  by kernel_check_true


end Levine.ChartWalshPrice.SignedPivot4_5537
