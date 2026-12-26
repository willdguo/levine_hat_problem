import Levine.ChartWalshData.SignedPivot4_1246Batched.Batch009

namespace Levine.ChartWalshPrice.SignedPivot4_1246

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 1246) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_1246

namespace Levine.ChartWalshPrice.SignedPivot4_1246

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_1246

namespace Levine.ChartWalshPrice.SignedPivot4_1246

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 1246 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_1246

namespace Levine.ChartWalshPrice.SignedPivot4_1246

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def scheme1 : Scheme 4 := ⟨[1], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr1 : ℕ → ℕ := fun j => readGuide #[0x390000a014000000000000000000000038000080240000c004] (j % 8)

def scheme2 : Scheme 4 := ⟨[2], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr2 : ℕ → ℕ := fun j => match j with
      | 1 => 32788
      | 9 => 41012
      | 12 => 32772
      | 14 => 64
      | _ => 0

def scheme3 : Scheme 4 := ⟨[3], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr3 : ℕ → ℕ := fun j => match j with
      | 2 => 72
      | 6 => 73
      | 12 => 32780
      | _ => 0

def scheme4 : Scheme 4 := ⟨[4], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr4 : ℕ → ℕ := fun j => match j with
      | 2 => 80
      | 3 => 41028
      | 8 => 88
      | 14 => 40996
      | _ => 0

def scheme5 : Scheme 4 := ⟨[5], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr5 : ℕ → ℕ := fun j => readGuide #[0x7000000000000000000000006800000000000000000000000000000000000000000000a04c000000600000a00400000078] (j % 14)

def scheme8 : Scheme 4 := ⟨[8], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr8 : ℕ → ℕ := fun j => readGuide #[0xa00c00000090000000000000000000000000000000880000a03c000000800000a00d000000910000000000000000] (j % 12)

def scheme9 : Scheme 4 := ⟨[9], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr9 : ℕ → ℕ := fun j => match j with
      | 4 => 152
      | 12 => 160
      | 13 => 57356
      | _ => 0

def scheme10 : Scheme 4 := ⟨[10], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr10 : ℕ → ℕ := fun j => readGuide #[0xa02c0000000000000000000000000000a0650000000000000000000000a80000a064000000b0] (j % 10)

def scheme11 : Scheme 4 := ⟨[11], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr11 : ℕ → ℕ := fun j => match j with
      | 12 => 124
      | _ => 0

def scheme12 : Scheme 4 := ⟨[12], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr12 : ℕ → ℕ := fun j => readGuide #[0x802c00000000000000000000a05c00000000000000c000000000000000000000e004000000b8] (j % 10)

def scheme13 : Scheme 4 := ⟨[13], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr13 : ℕ → ℕ := fun j => readGuide #[0xd80000801c0000000000000000000000d000000000000000000000a01c000080340000a054000000c8] (j % 12)

def scheme16 : Scheme 8 := ⟨[1, 2], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr16 : ℕ → ℕ := fun j => match j with
      | 63 => 12
      | 193 => 8252
      | _ => 0

