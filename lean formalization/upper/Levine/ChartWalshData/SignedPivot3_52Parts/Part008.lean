import Levine.ChartWalshData.SignedPivot3_52Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot3_52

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
      | 4 => 160
      | 6 => 16408
      | _ => 0

def scheme2 : Scheme 3 := ⟨[2], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr2 : ℕ → ℕ := fun j => match j with
      | 2 => 16424
      | 4 => 176
      | _ => 0

def scheme3 : Scheme 3 := ⟨[3], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr3 : ℕ → ℕ := fun j => match j with
      | 2 => 16440
      | _ => 0

def scheme4 : Scheme 3 := ⟨[4], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr4 : ℕ → ℕ := fun j => match j with
      | 4 => 192
      | 6 => 16392
      | _ => 0

def scheme5 : Scheme 3 := ⟨[5], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr5 : ℕ → ℕ := fun _ => 0

def scheme8 : Scheme 3 := ⟨[8], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr8 : ℕ → ℕ := fun j => match j with
      | 4 => 208
      | _ => 0

def scheme12 : Scheme 3 := ⟨[12], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr12 : ℕ → ℕ := fun j => match j with
      | 4 => 224
      | _ => 0

def scheme16 : Scheme 6 := ⟨[1, 2], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr16 : ℕ → ℕ := fun j => match j with
      | 11 => 8
      | 14 => 24
      | 17 => 120
      | 25 => 136
      | _ => 0

def scheme17 : Scheme 6 := ⟨[1, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr17 : ℕ → ℕ := fun j => match j with
      | 30 => 152
      | 46 => 40
      | 49 => 168
      | 51 => 184
      | _ => 0

def scheme18 : Scheme 6 := ⟨[2, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr18 : ℕ → ℕ := fun j => readGuide #[0x18900000000000000d800000000000000000000000000000010000000c90000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000d9000000000000000000000000000000c800000188] (j % 25)

def scheme19 : Scheme 6 := ⟨[3, 5], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr19 : ℕ → ℕ := fun j => match j with
      | 26 => 232
      | 42 => 56
      | 47 => 248
      | _ => 0

def scheme21 : Scheme 6 := ⟨[2, 5], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr21 : ℕ → ℕ := fun j => match j with
      | 26 => 264
      | 42 => 265
      | _ => 0

def scheme23 : Scheme 6 := ⟨[1, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr23 : ℕ → ℕ := fun j => match j with
      | 9 => 48
      | 46 => 312
      | 62 => 313
      | _ => 0

def scheme24 : Scheme 6 := ⟨[2, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr24 : ℕ → ℕ := fun j => match j with
      | 31 => 64
      | 41 => 80
      | 42 => 328
      | 58 => 330
      | _ => 0

def scheme25 : Scheme 6 := ⟨[3, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr25 : ℕ → ℕ := fun j => match j with
      | 10 => 344
      | 58 => 347
      | _ => 0

def scheme29 : Scheme 6 := ⟨[4, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr29 : ℕ → ℕ := fun j => match j with
      | 46 => 280
      | 62 => 296
      | _ => 0

def scheme30 : Scheme 6 := ⟨[5, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr30 : ℕ → ℕ := fun j => match j with
      | 1 => 96
      | _ => 0

def scheme31 : Scheme 6 := ⟨[6, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr31 : ℕ → ℕ := fun j => match j with
      | 26 => 72
      | 37 => 112
      | 39 => 128
      | 42 => 88
      | _ => 0

def scheme32 : Scheme 6 := ⟨[7, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr32 : ℕ → ℕ := fun _ => 0

def scheme37 : Scheme 6 := ⟨[1, 12], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr37 : ℕ → ℕ := fun j => match j with
      | 14 => 104
      | 62 => 107
      | _ => 0

def scheme42 : Scheme 6 := ⟨[2, 12], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr42 : ℕ → ℕ := fun j => match j with
      | 10 => 360
      | 26 => 362
      | _ => 0

def scheme43 : Scheme 6 := ⟨[3, 13], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr43 : ℕ → ℕ := fun j => match j with
      | 10 => 376
      | 13 => 144
      | 26 => 377
      | _ => 0

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨3, some ⟨scheme1, [13, 0, 14], addr1⟩⟩
  | 2 => ⟨3, some ⟨scheme2, [13, 0, 15], addr2⟩⟩
  | 3 => ⟨3, some ⟨scheme3, [13, 0, 15], addr3⟩⟩
  | 4 => ⟨3, some ⟨scheme4, [13, 0, 15], addr4⟩⟩
  | 5 => ⟨3, some ⟨scheme5, [13, 3, 15], addr5⟩⟩
  | 8 => ⟨3, some ⟨scheme8, [13, 0, 16, 17], addr8⟩⟩
  | 12 => ⟨3, some ⟨scheme12, [13, 0, 18, 19], addr12⟩⟩
  | 16 => ⟨6, some ⟨scheme16, [0, 13, 14, 15, 1, 16], addr16⟩⟩
  | 17 => ⟨6, some ⟨scheme17, [2, 13, 17, 16, 3], addr17⟩⟩
  | 18 => ⟨6, some ⟨scheme18, [1, 13, 14, 15, 2, 4], addr18⟩⟩
  | 19 => ⟨6, some ⟨scheme19, [2, 13, 18, 0, 14, 17], addr19⟩⟩
  | 21 => ⟨6, some ⟨scheme21, [3, 13, 5, 15, 19, 6], addr21⟩⟩
  | 23 => ⟨6, some ⟨scheme23, [2, 13, 15, 20, 7, 21, 22], addr23⟩⟩
  | 24 => ⟨6, some ⟨scheme24, [1, 13, 15, 17, 23, 24, 2, 25], addr24⟩⟩
  | 25 => ⟨6, some ⟨scheme25, [0, 13, 23, 2, 26, 8, 27, 21, 28], addr25⟩⟩
  | 29 => ⟨6, some ⟨scheme29, [2, 13, 28, 15, 29], addr29⟩⟩
  | 30 => ⟨6, some ⟨scheme30, [3, 13, 27, 9, 30, 24, 31], addr30⟩⟩
  | 31 => ⟨6, some ⟨scheme31, [2, 13, 24, 27, 30, 32], addr31⟩⟩
  | 32 => ⟨6, some ⟨scheme32, [5, 13, 33, 10, 29, 11], addr32⟩⟩
  | 37 => ⟨6, some ⟨scheme37, [2, 13, 32, 30, 24, 14], addr37⟩⟩
  | 42 => ⟨6, some ⟨scheme42, [1, 13, 15, 24, 34, 12, 11, 4, 35], addr42⟩⟩
  | 43 => ⟨6, some ⟨scheme43, [0, 13, 15, 9, 23, 36], addr43⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0xd]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 3 :=
  ⟨[0, 1, 3, 1, 0, 2, 1, 3, 1, 2], [(6, 3), (6, 2), (1, 2), (0, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot3_52


namespace Levine.ChartWalshPrice.SignedPivot3_52

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 52 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot3_52


namespace Levine.ChartWalshPrice.SignedPivot3_52

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 3 :=
  ⟨[0, 1, 2, 3, 1, 2, 3, 0, 1, 0, 3, 1, 2], [(6, 3), (6, 2), (1, 3), (1, 2), (0, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot3_52


namespace Levine.ChartWalshPrice.SignedPivot3_52

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent1_ok : descent1.valid 52 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot3_52
