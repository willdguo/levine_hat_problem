import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_224Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_224

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_224


namespace Levine.ChartWalshPrice.SignedPivot4_224

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 224 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_224


namespace Levine.ChartWalshPrice.SignedPivot4_224

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => readGuide #[0xbb000000bf000000b700000000000000bc000000b8000000b4000000b0000000af000000ac000000c0] (j % 12)

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => readGuide #[0xd8000000d40000000000000000000000d0000000cc00000000000000c8000000c4000000dc00000000] (j % 11)

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => readGuide #[0xee000000f2000000ea00000000000000f0000000ec000000e8000000e4000000e2000000e0000000f4] (j % 12)

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => readGuide #[0x11c000001180000011400000110000000000000010c000001080000010400000100000000fc000000f800000120] (j % 12)

abbrev scheme9 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0abb1d4c1a504c20

def addr9 : ℕ → ℕ := fun j => readGuide #[0x13c000001380000000000000134000001300000012c0000000000000000000001280000012400000140] (j % 12)

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

def addr18 : ℕ → ℕ := fun j => match j with
      | 25 => 16
      | 145 => 17
      | 184 => 20
      | _ => 0

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

def addr19 : ℕ → ℕ := fun j => readGuide #[0x20000000000000001800000000000000220000001a0000000000000000000000000000001e0000001c00000000] (j % 12)

abbrev scheme23 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_35e142cadf29a663

def addr23 : ℕ → ℕ := fun j => match j with
      | 131 => 36
      | 137 => 40
      | 152 => 44
      | _ => 0

abbrev scheme25 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f407f483a407cf4b

abbrev addr25 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme26 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_74ab85ec4769ea72

def addr26 : ℕ → ℕ := fun j => match j with
      | 67 => 48
      | 69 => 52
      | 78 => 56
      | 137 => 60
      | _ => 0

abbrev scheme27 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a128111b2dc637fd

abbrev addr27 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme29 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e0dd8b5ee572a8c2

def addr29 : ℕ → ℕ := fun j => readGuide #[0x5800000054000000000000000000000056000000000000005a000000000000000000000050000000440000004000000000000000000000004c000000480000005c00000060] (j % 18)

abbrev scheme31 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_868b66ce4c3315e2

def addr31 : ℕ → ℕ := fun j => readGuide #[0x7800000088000000800000009000000074000000840000007c0000000000000000000000700000006800000000000000000000006c0000006400000000000000000000008c] (j % 18)

abbrev scheme33 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_883b64c796d9f3ec

def addr33 : ℕ → ℕ := fun j => readGuide #[0xa80000000000000000000000000000000000000000000000a5000000a100000000000000000000000000000000000000000000000000000000000000000000000000000000000000a9000000a400000000000000a00000000000000098000000000000009c00000099000000940000009500000000000000000000000000000000] (j % 33)

abbrev scheme51 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_57010ab5a912f4fe

abbrev addr51 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme52 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_9e7e15cce42696a9

abbrev addr52 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme53 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e2857df161637798

abbrev addr53 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme54 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_beae82de70841666

def addr54 : ℕ → ℕ := fun j => match j with
      | 2871 => 4
      | 3139 => 8
      | 3151 => 12
      | _ => 0

abbrev scheme58 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_bc707a7627ca46a9

abbrev addr58 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [9, 10, 5], addr1⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [5, 9, 10], addr3⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [9, 10, 5], addr6⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [9, 5, 11], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [4, 9, 11, 12], addr9⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 9, 10, 11, 12, 13, 14, 15, 16], addr16⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [9, 0, 11, 14, 17, 18, 10, 19, 20, 21, 12, 22, 23, 24, 25], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0, 14, 15, 18, 17, 26, 9, 5, 6, 27], addr19⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [12, 0, 21, 10, 11, 13, 28, 29, 30, 26, 14, 31], addr23⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [12, 10, 1, 15, 26, 5], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [12, 0, 15, 7, 25, 28, 5, 30, 32, 33, 34], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [12, 1, 21, 10, 7, 11, 20, 34, 14], addr27⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [12, 0, 25, 19, 29, 11, 9, 35, 30, 26, 28, 33, 36, 37, 38, 39, 40, 41, 42], addr29⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [12, 0, 15, 13, 29, 1, 18, 4, 35, 27, 33, 8, 43, 44, 45], addr31⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [12, 0, 25, 15, 10, 46, 47, 33, 48, 13, 49], addr33⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0, 9, 1, 2, 10], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [9, 11, 0, 2, 12, 13, 14], addr52⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [0, 11, 15, 12, 16, 3, 17], addr53⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [0, 15, 2, 4, 17, 18], addr54⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [11, 2, 0, 15, 12, 4, 19, 20], addr58⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x1450000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[1, 3, 0, 1, 0, 3, 1], [(1, 0), (0, 2), (0, 1), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot4_224


namespace Levine.ChartWalshPrice.SignedPivot4_224

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 224 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_224
