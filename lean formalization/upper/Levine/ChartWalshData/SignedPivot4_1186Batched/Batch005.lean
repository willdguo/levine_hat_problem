import Levine.ChartWalshData.SignedPivot4_1186Batched.Batch004

namespace Levine.ChartWalshPrice.SignedPivot4_1186

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem guard_ok : Pivot.Spaces.Safe 4 1186 guard :=
  Pivot.Spaces.Safe.alternate route_ok (Pivot.paidMask_safe patterns4 tickets)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1186

namespace Levine.ChartWalshPrice.SignedPivot4_1186

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 4) := [
  ⟨[], []⟩,
  ⟨[0, 1, 3, 1, 0], [(7, 5), (7, 2), (1, 2)]⟩]

end Levine.ChartWalshPrice.SignedPivot4_1186

namespace Levine.ChartWalshPrice.SignedPivot4_1186

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 1186) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_1186

namespace Levine.ChartWalshPrice.SignedPivot4_1186

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_1186

namespace Levine.ChartWalshPrice.SignedPivot4_1186

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 1186 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_1186

namespace Levine.ChartWalshPrice.SignedPivot4_1186

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def scheme1 : Scheme 4 := ⟨[1], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr1 : ℕ → ℕ := fun j => readGuide #[0x218000000000000000000000000000000000000021000000000000002080000020000000209] (j % 10)

def scheme2 : Scheme 4 := ⟨[2], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr2 : ℕ → ℕ := fun j => readGuide #[0x240000002380000023000000229000002280000022000000000] (j % 7)

def scheme3 : Scheme 4 := ⟨[3], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr3 : ℕ → ℕ := fun j => readGuide #[0x260000002580000025000000249000002480000000000000000] (j % 7)

def scheme4 : Scheme 4 := ⟨[4], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr4 : ℕ → ℕ := fun j => readGuide #[0x28800000280000000000000000000000000000000000000027800000270000002680000029800000290] (j % 12)

def scheme5 : Scheme 4 := ⟨[5], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr5 : ℕ → ℕ := fun j => readGuide #[0x2a8000002c0000002b8000002a0000002b0] (j % 5)

def scheme8 : Scheme 4 := ⟨[8], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr8 : ℕ → ℕ := fun j => readGuide #[0x2e80000000000000000000002e000000000000002d800000000000002d0000002c8000002d1] (j % 10)

def scheme9 : Scheme 4 := ⟨[9], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr9 : ℕ → ℕ := fun j => readGuide #[0x30800000300000002f9000002f8000002f000000000] (j % 7)

def scheme10 : Scheme 4 := ⟨[10], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr10 : ℕ → ℕ := fun j => match j with
      | 2 => 784
      | 9 => 792
      | 10 => 785
      | 11 => 800
      | _ => 0

def scheme11 : Scheme 4 := ⟨[11], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr11 : ℕ → ℕ := fun j => match j with
      | 1 => 808
      | 2 => 816
      | 10 => 817
      | _ => 0

def scheme12 : Scheme 4 := ⟨[12], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr12 : ℕ → ℕ := fun j => readGuide #[0x37000000368000000000000000000000360000003580000035000000348000003400000033800000378] (j % 12)

def scheme13 : Scheme 4 := ⟨[13], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr13 : ℕ → ℕ := fun j => readGuide #[0x3b0000003a80000000000000000000003a00000039800000390000000000000038800000380000003b8] (j % 12)

def scheme16 : Scheme 8 := ⟨[1, 2], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr16 : ℕ → ℕ := fun _ => 0

