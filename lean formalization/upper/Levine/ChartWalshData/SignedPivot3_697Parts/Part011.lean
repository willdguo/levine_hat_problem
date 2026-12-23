import Levine.ChartWalshData.SignedPivot3_697Parts.Part010

namespace Levine.ChartWalshPrice.SignedPivot3_697

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 697) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot3_697


namespace Levine.ChartWalshPrice.SignedPivot3_697

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot3_697


namespace Levine.ChartWalshPrice.SignedPivot3_697

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 3 697 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot3_697


namespace Levine.ChartWalshPrice.SignedPivot3_697

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def scheme1 : Scheme 3 := ⟨[1], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr1 : ℕ → ℕ := fun j => match j with
      | 1 => 24596
      | _ => 0

def scheme2 : Scheme 3 := ⟨[2], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr2 : ℕ → ℕ := fun j => match j with
      | 6 => 200
      | _ => 0

def scheme3 : Scheme 3 := ⟨[3], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr3 : ℕ → ℕ := fun j => match j with
      | 0 => 208
      | 4 => 216
      | _ => 0

def scheme4 : Scheme 3 := ⟨[4], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr4 : ℕ → ℕ := fun _ => 0

def scheme6 : Scheme 3 := ⟨[6], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr6 : ℕ → ℕ := fun j => match j with
      | 0 => 32772
      | _ => 0

def scheme7 : Scheme 3 := ⟨[7], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr7 : ℕ → ℕ := fun j => match j with
      | 1 => 24580
      | _ => 0

def scheme8 : Scheme 3 := ⟨[8], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr8 : ℕ → ℕ := fun _ => 0

def scheme11 : Scheme 3 := ⟨[11], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr11 : ℕ → ℕ := fun j => match j with
      | 1 => 24588
      | 6 => 224
      | _ => 0

def scheme14 : Scheme 3 := ⟨[14], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr14 : ℕ → ℕ := fun _ => 0

def scheme16 : Scheme 6 := ⟨[1, 2], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr16 : ℕ → ℕ := fun j => match j with
      | 33 => 36
      | 49 => 8212
      | 57 => 44
      | _ => 0