def scheme17 : Scheme 8 := ⟨[1, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr17 : ℕ → ℕ := fun j => match j with
      | 225 => 116
      | 237 => 20
      | _ => 0

def scheme18 : Scheme 8 := ⟨[2, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr18 : ℕ → ℕ := fun j => match j with
      | 177 => 76
      | 225 => 77
      | _ => 0

def scheme19 : Scheme 8 := ⟨[3, 5], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr19 : ℕ → ℕ := fun _ => 0

def scheme21 : Scheme 8 := ⟨[2, 5], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr21 : ℕ → ℕ := fun j => match j with
      | 92 => 8212
      | _ => 0

def scheme23 : Scheme 8 := ⟨[1, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr23 : ℕ → ℕ := fun _ => 0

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
def addr25 : ℕ → ℕ := fun _ => 0

def scheme26 : Scheme 8 := ⟨[3, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr26 : ℕ → ℕ := fun _ => 0

def scheme27 : Scheme 8 := ⟨[2, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr27 : ℕ → ℕ := fun j => match j with
      | 183 => 8196
      | _ => 0

def scheme28 : Scheme 8 := ⟨[1, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr28 : ℕ → ℕ := fun j => match j with
      | 209 => 8204
      | _ => 0

def scheme29 : Scheme 8 := ⟨[4, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr29 : ℕ → ℕ := fun j => match j with
      | 94 => 84
      | 126 => 92
      | 190 => 100
      | _ => 0

def scheme30 : Scheme 8 := ⟨[5, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr30 : ℕ → ℕ := fun j => match j with
      | 219 => 16396
      | _ => 0

def scheme31 : Scheme 8 := ⟨[6, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr31 : ℕ → ℕ := fun j => match j with
      | 58 => 28
      | 79 => 36
      | 159 => 16404
      | 250 => 4
      | _ => 0

def scheme32 : Scheme 8 := ⟨[7, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr32 : ℕ → ℕ := fun _ => 0

def scheme33 : Scheme 8 := ⟨[5, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr33 : ℕ → ℕ := fun _ => 0

def scheme34 : Scheme 8 := ⟨[4, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr34 : ℕ → ℕ := fun j => match j with
      | 126 => 44
      | 222 => 132
      | _ => 0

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
def addr36 : ℕ → ℕ := fun j => match j with
      | 58 => 52
      | 207 => 8220
      | _ => 0

def scheme37 : Scheme 8 := ⟨[1, 12], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr37 : ℕ → ℕ := fun j => readGuide #[0x20240000600c0000401c00000008000000000000000000006004] (j % 7)

def scheme42 : Scheme 8 := ⟨[2, 12], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr42 : ℕ → ℕ := fun j => readGuide #[0x3d00000000000000000000001000000011000040040000000000000018000000000000000000000019000040240000003c0000400500000000] (j % 17)

def scheme43 : Scheme 8 := ⟨[3, 13], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr43 : ℕ → ℕ := fun j => match j with
      | 60 => 68
      | 231 => 8236
      | 235 => 108
      | _ => 0

def scheme49 : Scheme 8 := ⟨[2, 13], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr49 : ℕ → ℕ := fun j => readGuide #[0x203500000000000000000000000000000028000000000000203400000020000000000000003000000000] (j % 13)

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [20, 1, 21, 22, 23, 24], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [20, 9, 23, 25, 26, 27, 28], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [0, 20, 21, 26, 28, 29, 30], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [0, 20, 31, 1, 26], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [0, 20, 32, 23], addr5⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [0, 21, 20, 26, 23], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [1, 20, 31, 26, 30, 33], addr9⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [18, 20, 3, 23], addr10⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [13, 20, 21, 0, 30], addr11⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [0, 20, 14, 25, 31], addr12⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [20, 0, 1, 21, 23], addr13⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 20, 21, 22, 1, 2, 23, 3, 24, 25, 4, 5, 6, 7, 26], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [0, 20, 3, 21, 22, 1, 27, 8, 9, 10, 28, 29], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [0, 21, 20, 6, 22, 30, 31, 8, 28, 11], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0, 20, 22, 6, 21, 30, 32, 1, 25, 12], addr19⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [0, 30, 20, 6, 22, 33, 34, 26], addr21⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [0, 34, 30, 33, 9, 2, 23, 29, 5, 4, 3, 27], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [0, 20, 21, 6, 33, 35, 36, 22, 9, 30], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [0, 20, 21, 28, 6, 22, 36, 35, 37], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [0, 20, 21, 22, 13, 32, 38, 36], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [0, 21, 20, 22, 38, 13, 33, 1], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [0, 20, 21, 27, 7, 13, 33, 39, 1, 35, 40, 41], addr28⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [0, 21, 4, 22, 30, 6, 20, 23, 9, 38, 29, 42, 1, 14, 43], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [0, 30, 14, 38, 11, 22, 20, 15, 6, 44, 26, 32, 45], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [0, 30, 6, 22, 15, 20, 35, 14, 43, 46], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [0, 30, 6, 34, 14, 38, 43, 13, 46, 15, 33, 23, 16, 47], addr32⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [0, 20, 8, 22, 32, 48, 17, 14, 3, 43, 29], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [0, 34, 8, 35, 48, 20, 43, 49, 9, 21, 38], addr34⟩⟩
  | 35 => ⟨8, some ⟨scheme35, [0, 20, 8, 22, 48, 36, 6, 18, 50, 49, 23], addr35⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [0, 20, 6, 22, 43, 38, 9, 19, 13, 5, 34, 21], addr36⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [0, 15, 14, 5, 21, 9, 22, 27, 48, 23, 51], addr37⟩⟩
  | 42 => ⟨8, some ⟨scheme42, [0, 4, 38, 14, 33, 15, 21, 52, 9, 26, 44], addr42⟩⟩
  | 43 => ⟨8, some ⟨scheme43, [0, 35, 4, 20, 9, 48, 36, 2, 38, 25, 19, 49, 50, 22], addr43⟩⟩
  | 49 => ⟨8, some ⟨scheme49, [0, 9, 20, 53, 48, 27, 14, 32, 15, 25], addr49⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x100050000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 1, 3, 1, 0], [(6, 5), (1, 2)]⟩

end Levine.ChartWalshPrice.SignedPivot4_1246

namespace Levine.ChartWalshPrice.SignedPivot4_1246

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 1246 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_1246
