import Levine.ChartWalshData.SignedPivot4_4123Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_4123

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def frames8 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![1, 10, 12], ![[0, 1], [0], [1], [0, 1, 2], [2], [1, 2], [0, 2], [], [0, 1], [0], [1], [0, 1, 2], [2], [1, 2], [0, 2]], ⟨![12, 0, 15, 4, 9, 6, 10, 0, 12, 8, 0, 0, 0, 4, 8], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

def entry8 : Sparse.Entry 4 := ⟨scheme8, [1], addr8⟩

theorem ok8 :
    LocalDoubleCut.Contraction.test grid4.rotate 4123 frames8 entry8
      (pool.extend plan 8) guard 8 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved8 : Star.Resolved 4 4123 (pool.extend plan 8) guard 8 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames8 entry8 (pool.extend plan 8) guard 8 ok8

def frames7 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![1, 2, 9], ![[0, 1], [0], [1], [1], [0], [0, 1], [], [0, 2], [1, 2], [2], [0, 1, 2], [0, 1, 2], [2], [1, 2], [0, 2]], ⟨![3, 0, 0, 3, 1, 1, 2, 8, 11, 0, 7, 15, 0, 11, 8], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

def entry7 : Sparse.Entry 4 := ⟨scheme7, [1], addr7⟩

theorem ok7 :
    LocalDoubleCut.Contraction.test grid4.rotate 4123 frames7 entry7
      (pool.extend plan 7) guard 7 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved7 : Star.Resolved 4 4123 (pool.extend plan 7) guard 7 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames7 entry7 (pool.extend plan 7) guard 7 ok7

def frames6 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![1, 2, 9], ![[0, 1], [0], [1], [0], [1], [], [0, 1], [0, 2], [1, 2], [2], [0, 1, 2], [2], [0, 1, 2], [0, 2], [1, 2]], ⟨![3, 0, 0, 0, 2, 2, 1, 8, 11, 0, 7, 12, 3, 8, 11], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

def entry6 : Sparse.Entry 4 := ⟨scheme6, [1], addr6⟩

theorem ok6 :
    LocalDoubleCut.Contraction.test grid4.rotate 4123 frames6 entry6
      (pool.extend plan 6) guard 6 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved6 : Star.Resolved 4 4123 (pool.extend plan 6) guard 6 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames6 entry6 (pool.extend plan 6) guard 6 ok6

def frames3 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![1, 5, 9], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [0, 2], [2], [2], [0, 2], [1, 2], [0, 1, 2], [0, 1, 2], [1, 2]], ⟨![0, 0, 3, 2, 3, 0, 0, 8, 8, 0, 4, 14, 2, 10, 10], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

def entry3 : Sparse.Entry 4 := ⟨scheme3, [1], addr3⟩

theorem ok3 :
    LocalDoubleCut.Contraction.test grid4.rotate 4123 frames3 entry3
      (pool.extend plan 3) guard 3 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved3 : Star.Resolved 4 4123 (pool.extend plan 3) guard 3 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames3 entry3 (pool.extend plan 3) guard 3 ok3

def frames2 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 3, 9], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [2], [0, 2], [2], [0, 2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2]], ⟨![3, 0, 0, 0, 2, 2, 1, 8, 11, 0, 7, 12, 3, 8, 11], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![2, 4, 10], ![[0], [], [0], [0, 1], [1], [0, 1], [1], [0, 2], [2], [0, 2], [2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2]], ⟨![3, 0, 0, 2, 0, 0, 3, 15, 12, 7, 0, 9, 6, 13, 14], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

def entry2 : Sparse.Entry 4 := ⟨scheme2, [], addr2⟩

theorem ok2 :
    LocalDoubleCut.Contraction.test grid4.rotate 4123 frames2 entry2
      (pool.extend plan 2) guard 2 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved2 : Star.Resolved 4 4123 (pool.extend plan 2) guard 2 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames2 entry2 (pool.extend plan 2) guard 2 ok2

def frames1 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![1, 4, 9], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [0, 2], [0, 2], [2], [2], [0, 1, 2], [0, 1, 2], [1, 2], [1, 2]], ⟨![0, 0, 3, 1, 0, 3, 3, 8, 8, 0, 4, 13, 1, 9, 9], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![2, 4, 10], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [0, 2], [0, 2], [2], [2], [0, 1, 2], [0, 1, 2], [1, 2], [1, 2]], ⟨![0, 3, 0, 1, 0, 0, 0, 15, 15, 4, 0, 10, 6, 13, 13], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

def entry1 : Sparse.Entry 4 := ⟨scheme1, [], addr1⟩

theorem ok1 :
    LocalDoubleCut.Contraction.test grid4.rotate 4123 frames1 entry1
      (pool.extend plan 1) guard 1 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved1 : Star.Resolved 4 4123 (pool.extend plan 1) guard 1 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames1 entry1 (pool.extend plan 1) guard 1 ok1

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [1], addr3⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [1], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [1], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [1], addr8⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [1], addr10⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [1], addr11⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0], addr16⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [1], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [1], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [1], addr20⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [1, 0], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [0], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [1], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [1], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [1], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [1], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [1, 0], addr28⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [1], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [1], addr32⟩⟩
  | 35 => ⟨8, some ⟨scheme35, [1], addr35⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [1], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [1], addr39⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x10000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[1, 2, 1, 3, 1, 2], [(7, 6), (5, 4), (2, 1), (1, 2), (2, 1), (0, 3)]⟩
theorem descent0_ok : descent0.valid 4123 = true := by kernel_check_true

def descent1 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 1, 2, 1, 3, 0, 1, 0, 2, 3, 1, 0, 2], [(5, 4), (2, 1), (1, 3), (1, 2), (2, 1)]⟩
theorem descent1_ok : descent1.valid 4123 = true := by kernel_check_true

theorem paidImage0 : Star.test grid4.rotate plan pool guard hints bank ⟨0, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage51 : Star.test grid4.rotate plan pool guard hints bank ⟨51, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage52 : Star.test grid4.rotate plan pool guard hints bank ⟨52, by decide⟩ = true :=
  by kernel_check_true


end Levine.ChartWalshPrice.SignedPivot4_4123
