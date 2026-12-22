import Levine.ChartWalshData.SignedPivot4_5253Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_5253

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def entry3 : Sparse.Entry 4 := ⟨scheme3, [0], addr3⟩

theorem ok3 :
    LocalDoubleCut.Contraction.test grid4.rotate 5253 frames3 entry3
      (pool.extend plan 3) guard 3 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved3 : Star.Resolved 4 5253 (pool.extend plan 3) guard 3 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames3 entry3 (pool.extend plan 3) guard 3 ok3

def frames1 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 4, 10], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [0, 2], [0, 2], [2], [2], [0, 1, 2], [0, 1, 2], [1, 2], [1, 2]], ⟨![0, 3, 0, 1, 0, 10, 8, 15, 13, 12, 0, 14, 10, 5, 5], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

def entry1 : Sparse.Entry 4 := ⟨scheme1, [], addr1⟩

theorem ok1 :
    LocalDoubleCut.Contraction.test grid4.rotate 5253 frames1 entry1
      (pool.extend plan 1) guard 1 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved1 : Star.Resolved 4 5253 (pool.extend plan 1) guard 1 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames1 entry1 (pool.extend plan 1) guard 1 ok1

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [], addr1⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [0], addr3⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [], addr6⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [0], addr8⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [0], addr11⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0], addr16⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [0], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0, 1], addr19⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [0], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [0], addr24⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [1], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [0], addr27⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [0], addr36⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [0], addr38⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x2]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 1, 2, 1, 0, 3, 1, 2, 3, 1, 3, 0, 1, 2], [(7, 6), (5, 6), (5, 0), (3, 2), (3, 1), (3, 0), (2, 1), (1, 2), (2, 1)]⟩
theorem descent0_ok : descent0.valid 5253 = true := by kernel_check_true

def descent1 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 1, 0, 2, 3, 0, 1, 2, 3, 1, 0, 2, 3, 1, 0], [(7, 5), (7, 4), (7, 3), (6, 7), (6, 5), (6, 3), (6, 1), (7, 6), (5, 7), (5, 6), (5, 3), (5, 1), (6, 5), (2, 1), (2, 0), (1, 3), (1, 2), (2, 1), (0, 2), (0, 1), (1, 0)]⟩
theorem descent1_ok : descent1.valid 5253 = true := by kernel_check_true

def descent2 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 1, 2, 3, 0, 1, 2, 3, 1, 0, 2, 3, 0, 1, 0], [(7, 6), (7, 5), (7, 4), (7, 3), (5, 7), (5, 4), (5, 3), (5, 2), (7, 5), (2, 3), (2, 0), (1, 3), (0, 2), (0, 1), (1, 0)]⟩
theorem descent2_ok : descent2.valid 5253 = true := by kernel_check_true

theorem paidImage0 : Star.test grid4.rotate plan pool guard hints bank ⟨0, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage51 : Star.test grid4.rotate plan pool guard hints bank ⟨51, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage52 : Star.test grid4.rotate plan pool guard hints bank ⟨52, by decide⟩ = true :=
  by kernel_check_true


end Levine.ChartWalshPrice.SignedPivot4_5253
