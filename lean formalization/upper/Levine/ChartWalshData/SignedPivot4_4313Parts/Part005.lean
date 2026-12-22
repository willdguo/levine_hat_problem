import Levine.ChartWalshData.SignedPivot4_4313Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_4313

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem resolved7 : Star.Resolved 4 4313 (pool.extend plan 7) guard 7 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames7 entry7 (pool.extend plan 7) guard 7 ok7

def frames6 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 10, 14], ![[0, 1, 2], [1, 2], [0], [1, 2], [0], [], [0, 1, 2], [0, 1], [2], [0, 2], [1], [0, 2], [1], [0, 1], [2]], ⟨![9, 4, 0, 4, 12, 8, 7, 9, 2, 5, 0, 13, 4, 1, 0], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![0, 3, 8], ![[0], [1], [0, 1], [1], [0, 1], [], [0], [0, 2], [2], [0, 1, 2], [1, 2], [0, 1, 2], [1, 2], [0, 2], [2]], ⟨![0, 0, 13, 0, 1, 8, 14, 2, 0, 10, 6, 2, 2, 10, 2], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

def entry6 : Sparse.Entry 4 := ⟨scheme6, [4], addr6⟩

theorem ok6 :
    LocalDoubleCut.Contraction.test grid4.rotate 4313 frames6 entry6
      (pool.extend plan 6) guard 6 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved6 : Star.Resolved 4 4313 (pool.extend plan 6) guard 6 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames6 entry6 (pool.extend plan 6) guard 6 ok6

def frames5 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 8, 10], ![[0, 1, 2], [1, 2], [0], [0, 1, 2], [], [0], [1, 2], [0, 2], [1], [0, 1], [2], [1], [0, 2], [2], [0, 1]], ⟨![11, 6, 0, 11, 1, 5, 8, 9, 0, 7, 0, 2, 9, 12, 15], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

def entry5 : Sparse.Entry 4 := ⟨scheme5, [2], addr5⟩

theorem ok5 :
    LocalDoubleCut.Contraction.test grid4.rotate 4313 frames5 entry5
      (pool.extend plan 5) guard 5 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved5 : Star.Resolved 4 4313 (pool.extend plan 5) guard 5 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames5 entry5 (pool.extend plan 5) guard 5 ok5

def frames4 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 2, 10], ![[0], [0, 1], [1], [], [0], [0, 1], [1], [1, 2], [0, 1, 2], [0, 2], [2], [1, 2], [0, 1, 2], [0, 2], [2]], ⟨![0, 13, 0, 0, 1, 5, 3, 9, 11, 12, 0, 9, 9, 12, 4], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![2, 4, 8], ![[1], [0, 1], [0], [], [1], [0, 1], [0], [1, 2], [2], [0, 2], [0, 1, 2], [1, 2], [2], [0, 2], [0, 1, 2]], ⟨![1, 12, 0, 0, 0, 4, 3, 3, 0, 7, 10, 3, 2, 7, 14], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

def entry4 : Sparse.Entry 4 := ⟨scheme4, [], addr4⟩

theorem ok4 :
    LocalDoubleCut.Contraction.test grid4.rotate 4313 frames4 entry4
      (pool.extend plan 4) guard 4 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved4 : Star.Resolved 4 4313 (pool.extend plan 4) guard 4 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames4 entry4 (pool.extend plan 4) guard 4 ok4

def frames3 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![4, 8, 10], ![[1, 2], [1, 2], [], [0, 1, 2], [0], [0], [0, 1, 2], [2], [1], [1], [2], [0, 1], [0, 2], [0, 2], [0, 1]], ⟨![6, 6, 13, 7, 0, 9, 9, 4, 0, 10, 0, 3, 5, 13, 3], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![0, 3, 8], ![[0], [0], [], [1], [0, 1], [0, 1], [1], [0, 2], [2], [2], [0, 2], [0, 1, 2], [1, 2], [1, 2], [0, 1, 2]], ⟨![0, 0, 13, 0, 1, 8, 14, 2, 0, 10, 6, 2, 2, 10, 2], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

def entry3 : Sparse.Entry 4 := ⟨scheme3, [2], addr3⟩

