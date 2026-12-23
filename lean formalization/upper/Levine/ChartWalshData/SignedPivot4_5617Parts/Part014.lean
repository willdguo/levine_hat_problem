import Levine.ChartWalshData.SignedPivot4_5617Parts.Part013

namespace Levine.ChartWalshPrice.SignedPivot4_5617

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 5617) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_5617


namespace Levine.ChartWalshPrice.SignedPivot4_5617

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_5617


namespace Levine.ChartWalshPrice.SignedPivot4_5617

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 5617 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_5617


namespace Levine.ChartWalshPrice.SignedPivot4_5617

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def scheme1 : Scheme 4 := ⟨[1], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr1 : ℕ → ℕ := fun j => readGuide #[0x4000000000000000380000000000000000000000000000003000000000000060040000002800000029] (j % 11)

def scheme2 : Scheme 4 := ⟨[2], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr2 : ℕ → ℕ := fun j => readGuide #[0x80040000000000000058000080140000005000000000000000480000801c0000601c] (j % 11)

def scheme3 : Scheme 4 := ⟨[3], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr3 : ℕ → ℕ := fun j => match j with
      | 1 => 96
      | 2 => 104
      | 5 => 112
      | 8 => 120
      | _ => 0

def scheme6 : Scheme 4 := ⟨[6], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr6 : ℕ → ℕ := fun j => match j with
      | 5 => 128
      | 12 => 136
      | _ => 0

def scheme7 : Scheme 4 := ⟨[7], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr7 : ℕ → ℕ := fun j => readGuide #[0x600c0000000000000000000000a00000000000000000000000990000009800000090] (j % 9)

def scheme8 : Scheme 4 := ⟨[8], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr8 : ℕ → ℕ := fun j => match j with
      | 4 => 32780
      | 6 => 168
      | 8 => 176
      | _ => 0

def scheme9 : Scheme 4 := ⟨[9], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr9 : ℕ → ℕ := fun j => match j with
      | 3 => 184
      | 4 => 192
      | 13 => 200
      | _ => 0

def scheme10 : Scheme 4 := ⟨[10], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr10 : ℕ → ℕ := fun j => match j with
      | 0 => 208
      | 5 => 40972
      | _ => 0

def scheme11 : Scheme 4 := ⟨[11], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr11 : ℕ → ℕ := fun j => readGuide #[0xf800000000000000f0000000e800000000000000e0000000000000010000000000000000d8] (j % 10)

def scheme14 : Scheme 4 := ⟨[14], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr14 : ℕ → ℕ := fun j => match j with
      | 0 => 40964
      | 2 => 264
      | 6 => 24596
      | _ => 0

def scheme15 : Scheme 4 := ⟨[15], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr15 : ℕ → ℕ := fun j => match j with
      | 0 => 272
      | 9 => 280
      | 12 => 288
      | 13 => 296
      | _ => 0

def scheme16 : Scheme 8 := ⟨[1, 2], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr16 : ℕ → ℕ := fun _ => 0

