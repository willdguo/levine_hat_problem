import Levine.ChartWalshData.SignedPivot4_4697Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_4697

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem resolved16 : Star.Resolved 4 4697 (pool.extend plan 16) guard 16 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames16 entry16 (pool.extend plan 16) guard 16 ok16

def frames14 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 5, 6], ![[1, 2], [0, 1, 2], [0], [0, 2], [0, 1], [1], [2], [1], [2], [0, 2], [0, 1], [0, 1, 2], [0], [], [1, 2]], ⟨![10, 7, 0, 15, 4, 0, 0, 8, 0, 7, 1, 15, 9, 8, 2], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![0, 4, 5], ![[0], [0, 1, 2], [1, 2], [0, 1], [1], [2], [0, 2], [2], [0, 2], [0, 1], [1], [0, 1, 2], [1, 2], [], [0]], ⟨![0, 9, 4, 1, 0, 0, 10, 8, 10, 9, 5, 1, 13, 8, 8], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

def entry14 : Sparse.Entry 4 := ⟨scheme14, [2], addr14⟩

theorem ok14 :
    LocalDoubleCut.Contraction.test grid4.rotate 4697 frames14 entry14
      (pool.extend plan 14) guard 14 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved14 : Star.Resolved 4 4697 (pool.extend plan 14) guard 14 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames14 entry14 (pool.extend plan 14) guard 14 ok14

def frames11 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 6, 8], ![[0], [2], [0, 2], [0, 1, 2], [1, 2], [0, 1], [1], [0, 2], [2], [0], [], [1], [0, 1], [1, 2], [0, 1, 2]], ⟨![0, 2, 15, 0, 1, 10, 0, 2, 0, 8, 4, 10, 6, 8, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩]⟩⟩]

def entry11 : Sparse.Entry 4 := ⟨scheme11, [0], addr11⟩

theorem ok11 :
    LocalDoubleCut.Contraction.test grid4.rotate 4697 frames11 entry11
      (pool.extend plan 11) guard 11 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved11 : Star.Resolved 4 4697 (pool.extend plan 11) guard 11 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames11 entry11 (pool.extend plan 11) guard 11 ok11

def frames8 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 6, 8], ![[2], [0, 2], [0], [0, 1], [0, 1, 2], [1, 2], [1], [], [2], [0, 2], [0], [0, 1], [0, 1, 2], [1, 2], [1]], ⟨![2, 15, 0, 15, 12, 8, 0, 0, 0, 7, 9, 7, 9, 8, 10], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![0, 1, 4], ![[0], [1], [0, 1], [0, 2], [2], [0, 1, 2], [1, 2], [], [0], [1], [0, 1], [0, 2], [2], [0, 1, 2], [1, 2]], ⟨![0, 0, 13, 1, 0, 9, 3, 0, 2, 8, 4, 9, 5, 9, 9], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

def entry8 : Sparse.Entry 4 := ⟨scheme8, [2], addr8⟩

theorem ok8 :
    LocalDoubleCut.Contraction.test grid4.rotate 4697 frames8 entry8
      (pool.extend plan 8) guard 8 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved8 : Star.Resolved 4 4697 (pool.extend plan 8) guard 8 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames8 entry8 (pool.extend plan 8) guard 8 ok8

def frames7 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 5, 8], ![[1], [0, 1], [0], [0], [0, 1], [1], [], [1, 2], [2], [0, 2], [0, 1, 2], [0, 1, 2], [0, 2], [2], [1, 2]], ⟨![8, 5, 0, 13, 4, 0, 2, 10, 0, 7, 3, 15, 11, 10, 2], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![0, 4, 8], ![[0], [1], [0, 1], [0, 1], [1], [0], [], [0, 2], [2], [0, 1, 2], [1, 2], [1, 2], [0, 1, 2], [2], [0, 2]], ⟨![0, 1, 12, 1, 0, 8, 2, 2, 0, 11, 7, 11, 7, 10, 10], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![0, 2, 7], ![[0], [0, 1], [1], [1], [0, 1], [0], [], [2], [0, 2], [0, 1, 2], [1, 2], [1, 2], [0, 1, 2], [0, 2], [2]], ⟨![0, 13, 0, 13, 12, 8, 2, 0, 2, 5, 9, 5, 9, 8, 8], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

def entry7 : Sparse.Entry 4 := ⟨scheme7, [], addr7⟩

theorem ok7 :
    LocalDoubleCut.Contraction.test grid4.rotate 4697 frames7 entry7
      (pool.extend plan 7) guard 7 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved7 : Star.Resolved 4 4697 (pool.extend plan 7) guard 7 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames7 entry7 (pool.extend plan 7) guard 7 ok7