theorem ok3 :
    LocalDoubleCut.Contraction.test grid4.rotate 4313 frames3 entry3
      (pool.extend plan 3) guard 3 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved3 : Star.Resolved 4 4313 (pool.extend plan 3) guard 3 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames3 entry3 (pool.extend plan 3) guard 3 ok3

def frames2 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 4, 10], ![[0], [], [0], [0, 1], [1], [0, 1], [1], [0, 2], [2], [0, 2], [2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2]], ⟨![0, 0, 13, 1, 0, 9, 15, 4, 6, 12, 0, 5, 5, 13, 5], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![2, 4, 8], ![[0], [], [0], [0, 1], [1], [0, 1], [1], [0, 2], [2], [0, 2], [2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2]], ⟨![13, 0, 0, 12, 0, 4, 15, 15, 0, 7, 6, 3, 14, 11, 14], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

def entry2 : Sparse.Entry 4 := ⟨scheme2, [0], addr2⟩

theorem ok2 :
    LocalDoubleCut.Contraction.test grid4.rotate 4313 frames2 entry2
      (pool.extend plan 2) guard 2 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved2 : Star.Resolved 4 4313 (pool.extend plan 2) guard 2 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames2 entry2 (pool.extend plan 2) guard 2 ok2

def frames1 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![1, 4, 10], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [0, 2], [0, 2], [2], [2], [0, 1, 2], [0, 1, 2], [1, 2], [1, 2]], ⟨![0, 0, 13, 1, 0, 9, 15, 4, 6, 12, 0, 5, 5, 13, 5], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![2, 3, 8], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], ⟨![0, 13, 0, 0, 1, 5, 3, 2, 0, 7, 11, 2, 2, 7, 15], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

def entry1 : Sparse.Entry 4 := ⟨scheme1, [0], addr1⟩

theorem ok1 :
    LocalDoubleCut.Contraction.test grid4.rotate 4313 frames1 entry1
      (pool.extend plan 1) guard 1 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved1 : Star.Resolved 4 4313 (pool.extend plan 1) guard 1 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames1 entry1 (pool.extend plan 1) guard 1 ok1

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [0], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [0], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [2], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [2], addr5⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [4], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [4], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [0], addr9⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [1], addr10⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [0], addr11⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [1], addr12⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [5], addr13⟩⟩
  | 14 => ⟨4, some ⟨scheme14, [5], addr14⟩⟩
  | 15 => ⟨4, some ⟨scheme15, [], addr15⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [0], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [0], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0, 1], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [0], addr20⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [0], addr21⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [0], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [0], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [0], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [0], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [0, 2], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [0, 3], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [3], addr28⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [0], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [0], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [0], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [0], addr32⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [3, 1], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [0], addr34⟩⟩
  | 35 => ⟨8, some ⟨scheme35, [0], addr35⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [3, 2], addr36⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [0], addr37⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [0], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [0, 3], addr39⟩⟩
  | 40 => ⟨8, some ⟨scheme40, [0], addr40⟩⟩
  | 41 => ⟨8, some ⟨scheme41, [2, 1], addr41⟩⟩
  | 42 => ⟨8, some ⟨scheme42, [0], addr42⟩⟩
  | 43 => ⟨8, some ⟨scheme43, [3, 2], addr43⟩⟩
  | 44 => ⟨8, some ⟨scheme44, [0], addr44⟩⟩
  | 45 => ⟨8, some ⟨scheme45, [0], addr45⟩⟩
  | 46 => ⟨8, some ⟨scheme46, [0], addr46⟩⟩
  | 47 => ⟨8, some ⟨scheme47, [3], addr47⟩⟩
  | 48 => ⟨8, some ⟨scheme48, [0], addr48⟩⟩
  | 49 => ⟨8, some ⟨scheme49, [0], addr49⟩⟩
  | 50 => ⟨8, some ⟨scheme50, [0], addr50⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x6]

theorem paidImage0 : Star.test grid4.rotate plan pool guard hints bank ⟨0, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage51 : Star.test grid4.rotate plan pool guard hints bank ⟨51, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage52 : Star.test grid4.rotate plan pool guard hints bank ⟨52, by decide⟩ = true :=
  by kernel_check_true


end Levine.ChartWalshPrice.SignedPivot4_4313
