import Levine.ChartWalshData.SignedPivot4_1Parts.Part068

namespace Levine.ChartWalshPrice.SignedPivot4_1

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open LocalDoubleCut.Polar.Batch

theorem ok5 :
    LocalDoubleCut.Contraction.test grid4.rotate 1 frames5 entry5
      (pool.extend plan 5) guard 5 = true := by kernel_check_true

theorem resolved5 : Star.Resolved 4 1 (pool.extend plan 5) guard 5 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames5 entry5 (pool.extend plan 5) guard 5 ok5

def frames4 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 4, 7], ![[1], [0, 1], [0], [], [1], [0, 1], [0], [2], [1, 2], [0, 1, 2], [0, 2], [2], [1, 2], [0, 1, 2], [0, 2]], ⟨![2, 3, 0, 0, 0, 7, 9, 0, 10, 3, 1, 0, 2, 3, 1], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![2, 5, 8], ![[0, 1], [1], [0], [], [0, 1], [1], [0], [0, 1, 2], [2], [0, 2], [1, 2], [0, 1, 2], [2], [0, 2], [1, 2]], ⟨![5, 4, 0, 0, 7, 0, 9, 13, 0, 9, 12, 13, 8, 9, 12], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

def entry4 : Sparse.Entry 4 := ⟨scheme4, [23], addr4⟩

theorem ok4 :
    LocalDoubleCut.Contraction.test grid4.rotate 1 frames4 entry4
      (pool.extend plan 4) guard 4 = true := by kernel_check_true

theorem resolved4 : Star.Resolved 4 1 (pool.extend plan 4) guard 4 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames4 entry4 (pool.extend plan 4) guard 4 ok4

def frames3 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![4, 6, 7], ![[0, 1], [0, 1], [], [1], [0], [0], [1], [2], [0, 1, 2], [0, 1, 2], [2], [1, 2], [0, 2], [0, 2], [1, 2]], ⟨![10, 10, 1, 8, 0, 6, 0, 0, 2, 10, 0, 8, 2, 2, 8], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![5, 6, 7], ![[0, 1], [0, 1], [], [1], [0], [0], [1], [2], [0, 1, 2], [0, 1, 2], [2], [1, 2], [0, 2], [0, 2], [1, 2]], ⟨![12, 12, 1, 8, 6, 0, 0, 0, 4, 12, 0, 8, 4, 4, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩]⟩⟩]

def entry3 : Sparse.Entry 4 := ⟨scheme3, [], addr3⟩

theorem ok3 :
    LocalDoubleCut.Contraction.test grid4.rotate 1 frames3 entry3
      (pool.extend plan 3) guard 3 = true := by kernel_check_true

theorem resolved3 : Star.Resolved 4 1 (pool.extend plan 3) guard 3 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames3 entry3 (pool.extend plan 3) guard 3 ok3

def frames2 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 4, 7], ![[0], [], [0], [0, 1], [1], [0, 1], [1], [2], [0, 2], [2], [0, 2], [0, 1, 2], [1, 2], [0, 1, 2], [1, 2]], ⟨![1, 0, 0, 3, 0, 7, 10, 0, 9, 0, 1, 3, 2, 3, 2], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![4, 5, 8], ![[0, 1], [], [0, 1], [1], [0], [1], [0], [0, 1, 2], [2], [0, 1, 2], [2], [0, 2], [1, 2], [0, 2], [1, 2]], ⟨![6, 0, 7, 4, 0, 0, 10, 14, 0, 14, 8, 10, 12, 10, 12], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

def entry2 : Sparse.Entry 4 := ⟨scheme2, [25], addr2⟩

theorem ok2 :
    LocalDoubleCut.Contraction.test grid4.rotate 1 frames2 entry2
      (pool.extend plan 2) guard 2 = true := by kernel_check_true

theorem resolved2 : Star.Resolved 4 1 (pool.extend plan 2) guard 2 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames2 entry2 (pool.extend plan 2) guard 2 ok2