def scheme18 : Scheme 8 := ⟨[2, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr18 : ℕ → ℕ := fun j => match j with
      | 92 => 12
      | 207 => 13
      | _ => 0

def scheme19 : Scheme 8 := ⟨[3, 5], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr19 : ℕ → ℕ := fun j => match j with
      | 129 => 8
      | 184 => 9
      | _ => 0

def scheme20 : Scheme 8 := ⟨[3, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr20 : ℕ → ℕ := fun j => match j with
      | 152 => 16
      | _ => 0

def scheme22 : Scheme 8 := ⟨[1, 6], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr22 : ℕ → ℕ := fun _ => 0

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
def addr27 : ℕ → ℕ := fun _ => 0

def scheme28 : Scheme 8 := ⟨[1, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr28 : ℕ → ℕ := fun _ => 0

def scheme31 : Scheme 8 := ⟨[6, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr31 : ℕ → ℕ := fun _ => 0

def scheme32 : Scheme 8 := ⟨[7, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr32 : ℕ → ℕ := fun _ => 0

def scheme36 : Scheme 8 := ⟨[6, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr36 : ℕ → ℕ := fun _ => 0

def scheme38 : Scheme 8 := ⟨[6, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr38 : ℕ → ℕ := fun j => match j with
      | 68 => 8196
      | 112 => 8212
      | 208 => 8213
      | 238 => 8204
      | _ => 0

def scheme39 : Scheme 8 := ⟨[7, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr39 : ℕ → ℕ := fun j => match j with
      | 102 => 36
      | _ => 0

def scheme40 : Scheme 8 := ⟨[4, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr40 : ℕ → ℕ := fun j => match j with
      | 83 => 20
      | 85 => 16388
      | _ => 0

def scheme41 : Scheme 8 := ⟨[5, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr41 : ℕ → ℕ := fun j => match j with
      | 107 => 24
      | 204 => 32
      | _ => 0

def scheme44 : Scheme 8 := ⟨[7, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr44 : ℕ → ℕ := fun _ => 0

def scheme45 : Scheme 8 := ⟨[6, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr45 : ℕ → ℕ := fun _ => 0

def scheme46 : Scheme 8 := ⟨[5, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr46 : ℕ → ℕ := fun _ => 0

def scheme47 : Scheme 8 := ⟨[4, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr47 : ℕ → ℕ := fun _ => 0

def scheme50 : Scheme 8 := ⟨[1, 14], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr50 : ℕ → ℕ := fun j => match j with
      | 12 => 28
      | 81 => 4
      | 251 => 5
      | _ => 0

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [10, 0], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [10, 0, 11, 12], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [0, 10], addr3⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [10, 0, 11, 12], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [10, 0, 13], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [10, 0, 1], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [10, 0, 14, 15], addr9⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [0, 10, 2, 16], addr10⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [10, 0, 17, 18], addr11⟩⟩
  | 14 => ⟨4, some ⟨scheme14, [10, 0], addr14⟩⟩
  | 15 => ⟨4, some ⟨scheme15, [0, 10, 14, 15], addr15⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 10, 11, 12, 13, 14, 15], addr16⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [0, 10, 11, 16, 15, 17, 14, 18], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0, 10, 12, 19, 11, 20, 21, 22], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [0, 10, 12, 23, 24, 16], addr20⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [0, 10, 12, 25, 15, 26, 27, 28], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [0, 11, 29, 30, 15], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [0, 10, 11, 31, 19, 15, 16], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [0, 10, 12, 13, 14, 19, 24, 32], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [0, 10, 23, 12, 33, 1], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [0, 10, 11, 23, 16, 33, 34, 13], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [0, 10, 23, 12, 13, 33, 26, 15, 2], addr28⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [0, 10, 12, 29, 24, 3, 2, 35, 36], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [0, 10, 12, 23, 37, 4, 3], addr32⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [0, 10, 11, 33, 19, 24, 12, 36, 5, 38], addr36⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [0, 11, 1, 24, 19, 16, 30, 18, 36, 39, 40], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [0, 11, 4, 30, 41, 34, 42, 6, 43, 16, 29, 12, 15, 13, 37, 44, 45, 46], addr39⟩⟩
  | 40 => ⟨8, some ⟨scheme40, [6, 11, 2, 0, 24, 18, 16, 36, 19, 7], addr40⟩⟩
  | 41 => ⟨8, some ⟨scheme41, [6, 11, 0, 30, 34, 47, 37, 19, 48, 46, 2, 14, 24, 8, 49, 50], addr41⟩⟩
  | 44 => ⟨8, some ⟨scheme44, [0, 27, 6, 48], addr44⟩⟩
  | 45 => ⟨8, some ⟨scheme45, [0, 6, 10, 31, 11, 51], addr45⟩⟩
  | 46 => ⟨8, some ⟨scheme46, [0, 10, 6, 12, 52, 21, 53], addr46⟩⟩
  | 47 => ⟨8, some ⟨scheme47, [0, 23, 6, 13, 33], addr47⟩⟩
  | 50 => ⟨8, some ⟨scheme50, [0, 11, 6, 30, 14, 2, 19, 53, 54, 9, 46, 55, 48], addr50⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0xc0050000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[1], [(7, 4), (5, 4), (2, 1), (1, 2), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot4_5617
