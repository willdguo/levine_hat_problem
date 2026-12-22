import Levine.ChartWalshData.SignedPivot4_3893Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_3893

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem resolved6 : Star.Resolved 4 3893 (pool.extend plan 6) guard 6 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames6 entry6 (pool.extend plan 6) guard 6 ok6

def frames3 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![4, 9, 10], ![[1, 2], [1, 2], [], [0, 1, 2], [0], [0], [0, 1, 2], [2], [1], [1], [2], [0, 1], [0, 2], [0, 2], [0, 1]], ⟨![8, 8, 15, 9, 0, 3, 11, 4, 12, 0, 0, 5, 5, 5, 13], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![3, 4, 11], ![[0, 1], [0, 1], [], [0], [1], [1], [0], [0, 2], [1, 2], [1, 2], [0, 2], [2], [0, 1, 2], [0, 1, 2], [2]], ⟨![1, 1, 15, 0, 0, 3, 2, 8, 9, 5, 12, 0, 9, 9, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

def entry3 : Sparse.Entry 4 := ⟨scheme3, [3], addr3⟩

theorem ok3 :
    LocalDoubleCut.Contraction.test grid4.rotate 3893 frames3 entry3
      (pool.extend plan 3) guard 3 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved3 : Star.Resolved 4 3893 (pool.extend plan 3) guard 3 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames3 entry3 (pool.extend plan 3) guard 3 ok3

def frames2 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 4, 10], ![[0], [], [0], [0, 1], [1], [0, 1], [1], [0, 2], [2], [0, 2], [2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2]], ⟨![15, 0, 0, 14, 0, 12, 3, 11, 4, 7, 0, 13, 10, 5, 10], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![2, 4, 7], ![[0], [], [0], [0, 1], [1], [0, 1], [1], [2], [0, 2], [2], [0, 2], [0, 1, 2], [1, 2], [0, 1, 2], [1, 2]], ⟨![15, 0, 0, 14, 0, 12, 3, 0, 15, 12, 11, 6, 1, 14, 1], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

def entry2 : Sparse.Entry 4 := ⟨scheme2, [], addr2⟩

theorem ok2 :
    LocalDoubleCut.Contraction.test grid4.rotate 3893 frames2 entry2
      (pool.extend plan 2) guard 2 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved2 : Star.Resolved 4 3893 (pool.extend plan 2) guard 2 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames2 entry2 (pool.extend plan 2) guard 2 ok2

def frames1 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 4, 10], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [0, 2], [0, 2], [2], [2], [0, 1, 2], [0, 1, 2], [1, 2], [1, 2]], ⟨![0, 15, 0, 1, 0, 12, 12, 11, 11, 8, 0, 2, 10, 5, 5], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![2, 4, 7], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], ⟨![0, 15, 0, 1, 0, 12, 12, 0, 0, 3, 11, 9, 1, 14, 14], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

def entry1 : Sparse.Entry 4 := ⟨scheme1, [], addr1⟩

theorem ok1 :
    LocalDoubleCut.Contraction.test grid4.rotate 3893 frames1 entry1
      (pool.extend plan 1) guard 1 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved1 : Star.Resolved 4 3893 (pool.extend plan 1) guard 1 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames1 entry1 (pool.extend plan 1) guard 1 ok1

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [3], addr3⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [1], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [0], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [1], addr9⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [], addr10⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [4], addr11⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [], addr12⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [5], addr13⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0], addr16⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [0], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [0], addr20⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [0], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [0], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [0], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [0, 1], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [0], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [0], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [0, 2], addr28⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [0], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [0], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [0, 1], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [0], addr32⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [0], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [0], addr34⟩⟩
  | 35 => ⟨8, some ⟨scheme35, [0], addr35⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [0], addr36⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [0], addr37⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [0], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [0], addr39⟩⟩
  | 45 => ⟨8, some ⟨scheme45, [0], addr45⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x6]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 1, 2, 1, 3, 0, 1, 0, 2, 3, 1, 0, 2], [(7, 4), (6, 4), (5, 4), (2, 1), (1, 3), (1, 2), (2, 1)]⟩
theorem descent0_ok : descent0.valid 3893 = true := by kernel_check_true

theorem paidImage0 : Star.test grid4.rotate plan pool guard hints bank ⟨0, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage51 : Star.test grid4.rotate plan pool guard hints bank ⟨51, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage52 : Star.test grid4.rotate plan pool guard hints bank ⟨52, by decide⟩ = true :=
  by kernel_check_true


end Levine.ChartWalshPrice.SignedPivot4_3893
