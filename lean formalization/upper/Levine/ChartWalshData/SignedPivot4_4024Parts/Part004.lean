import Levine.ChartWalshData.SignedPivot4_4024Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_4024

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def frames2 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 4, 9], ![[0], [], [0], [0, 1], [1], [0, 1], [1], [2], [0, 2], [2], [0, 2], [0, 1, 2], [1, 2], [0, 1, 2], [1, 2]], ⟨![7, 0, 0, 6, 0, 4, 3, 4, 15, 0, 7, 2, 5, 2, 13], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![2, 3, 8], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [0, 2], [2], [0, 2], [2], [0, 1, 2], [1, 2], [0, 1, 2], [1, 2]], ⟨![7, 0, 0, 0, 6, 2, 5, 11, 0, 15, 8, 11, 12, 11, 4], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

def entry2 : Sparse.Entry 4 := ⟨scheme2, [2], addr2⟩

theorem ok2 :
    LocalDoubleCut.Contraction.test grid4.rotate 4024 frames2 entry2
      (pool.extend plan 2) guard 2 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved2 : Star.Resolved 4 4024 (pool.extend plan 2) guard 2 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames2 entry2 (pool.extend plan 2) guard 2 ok2

def frames1 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 4, 8], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], ⟨![0, 7, 0, 1, 0, 4, 4, 12, 0, 15, 15, 13, 13, 10, 2], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![1, 4, 12], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2], [2], [2], [0, 2], [0, 2]], ⟨![0, 0, 7, 1, 0, 3, 3, 1, 13, 5, 5, 0, 0, 0, 8], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

def entry1 : Sparse.Entry 4 := ⟨scheme1, [], addr1⟩

theorem ok1 :
    LocalDoubleCut.Contraction.test grid4.rotate 4024 frames1 entry1
      (pool.extend plan 1) guard 1 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved1 : Star.Resolved 4 4024 (pool.extend plan 1) guard 1 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames1 entry1 (pool.extend plan 1) guard 1 ok1

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [2], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [], addr3⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [3], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [2], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [3], addr9⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [2], addr10⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [3], addr11⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [2], addr12⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [4], addr13⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0], addr16⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [0], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0, 1], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [0], addr20⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [0], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [0], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [0], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [0], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [0], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [0], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [0], addr28⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [0, 2], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [0], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [2, 0], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [1], addr32⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [2], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [2], addr34⟩⟩
  | 35 => ⟨8, some ⟨scheme35, [2], addr35⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [2], addr36⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [2, 0], addr37⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [2], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [2], addr39⟩⟩
  | 45 => ⟨8, some ⟨scheme45, [2], addr45⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x5]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 1, 2, 1, 3, 0, 1, 0, 2, 3, 1, 0, 2], [(6, 7), (6, 4), (5, 4), (2, 1), (1, 3), (1, 2), (2, 1)]⟩
theorem descent0_ok : descent0.valid 4024 = true := by kernel_check_true

theorem paidImage0 : Star.test grid4.rotate plan pool guard hints bank ⟨0, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage51 : Star.test grid4.rotate plan pool guard hints bank ⟨51, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage52 : Star.test grid4.rotate plan pool guard hints bank ⟨52, by decide⟩ = true :=
  by kernel_check_true


end Levine.ChartWalshPrice.SignedPivot4_4024
