import Levine.ChartWalshData.SignedPivot4_4807Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot4_4807

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 4807 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_4807


namespace Levine.ChartWalshPrice.SignedPivot4_4807

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def scheme1 : Scheme 4 := ⟨[1], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr1 : ℕ → ℕ := fun _ => 0

def scheme2 : Scheme 4 := ⟨[2], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr2 : ℕ → ℕ := fun j => match j with
      | 6 => 48
      | 14 => 32776
      | _ => 0

def scheme3 : Scheme 4 := ⟨[3], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr3 : ℕ → ℕ := fun j => match j with
      | 10 => 32792
      | _ => 0

def scheme6 : Scheme 4 := ⟨[6], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr6 : ℕ → ℕ := fun j => match j with
      | 12 => 64
      | _ => 0

def scheme7 : Scheme 4 := ⟨[7], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr7 : ℕ → ℕ := fun _ => 0

def scheme10 : Scheme 4 := ⟨[10], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr10 : ℕ → ℕ := fun _ => 0

def scheme11 : Scheme 4 := ⟨[11], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr11 : ℕ → ℕ := fun j => match j with
      | 8 => 80
      | 10 => 96
      | _ => 0

def scheme12 : Scheme 4 := ⟨[12], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr12 : ℕ → ℕ := fun j => match j with
      | 4 => 112
      | 6 => 128
      | _ => 0

def scheme13 : Scheme 4 := ⟨[13], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr13 : ℕ → ℕ := fun _ => 0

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
def addr18 : ℕ → ℕ := fun _ => 0

def scheme19 : Scheme 8 := ⟨[3, 5], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr19 : ℕ → ℕ := fun _ => 0

def scheme20 : Scheme 8 := ⟨[3, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr20 : ℕ → ℕ := fun _ => 0

def scheme22 : Scheme 8 := ⟨[1, 6], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr22 : ℕ → ℕ := fun _ => 0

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

def scheme28 : Scheme 8 := ⟨[1, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr28 : ℕ → ℕ := fun _ => 0

def scheme29 : Scheme 8 := ⟨[4, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr29 : ℕ → ℕ := fun j => match j with
      | 116 => 8
      | 139 => 16
      | 222 => 16408
      | 237 => 16409
      | _ => 0

def scheme30 : Scheme 8 := ⟨[5, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr30 : ℕ → ℕ := fun j => match j with
      | 154 => 16440
      | 169 => 16441
      | _ => 0

def scheme31 : Scheme 8 := ⟨[6, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr31 : ℕ → ℕ := fun j => match j with
      | 18 => 24
      | 33 => 25
      | 139 => 26
      | 184 => 27
      | _ => 0

def scheme32 : Scheme 8 := ⟨[7, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr32 : ℕ → ℕ := fun j => readGuide #[0x4009000000000000400b00000000000000000000002a000000280000000000000000000000000000002900000000000000000000400a000000000000400800000000] (j % 17)

def scheme33 : Scheme 8 := ⟨[5, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr33 : ℕ → ℕ := fun _ => 0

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
def addr36 : ℕ → ℕ := fun _ => 0

def scheme37 : Scheme 8 := ⟨[1, 12], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr37 : ℕ → ℕ := fun j => readGuide #[0x402b00004029000040280000402a00000020000000000000000000000000] (j % 8)

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [11, 4, 12, 13, 14], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [11, 4, 15, 0, 16], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [11, 0, 17, 4, 18], addr3⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [11, 4, 12, 19], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [11, 4, 17, 19], addr7⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [11, 17, 4, 0, 20, 21], addr10⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [11, 17, 4, 0], addr11⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [11, 17, 4, 0], addr12⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [11, 4, 17, 10, 22], addr13⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 11, 12, 13, 14, 1], addr16⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [0, 11, 14, 15, 2, 13], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0, 11, 13, 16, 17], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [0, 11, 12, 13, 15], addr20⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [0, 11, 12, 13, 18, 3], addr22⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [0, 11, 3, 15, 14, 13], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [0, 11, 16, 19, 20], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [0, 11, 12, 13, 21, 15], addr26⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [0, 11, 12, 3, 21], addr28⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [0, 21, 4, 22, 23, 24, 25, 16, 5], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [0, 4, 22, 16, 14, 2, 13, 17, 6, 26], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [0, 4, 12, 24, 25, 16, 27, 26, 7, 8, 28], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [0, 4, 12, 9, 24, 16, 25, 18, 2, 7, 27, 29], addr32⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [0, 21, 13, 30, 14, 4], addr33⟩⟩
  | 35 => ⟨8, some ⟨scheme35, [0, 12, 13, 14], addr35⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [0, 21, 12, 30, 4, 31], addr36⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [11, 0, 4, 24, 1, 12, 20, 32, 21, 10, 33], addr37⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0xb]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 1, 2, 3, 0, 1, 0, 2, 3, 1, 0], [(7, 5), (7, 4), (5, 7), (5, 4), (7, 5), (4, 7), (4, 5), (5, 4), (3, 2), (3, 1), (2, 3), (2, 1), (3, 2), (1, 3), (1, 2), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot4_4807


namespace Levine.ChartWalshPrice.SignedPivot4_4807

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 4807 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_4807


namespace Levine.ChartWalshPrice.SignedPivot4_4807

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 1, 0, 2, 3, 0, 1, 0, 2, 3, 0, 1, 0], [(5, 4), (4, 7), (4, 5), (5, 4), (3, 2), (2, 3), (2, 1), (3, 2)]⟩

end Levine.ChartWalshPrice.SignedPivot4_4807