def frames1 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 4, 7], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], ⟨![0, 1, 0, 2, 0, 7, 11, 0, 8, 1, 1, 2, 2, 3, 3], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![5, 8, 10], ![[], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2], [0], [0], [1], [1], [2], [2], [0, 2], [0, 2], [0, 1], [0, 1]], ⟨![0, 8, 9, 12, 14, 0, 12, 8, 0, 0, 0, 4, 4, 12, 12], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

def entry1 : Sparse.Entry 4 := ⟨scheme1, [10], addr1⟩

theorem ok1 :
    LocalDoubleCut.Contraction.test grid4.rotate 1 frames1 entry1
      (pool.extend plan 1) guard 1 = true := by kernel_check_true

theorem resolved1 : Star.Resolved 4 1 (pool.extend plan 1) guard 1 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames1 entry1 (pool.extend plan 1) guard 1 ok1

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [10], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [25], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [23], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [], addr5⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [], addr9⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [23], addr10⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [], addr11⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [25], addr12⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [], addr13⟩⟩
  | 14 => ⟨4, some ⟨scheme14, [25], addr14⟩⟩
  | 15 => ⟨4, some ⟨scheme15, [23], addr15⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [16], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [5], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [15, 8, 27], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [9, 20], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [23, 24], addr20⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [24], addr21⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [24, 8], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [10], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [4], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [24], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [14], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [7], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [5], addr28⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [15], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [24], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [5, 8, 27], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [16], addr32⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [3], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [23], addr34⟩⟩
  | 35 => ⟨8, some ⟨scheme35, [23], addr35⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [8, 28], addr36⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [16], addr37⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [10, 4, 28, 29], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [10], addr39⟩⟩
  | 40 => ⟨8, some ⟨scheme40, [12], addr40⟩⟩
  | 41 => ⟨8, some ⟨scheme41, [10], addr41⟩⟩
  | 42 => ⟨8, some ⟨scheme42, [25], addr42⟩⟩
  | 43 => ⟨8, some ⟨scheme43, [10, 26], addr43⟩⟩
  | 44 => ⟨8, some ⟨scheme44, [10], addr44⟩⟩
  | 45 => ⟨8, some ⟨scheme45, [24], addr45⟩⟩
  | 46 => ⟨8, some ⟨scheme46, [21], addr46⟩⟩
  | 47 => ⟨8, some ⟨scheme47, [24], addr47⟩⟩
  | 48 => ⟨8, some ⟨scheme48, [24], addr48⟩⟩
  | 49 => ⟨8, some ⟨scheme49, [7], addr49⟩⟩
  | 50 => ⟨8, some ⟨scheme50, [10], addr50⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [20, 8, 2, 3, 4, 9], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [2, 9, 7], addr52⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [0, 3], addr53⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [8, 4], addr54⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [4, 8], addr55⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [0, 3], addr56⟩⟩
  | 57 => ⟨12, some ⟨scheme57, [5], addr57⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [0, 8, 5, 4, 14, 20, 1, 21], addr58⟩⟩
  | 59 => ⟨12, some ⟨scheme59, [14, 4, 3, 21, 2, 8, 9, 23], addr59⟩⟩
  | 60 => ⟨12, some ⟨scheme60, [2, 9], addr60⟩⟩
  | 61 => ⟨12, some ⟨scheme61, [0, 3], addr61⟩⟩
  | 62 => ⟨12, some ⟨scheme62, [4, 8], addr62⟩⟩
  | 63 => ⟨12, some ⟨scheme63, [4, 8, 1], addr63⟩⟩
  | 64 => ⟨12, some ⟨scheme64, [0, 3], addr64⟩⟩
  | 65 => ⟨12, some ⟨scheme65, [2, 5, 7], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x3d90000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

end Levine.ChartWalshPrice.SignedPivot4_1