def frames6 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![6, 8, 10], ![[0], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2], [], [0], [0, 1], [1], [0, 2], [2], [0, 2], [2], [0, 1], [1]], ⟨![2, 6, 9, 6, 5, 8, 0, 0, 0, 14, 0, 14, 0, 8, 10], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

def entry6 : Sparse.Entry 4 := ⟨scheme6, [0], addr6⟩

theorem ok6 :
    LocalDoubleCut.Contraction.test grid4.rotate 4697 frames6 entry6
      (pool.extend plan 6) guard 6 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved6 : Star.Resolved 4 4697 (pool.extend plan 6) guard 6 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames6 entry6 (pool.extend plan 6) guard 6 ok6

def frames3 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 5, 8], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [0, 2], [2], [2], [0, 2], [1, 2], [0, 1, 2], [0, 1, 2], [1, 2]], ⟨![0, 0, 13, 8, 9, 0, 10, 2, 0, 10, 6, 2, 14, 2, 2], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩]⟩⟩]

def entry3 : Sparse.Entry 4 := ⟨scheme3, [0], addr3⟩

theorem ok3 :
    LocalDoubleCut.Contraction.test grid4.rotate 4697 frames3 entry3
      (pool.extend plan 3) guard 3 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved3 : Star.Resolved 4 4697 (pool.extend plan 3) guard 3 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames3 entry3 (pool.extend plan 3) guard 3 ok3

def frames2 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 6, 8], ![[0], [], [0], [0, 1], [1], [0, 1], [1], [0, 2], [2], [0, 2], [2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2]], ⟨![0, 0, 13, 2, 3, 10, 0, 2, 0, 10, 6, 8, 4, 8, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![2, 3, 7], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [2], [0, 2], [2], [0, 2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2]], ⟨![13, 0, 0, 0, 12, 8, 15, 0, 15, 8, 9, 8, 9, 8, 5], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

def entry2 : Sparse.Entry 4 := ⟨scheme2, [0], addr2⟩

theorem ok2 :
    LocalDoubleCut.Contraction.test grid4.rotate 4697 frames2 entry2
      (pool.extend plan 2) guard 2 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved2 : Star.Resolved 4 4697 (pool.extend plan 2) guard 2 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames2 entry2 (pool.extend plan 2) guard 2 ok2

def frames1 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![5, 8, 10], ![[], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2], [0], [0], [1], [1], [2], [2], [0, 2], [0, 2], [0, 1], [0, 1]], ⟨![0, 6, 11, 14, 15, 0, 10, 2, 0, 12, 0, 4, 8, 2, 2], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

def entry1 : Sparse.Entry 4 := ⟨scheme1, [0], addr1⟩

theorem ok1 :
    LocalDoubleCut.Contraction.test grid4.rotate 4697 frames1 entry1
      (pool.extend plan 1) guard 1 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved1 : Star.Resolved 4 4697 (pool.extend plan 1) guard 1 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames1 entry1 (pool.extend plan 1) guard 1 ok1

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [0], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [0], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [0], addr3⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [0], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [2], addr8⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [0], addr11⟩⟩
  | 14 => ⟨4, some ⟨scheme14, [2], addr14⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0], addr16⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [0], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [0], addr20⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [0], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [0], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [0], addr24⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [0], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [0], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [0], addr28⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [0], addr36⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [1], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [1], addr39⟩⟩
  | 40 => ⟨8, some ⟨scheme40, [1, 0, 2], addr40⟩⟩
  | 41 => ⟨8, some ⟨scheme41, [2, 0], addr41⟩⟩
  | 50 => ⟨8, some ⟨scheme50, [2], addr50⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x10000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[1], [(7, 4), (6, 4), (2, 1), (1, 2), (2, 1)]⟩
theorem descent0_ok : descent0.valid 4697 = true := by kernel_check_true

def descent1 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 0], [(7, 5), (7, 2), (7, 1), (7, 0), (3, 2), (3, 1), (3, 0), (2, 1), (1, 2), (1, 0), (2, 1)]⟩
theorem descent1_ok : descent1.valid 4697 = true := by kernel_check_true

def descent2 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 0, 1], [(7, 5), (7, 4), (7, 2), (7, 1), (7, 0), (6, 4), (3, 2), (3, 1), (3, 0), (2, 0), (1, 0)]⟩
theorem descent2_ok : descent2.valid 4697 = true := by kernel_check_true

theorem paidImage0 : Star.test grid4.rotate plan pool guard hints bank ⟨0, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage51 : Star.test grid4.rotate plan pool guard hints bank ⟨51, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage52 : Star.test grid4.rotate plan pool guard hints bank ⟨52, by decide⟩ = true :=
  by kernel_check_true


end Levine.ChartWalshPrice.SignedPivot4_4697
