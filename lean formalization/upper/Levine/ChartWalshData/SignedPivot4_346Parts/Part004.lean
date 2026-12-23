import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_346Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_346

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_346


namespace Levine.ChartWalshPrice.SignedPivot4_346

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 346 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_346


namespace Levine.ChartWalshPrice.SignedPivot4_346

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => readGuide #[0xd4000000d0000000000000000000000000000000cc00000000000000c800000000000000c4000000c0000000d8] (j % 12)

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => match j with
      | 6 => 220
      | 10 => 221
      | 14 => 224
      | _ => 0

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

def addr4 : ℕ → ℕ := fun j => readGuide #[0xec000000e8000000f400000000000000f0000000e4000000ed] (j % 10)

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

def addr5 : ℕ → ℕ := fun j => readGuide #[0x100000000fc00000108000000f800000104] (j % 5)

abbrev scheme7 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_73e5f17bd7aae0af

def addr7 : ℕ → ℕ := fun j => readGuide #[0x11100000114000001180000010c00000110] (j % 6)

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => readGuide #[0x1240000012c0000012000000125000001280000011c00000000] (j % 7)

abbrev scheme9 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0abb1d4c1a504c20

def addr9 : ℕ → ℕ := fun j => readGuide #[0x1440000014000000000000000000000013c00000000000001380000014c000001340000013000000148] (j % 12)

abbrev scheme11 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_8405f811101fee93

def addr11 : ℕ → ℕ := fun j => match j with
      | 5 => 336
      | 6 => 340
      | 10 => 341
      | _ => 0

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

def addr16 : ℕ → ℕ := fun j => match j with
      | 129 => 1
      | 150 => 4
      | _ => 0

abbrev scheme17 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a39c90b5ae0b293c

def addr17 : ℕ → ℕ := fun j => readGuide #[0x2400000014000000200000002c0000000c0000000000000030000000000000002800000010000000080000001c000000000000001800000000] (j % 17)

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme20 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e3c33c55f7329820

def addr20 : ℕ → ℕ := fun j => match j with
      | 91 => 52
      | 93 => 56
      | 137 => 60
      | 141 => 64
      | _ => 0

abbrev scheme21 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0e4c878e0170700a

def addr21 : ℕ → ℕ := fun j => match j with
      | 65 => 68
      | 69 => 72
      | 154 => 76
      | 186 => 80
      | _ => 0

abbrev scheme23 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_35e142cadf29a663

def addr23 : ℕ → ℕ := fun j => readGuide #[0x600000006800000000000000700000006c00000000000000640000000000000000000000000000005c000000000000000000000000000000580000000000000074000000540000000000000000] (j % 20)

abbrev scheme25 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f407f483a407cf4b

def addr25 : ℕ → ℕ := fun j => match j with
      | 25 => 120
      | 37 => 124
      | 137 => 121
      | 181 => 125
      | _ => 0

abbrev scheme26 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_74ab85ec4769ea72

abbrev addr26 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme27 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a128111b2dc637fd

def addr27 : ℕ → ℕ := fun j => match j with
      | 26 => 128
      | _ => 0

abbrev scheme29 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e0dd8b5ee572a8c2

def addr29 : ℕ → ℕ := fun j => match j with
      | 88 => 132
      | 133 => 136
      | _ => 0

abbrev scheme30 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_398f3527509ffb0c

abbrev addr30 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme32 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_31d0a63780a3ccca

abbrev addr32 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme33 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_883b64c796d9f3ec

def addr33 : ℕ → ℕ := fun j => match j with
      | 65 => 140
      | 134 => 144
      | 230 => 148
      | _ => 0

abbrev scheme34 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_637570acdb055283

def addr34 : ℕ → ℕ := fun j => readGuide #[0xb0000000b200000000000000ac00000000000000a80000009a0000000000000000000000a4000000000000000000000000000000000000009c000000980000000000000000000000a0000000000000000000000000000000000000000000000000000000a2] (j % 27)

abbrev scheme35 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_881dbb44acb94192

def addr35 : ℕ → ℕ := fun j => match j with
      | 171 => 180
      | 233 => 184
      | _ => 0

abbrev scheme44 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_65c90a218861fe5f

def addr44 : ℕ → ℕ := fun j => match j with
      | 65 => 188
      | 81 => 191
      | _ => 0

abbrev scheme51 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_57010ab5a912f4fe

abbrev addr51 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme52 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_9e7e15cce42696a9

abbrev addr52 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme53 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e2857df161637798

abbrev addr53 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme54 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_beae82de70841666

abbrev addr54 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme57 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_c8f2169fc2d0ad55

abbrev addr57 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme58 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_bc707a7627ca46a9

abbrev addr58 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme60 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_92a0b87bc05db073

abbrev addr60 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme61 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_204ce0ffcee97d57

abbrev addr61 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [2, 0, 3, 4, 5, 6], addr1⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [0, 7, 8, 2, 5, 9, 10], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [7, 0, 11, 9, 10, 8], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [0, 11, 2, 12, 13, 14], addr5⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [14, 1, 2, 12, 13, 15], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [0, 11, 15, 13, 16, 17], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [2, 0, 9, 12, 13], addr9⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [0, 7, 11, 16, 10, 12, 5, 18], addr11⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 2, 3, 4, 5, 6, 7, 8, 9], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [0, 2, 3, 10, 11, 12, 4, 13, 14], addr17⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0, 2, 10, 6, 12, 3, 15], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [0, 3, 2, 12, 16, 17], addr20⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [0, 2, 3, 4, 18, 7, 13, 10, 19, 20], addr21⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [0, 2, 3, 21, 22, 23, 24, 13, 6, 4, 25, 26], addr23⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [0, 2, 3, 21, 24, 27, 28, 6, 29], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [0, 3, 2, 27, 19, 21], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [0, 3, 2, 7, 22, 4, 24, 30, 13, 25, 31, 32], addr27⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [0, 2, 3, 16, 27, 33, 14, 34, 35, 36, 37], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [0, 2, 3, 24, 33, 38, 5, 39, 16, 13, 23, 30], addr30⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [0, 3, 2, 16, 40, 41], addr32⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [0, 2, 3, 42, 38, 33, 43, 6, 44, 7, 23, 45], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [0, 2, 22, 3, 43, 35, 10, 46, 47, 13, 9, 48], addr34⟩⟩
  | 35 => ⟨8, some ⟨scheme35, [0, 2, 3, 21, 43, 46, 49, 50, 51, 35, 4, 52], addr35⟩⟩
  | 44 => ⟨8, some ⟨scheme44, [0, 3, 15, 19, 17, 53, 7, 54, 55, 56, 57], addr44⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0, 2, 1, 3, 4, 5, 6, 7, 8, 9], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0, 2, 10, 11, 4, 12, 7, 13, 14], addr52⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [0, 2, 10, 4, 15, 16, 13, 17, 7, 18], addr53⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [0, 2, 1, 4, 3, 17, 6, 19, 15], addr54⟩⟩
  | 57 => ⟨12, some ⟨scheme57, [0, 2, 20, 6, 8], addr57⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [0, 2, 3, 7, 15, 4, 17], addr58⟩⟩
  | 60 => ⟨12, some ⟨scheme60, [0, 3, 2, 17, 7, 21, 22], addr60⟩⟩
  | 61 => ⟨12, some ⟨scheme61, [0, 2, 10, 7, 5, 3], addr61⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x1590000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0], [(7, 5), (6, 5), (1, 0), (0, 1), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot4_346


namespace Levine.ChartWalshPrice.SignedPivot4_346

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 346 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_346
