import Levine.ChartWalshData.SignedPivot4_4311Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_4311

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def entry5 : Sparse.Entry 4 := ⟨scheme5, [3], addr5⟩

theorem ok5 :
    LocalDoubleCut.Contraction.test grid4.rotate 4311 frames5 entry5
      (pool.extend plan 5) guard 5 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved5 : Star.Resolved 4 4311 (pool.extend plan 5) guard 5 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames5 entry5 (pool.extend plan 5) guard 5 ok5

def frames4 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 4, 8], ![[1], [0, 1], [0], [], [1], [0, 1], [0], [1, 2], [2], [0, 2], [0, 1, 2], [1, 2], [2], [0, 2], [0, 1, 2]], ⟨![1, 12, 0, 0, 0, 4, 11, 3, 0, 7, 10, 3, 2, 7, 14], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![0, 1, 8], ![[0], [1], [0, 1], [], [0], [1], [0, 1], [0, 2], [2], [0, 1, 2], [1, 2], [0, 2], [2], [0, 1, 2], [1, 2]], ⟨![0, 0, 13, 0, 1, 8, 6, 2, 0, 10, 6, 2, 2, 10, 2], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

def entry4 : Sparse.Entry 4 := ⟨scheme4, [], addr4⟩

theorem ok4 :
    LocalDoubleCut.Contraction.test grid4.rotate 4311 frames4 entry4
      (pool.extend plan 4) guard 4 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved4 : Star.Resolved 4 4311 (pool.extend plan 4) guard 4 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames4 entry4 (pool.extend plan 4) guard 4 ok4

def frames3 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![4, 6, 14], ![[0, 1], [0, 1], [], [1], [0], [0], [1], [1, 2], [0, 2], [0, 2], [1, 2], [2], [0, 1, 2], [0, 1, 2], [2]], ⟨![7, 7, 13, 6, 0, 9, 0, 6, 3, 9, 2, 0, 7, 15, 0], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

def entry3 : Sparse.Entry 4 := ⟨scheme3, [1], addr3⟩

theorem ok3 :
    LocalDoubleCut.Contraction.test grid4.rotate 4311 frames3 entry3
      (pool.extend plan 3) guard 3 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved3 : Star.Resolved 4 4311 (pool.extend plan 3) guard 3 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames3 entry3 (pool.extend plan 3) guard 3 ok3

def frames2 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 4, 8], ![[0], [], [0], [0, 1], [1], [0, 1], [1], [0, 2], [2], [0, 2], [2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2]], ⟨![13, 0, 0, 12, 0, 4, 7, 15, 0, 7, 6, 3, 14, 11, 14], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

def entry2 : Sparse.Entry 4 := ⟨scheme2, [0], addr2⟩

theorem ok2 :
    LocalDoubleCut.Contraction.test grid4.rotate 4311 frames2 entry2
      (pool.extend plan 2) guard 2 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved2 : Star.Resolved 4 4311 (pool.extend plan 2) guard 2 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames2 entry2 (pool.extend plan 2) guard 2 ok2

def frames1 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 4, 8], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], ⟨![0, 13, 0, 1, 0, 4, 10, 2, 0, 7, 11, 3, 3, 6, 14], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![1, 4, 8], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], ⟨![0, 0, 13, 1, 0, 9, 7, 2, 0, 10, 6, 3, 3, 11, 3], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

def entry1 : Sparse.Entry 4 := ⟨scheme1, [], addr1⟩

theorem ok1 :
    LocalDoubleCut.Contraction.test grid4.rotate 4311 frames1 entry1
      (pool.extend plan 1) guard 1 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved1 : Star.Resolved 4 4311 (pool.extend plan 1) guard 1 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames1 entry1 (pool.extend plan 1) guard 1 ok1

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [0], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [1], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [3], addr5⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [3], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [1], addr9⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [3], addr10⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [], addr11⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [3], addr12⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [], addr13⟩⟩
  | 14 => ⟨4, some ⟨scheme14, [], addr14⟩⟩
  | 15 => ⟨4, some ⟨scheme15, [3], addr15⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [0], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [0], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [0], addr20⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [0, 1], addr21⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [0], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [0], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [0], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [0], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [0, 1], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [0], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [0], addr28⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [1, 0], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [1, 2], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [1], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [1, 3], addr32⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [0], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [0], addr34⟩⟩
  | 35 => ⟨8, some ⟨scheme35, [0], addr35⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [0], addr36⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [1], addr37⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [0], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [0], addr39⟩⟩
  | 40 => ⟨8, some ⟨scheme40, [0], addr40⟩⟩
  | 41 => ⟨8, some ⟨scheme41, [1], addr41⟩⟩
  | 42 => ⟨8, some ⟨scheme42, [1], addr42⟩⟩
  | 43 => ⟨8, some ⟨scheme43, [3], addr43⟩⟩
  | 44 => ⟨8, some ⟨scheme44, [3], addr44⟩⟩
  | 45 => ⟨8, some ⟨scheme45, [3], addr45⟩⟩
  | 46 => ⟨8, some ⟨scheme46, [3], addr46⟩⟩
  | 47 => ⟨8, some ⟨scheme47, [0], addr47⟩⟩
  | 48 => ⟨8, some ⟨scheme48, [3], addr48⟩⟩
  | 49 => ⟨8, some ⟨scheme49, [0], addr49⟩⟩
  | 50 => ⟨8, some ⟨scheme50, [1], addr50⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x4]

theorem paidImage0 : Star.test grid4.rotate plan pool guard hints bank ⟨0, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage51 : Star.test grid4.rotate plan pool guard hints bank ⟨51, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage52 : Star.test grid4.rotate plan pool guard hints bank ⟨52, by decide⟩ = true :=
  by kernel_check_true


end Levine.ChartWalshPrice.SignedPivot4_4311