def scheme17 : Scheme 8 := ⟨[1, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr17 : ℕ → ℕ := fun j => readGuide #[0x280000000000000000000000000000000000000000000000000000000800000000000000180000000000000010000000200000000000000004] (j % 15)

def scheme18 : Scheme 8 := ⟨[2, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr18 : ℕ → ℕ := fun j => match j with
      | 120 => 8196
      | 161 => 48
      | 177 => 49
      | 248 => 8197
      | _ => 0

def scheme19 : Scheme 8 := ⟨[3, 5], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr19 : ℕ → ℕ := fun j => match j with
      | 148 => 56
      | 255 => 12
      | _ => 0

def scheme21 : Scheme 8 := ⟨[2, 5], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr21 : ℕ → ℕ := fun j => match j with
      | 120 => 20
      | 212 => 64
      | 248 => 21
      | _ => 0

def scheme23 : Scheme 8 := ⟨[1, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr23 : ℕ → ℕ := fun j => match j with
      | 49 => 72
      | 114 => 80
      | 186 => 88
      | _ => 0

def scheme24 : Scheme 8 := ⟨[2, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr24 : ℕ → ℕ := fun _ => 0

def scheme25 : Scheme 8 := ⟨[3, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr25 : ℕ → ℕ := fun j => match j with
      | 82 => 96
      | 87 => 104
      | _ => 0

def scheme26 : Scheme 8 := ⟨[3, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr26 : ℕ → ℕ := fun j => match j with
      | 69 => 112
      | 119 => 120
      | _ => 0

def scheme27 : Scheme 8 := ⟨[2, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr27 : ℕ → ℕ := fun j => match j with
      | 20 => 128
      | 84 => 136
      | _ => 0

def scheme28 : Scheme 8 := ⟨[1, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr28 : ℕ → ℕ := fun j => readGuide #[0xa0000000900000000000000000000000b0000000a800000098000000000000000000000000] (j % 10)

def scheme29 : Scheme 8 := ⟨[4, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr29 : ℕ → ℕ := fun j => readGuide #[0x200c00000000000000c8000000c0000000b8000000d0] (j % 6)

def scheme30 : Scheme 8 := ⟨[5, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr30 : ℕ → ℕ := fun j => match j with
      | 19 => 216
      | 248 => 224
      | _ => 0

def scheme31 : Scheme 8 := ⟨[6, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr31 : ℕ → ℕ := fun j => match j with
      | 155 => 232
      | 171 => 240
      | 252 => 248
      | _ => 0

def scheme32 : Scheme 8 := ⟨[7, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr32 : ℕ → ℕ := fun j => readGuide #[0x1000000201400000000000001080000011800000000000000000000011000000000] (j % 12)

def scheme33 : Scheme 8 := ⟨[5, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr33 : ℕ → ℕ := fun j => match j with
      | 253 => 288
      | _ => 0

def scheme34 : Scheme 8 := ⟨[4, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr34 : ℕ → ℕ := fun j => readGuide #[0x140000000000000000000000000000001380000000000000150000000000000000000000000000001300000012800000000000000000000015800000148] (j % 18)

def scheme35 : Scheme 8 := ⟨[7, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr35 : ℕ → ℕ := fun _ => 0

def scheme36 : Scheme 8 := ⟨[6, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr36 : ℕ → ℕ := fun j => readGuide #[0x178000000000000000000000160000000000000000000000000000000000000201c00000000000000000000000000000000000001680000017000000000] (j % 17)

def scheme37 : Scheme 8 := ⟨[1, 12], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr37 : ℕ → ℕ := fun j => readGuide #[0x1b800000180000001b00000000000000000000000000000000000000198000000000000019000000188000000000000001c000000000000000000000000000001a000000000000001a800000000] (j % 20)

def scheme42 : Scheme 8 := ⟨[2, 12], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr42 : ℕ → ℕ := fun j => readGuide #[0x1c8000001c90000000000000000000001d8000000000000002d000001c100000025000000240000000000000000000001d0000001d1000001c00000002c00000000] (j % 17)

def scheme43 : Scheme 8 := ⟨[3, 13], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr43 : ℕ → ℕ := fun j => match j with
      | 19 => 480
      | 207 => 488
      | _ => 0

def scheme49 : Scheme 8 := ⟨[2, 13], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr49 : ℕ → ℕ := fun j => match j with
      | 33 => 496
      | 97 => 504
      | 120 => 52
      | 248 => 53
      | _ => 0

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [16, 1, 17, 0, 18, 19, 20], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [16, 6, 17, 0, 21, 22], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [17, 2, 16, 23, 24], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [17, 1, 16, 18, 25], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [4, 16, 1, 17, 22, 26, 27], addr5⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [17, 1, 16, 24, 20], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [17, 1, 16, 18, 24, 28, 29], addr9⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [1, 16, 30, 24, 31, 32, 33], addr10⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [1, 16, 17, 18, 28, 24, 32, 34], addr11⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [16, 1, 17], addr12⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [16, 1, 17, 26], addr13⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 16, 1, 17, 18, 2, 3, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [0, 16, 1, 17, 4, 22, 25, 3, 19, 29, 30, 31, 32, 33, 34, 35, 36], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [0, 16, 17, 37, 1, 38, 32, 19, 20, 39, 40, 35, 41, 21, 42, 43, 44, 45, 46, 47, 48], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0, 17, 16, 43, 2, 18, 1, 49, 23, 50, 4, 42, 19, 51, 52, 53], addr19⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [0, 16, 17, 4, 22, 5, 54, 24, 52, 40, 6, 42, 43, 30, 55], addr21⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [0, 1, 16, 17, 37, 19, 22, 3, 40, 43, 34, 56, 31, 26, 20, 57, 58, 59, 60, 61], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [0, 16, 38, 17, 24, 1, 19, 23, 62, 6, 63, 37, 40, 7, 64], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [0, 17, 16, 64, 65, 56, 1, 22, 40, 43, 49, 57, 38, 20, 66, 67], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [0, 16, 38, 56, 64, 58, 1, 51, 68, 2, 43, 19, 40, 69, 70], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [0, 16, 1, 17, 58, 55, 45, 37, 62, 71, 56, 40, 21, 43, 25, 66, 46, 18, 72], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [0, 16, 1, 17, 65, 3, 73, 56, 7, 57, 58, 68, 20, 74, 43, 25, 26, 71, 54], addr28⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [0, 16, 38, 24, 17, 1, 19, 66, 55, 75, 76, 77, 43, 37, 62, 78], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [0, 17, 40, 1, 73, 4, 19, 79, 65, 52, 80, 24, 81, 64, 75, 57, 58, 56, 8, 82], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [0, 16, 43, 17, 1, 37, 55, 39, 38, 83, 84, 7, 49, 9, 10, 85], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [0, 16, 17, 1, 37, 5, 55, 73, 58, 38, 54, 80, 75, 57, 48, 86, 87], addr32⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [0, 16, 17, 19, 4, 1, 24, 73, 43, 83, 81, 37, 45, 78, 84, 88, 89, 90], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [0, 16, 17, 1, 19, 65, 35, 90, 60, 91, 83, 92, 8, 64, 66, 46, 38, 11, 93, 94], addr34⟩⟩
  | 35 => ⟨8, some ⟨scheme35, [0, 16, 91, 43, 73, 1, 5, 57, 55, 19, 87, 54, 58, 38], addr35⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [0, 16, 17, 37, 1, 58, 8, 73, 38, 95, 55, 96, 97, 98, 42, 92, 88, 12, 99], addr36⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [0, 1, 16, 17, 37, 3, 26, 19, 12, 64, 49, 83, 100, 75, 44, 25, 22, 30, 20, 13, 101], addr37⟩⟩
  | 42 => ⟨8, some ⟨scheme42, [0, 16, 38, 37, 1, 43, 75, 24, 40, 19, 13, 73, 74, 102, 28], addr42⟩⟩
  | 43 => ⟨8, some ⟨scheme43, [0, 16, 38, 64, 14, 57, 92, 8, 75, 80, 31, 40, 17, 1, 12, 43, 19, 87], addr43⟩⟩
  | 49 => ⟨8, some ⟨scheme49, [0, 16, 17, 73, 1, 37, 19, 58, 20, 98, 103, 6, 43, 26, 47, 15, 104, 105], addr49⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x3c10000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 1, 3, 1, 0], [(7, 5), (7, 2), (1, 2)]⟩

end Levine.ChartWalshPrice.SignedPivot4_1186