def scheme17 : Scheme 6 := ⟨[1, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr17 : ℕ → ℕ := fun j => match j with
      | 17 => 52
      | 20 => 8
      | 45 => 16
      | 49 => 24
      | _ => 0

def scheme18 : Scheme 6 := ⟨[2, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr18 : ℕ → ℕ := fun j => match j with
      | 9 => 8220
      | 14 => 32
      | 18 => 16388
      | 45 => 40
      | _ => 0

def scheme19 : Scheme 6 := ⟨[3, 5], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr19 : ℕ → ℕ := fun j => match j with
      | 5 => 48
      | _ => 0

def scheme20 : Scheme 6 := ⟨[3, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr20 : ℕ → ℕ := fun j => match j with
      | 18 => 56
      | _ => 0

def scheme21 : Scheme 6 := ⟨[2, 5], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr21 : ℕ → ℕ := fun j => match j with
      | 5 => 64
      | _ => 0

def scheme22 : Scheme 6 := ⟨[1, 6], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr22 : ℕ → ℕ := fun j => match j with
      | 18 => 72
      | 33 => 4
      | _ => 0

def scheme23 : Scheme 6 := ⟨[1, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr23 : ℕ → ℕ := fun j => match j with
      | 17 => 84
      | 49 => 8228
      | _ => 0

def scheme24 : Scheme 6 := ⟨[2, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr24 : ℕ → ℕ := fun j => match j with
      | 14 => 80
      | 29 => 88
      | 57 => 96
      | 62 => 89
      | _ => 0

def scheme26 : Scheme 6 := ⟨[3, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr26 : ℕ → ℕ := fun j => match j with
      | 19 => 92
      | _ => 0

def scheme27 : Scheme 6 := ⟨[2, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr27 : ℕ → ℕ := fun j => match j with
      | 44 => 132
      | 62 => 8196
      | _ => 0

def scheme28 : Scheme 6 := ⟨[1, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr28 : ℕ → ℕ := fun j => readGuide #[0x680000000000000070000000000000200c0000000c000000000000003c0000000000000064] (j % 11)

def scheme29 : Scheme 6 := ⟨[4, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr29 : ℕ → ℕ := fun _ => 0

def scheme32 : Scheme 6 := ⟨[7, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr32 : ℕ → ℕ := fun j => match j with
      | 11 => 68
      | 15 => 120
      | 16 => 128
      | _ => 0

def scheme36 : Scheme 6 := ⟨[6, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr36 : ℕ → ℕ := fun j => readGuide #[0x150000000000000088000000000000004c00000014000000000000006c00000000] (j % 9)

def scheme37 : Scheme 6 := ⟨[1, 12], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr37 : ℕ → ℕ := fun j => readGuide #[0x74000000000000008c00000000000000a00000202c00000000000000000000009800000090] (j % 10)

def scheme38 : Scheme 6 := ⟨[6, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr38 : ℕ → ℕ := fun j => match j with
      | 8 => 8244
      | 41 => 168
      | _ => 0

def scheme39 : Scheme 6 := ⟨[7, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr39 : ℕ → ℕ := fun _ => 0

def scheme40 : Scheme 6 := ⟨[4, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr40 : ℕ → ℕ := fun j => match j with
      | 13 => 176
      | 53 => 184
      | _ => 0

def scheme41 : Scheme 6 := ⟨[5, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr41 : ℕ → ℕ := fun j => match j with
      | 13 => 148
      | 40 => 192
      | _ => 0

def scheme50 : Scheme 6 := ⟨[1, 14], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr50 : ℕ → ℕ := fun j => readGuide #[0x203d0000001c000000000000000000002044000000000000203c000000000000007c0000000000000000000020450000001d00000000] (j % 14)

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨3, some ⟨scheme1, [14, 7, 15, 16, 17], addr1⟩⟩
  | 2 => ⟨3, some ⟨scheme2, [14, 7, 17], addr2⟩⟩
  | 3 => ⟨3, some ⟨scheme3, [14, 7, 18, 19], addr3⟩⟩
  | 4 => ⟨3, some ⟨scheme4, [14, 7, 17, 20], addr4⟩⟩
  | 6 => ⟨3, some ⟨scheme6, [14, 7, 17], addr6⟩⟩
  | 7 => ⟨3, some ⟨scheme7, [18, 7, 14, 21, 22], addr7⟩⟩
  | 8 => ⟨3, some ⟨scheme8, [14, 7, 20, 23], addr8⟩⟩
  | 11 => ⟨3, some ⟨scheme11, [18, 7, 14, 24], addr11⟩⟩
  | 14 => ⟨3, some ⟨scheme14, [14, 7, 15, 25], addr14⟩⟩
  | 16 => ⟨6, some ⟨scheme16, [0, 14, 15, 16, 1, 17, 18, 2, 19, 20, 21, 22], addr16⟩⟩
  | 17 => ⟨6, some ⟨scheme17, [0, 14, 3, 23, 4, 24, 5, 25, 26], addr17⟩⟩
  | 18 => ⟨6, some ⟨scheme18, [5, 14, 27, 3, 28, 0, 19, 29, 30], addr18⟩⟩
  | 19 => ⟨6, some ⟨scheme19, [5, 14, 16, 23, 31, 19, 25, 6, 32, 33], addr19⟩⟩
  | 20 => ⟨6, some ⟨scheme20, [2, 30, 7, 15, 14, 3, 16], addr20⟩⟩
  | 21 => ⟨6, some ⟨scheme21, [7, 30, 5, 15, 27, 34, 35, 33], addr21⟩⟩
  | 22 => ⟨6, some ⟨scheme22, [7, 25, 36, 5, 37, 0, 31, 16, 8, 38, 39], addr22⟩⟩
  | 23 => ⟨6, some ⟨scheme23, [5, 23, 38, 40, 9, 29, 26, 21, 10, 41], addr23⟩⟩
  | 24 => ⟨6, some ⟨scheme24, [5, 23, 30, 42, 15, 14, 21, 43, 44, 45], addr24⟩⟩
  | 26 => ⟨6, some ⟨scheme26, [5, 30, 43, 27, 3, 16, 46, 33, 20, 11, 47], addr26⟩⟩
  | 27 => ⟨6, some ⟨scheme27, [5, 27, 23, 30, 28, 48, 49], addr27⟩⟩
  | 28 => ⟨6, some ⟨scheme28, [3, 30, 16, 41, 5, 25, 19, 35, 39, 27, 14, 50], addr28⟩⟩
  | 29 => ⟨6, some ⟨scheme29, [5, 41, 30, 15, 14, 51, 7, 19, 52, 3, 16], addr29⟩⟩
  | 32 => ⟨6, some ⟨scheme32, [7, 34, 15, 0, 53, 5, 45, 54], addr32⟩⟩
  | 36 => ⟨6, some ⟨scheme36, [5, 15, 16, 30, 46, 0, 25, 48, 41, 12, 55], addr36⟩⟩
  | 37 => ⟨6, some ⟨scheme37, [5, 24, 0, 7, 19, 25, 16, 56, 57], addr37⟩⟩
  | 38 => ⟨6, some ⟨scheme38, [5, 14, 41, 30, 29, 48, 13, 25, 58], addr38⟩⟩
  | 39 => ⟨6, some ⟨scheme39, [5, 36, 7, 25, 15, 30], addr39⟩⟩
  | 40 => ⟨6, some ⟨scheme40, [5, 30, 41, 3, 59, 7, 58, 39, 43, 47, 21], addr40⟩⟩
  | 41 => ⟨6, some ⟨scheme41, [5, 30, 43, 41, 4, 35, 27, 34, 37, 60], addr41⟩⟩
  | 50 => ⟨6, some ⟨scheme50, [5, 27, 38, 61, 22, 10, 62, 60], addr50⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0xe]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 3 :=
  ⟨[0, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 0, 1], [(6, 4), (6, 0), (3, 2), (3, 1), (3, 0), (2, 0), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot3_697
