import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_1041Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_1041

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_1041


namespace Levine.ChartWalshPrice.SignedPivot4_1041

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 1041 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_1041


namespace Levine.ChartWalshPrice.SignedPivot4_1041

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => readGuide #[0x7900000084000000000000008000000000000000000000007c00000000000000780000000000000074000000700000007d] (j % 14)

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => match j with
      | 4 => 136
      | 12 => 137
      | _ => 0

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => readGuide #[0x9c0000009800000000000000000000009400000000000000900000008c000000950000000000000091] (j % 12)

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

def addr4 : ℕ → ℕ := fun j => readGuide #[0xad000000ac000000a8000000a4000000a0000000b0] (j % 7)

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

def addr5 : ℕ → ℕ := fun j => readGuide #[0xb8000000bc000000b4000000c0000000b9] (j % 6)

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => readGuide #[0xe0000000dc00000000000000d800000000000000000000000000000000000000d4000000d0000000cc000000c8000000c4000000e4] (j % 14)

abbrev scheme9 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0abb1d4c1a504c20

def addr9 : ℕ → ℕ := fun j => match j with
      | 2 => 232
      | 9 => 236
      | 11 => 240
      | 12 => 244
      | _ => 0

abbrev scheme12 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_25b6b54486d09a97

def addr12 : ℕ → ℕ := fun j => readGuide #[0x10c000000000000000000000108000000000000010400000100000000fc000000f800000106] (j % 12)

abbrev scheme13 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_f136ed4dba154a55

def addr13 : ℕ → ℕ := fun j => match j with
      | 4 => 272
      | 9 => 276
      | 11 => 280
      | 12 => 274
      | _ => 0

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme17 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a39c90b5ae0b293c

def addr17 : ℕ → ℕ := fun j => readGuide #[0xd00000000000000000000000c0000000000000000000000080000000400000005] (j % 9)

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

def addr18 : ℕ → ℕ := fun j => readGuide #[0x140000000000000000000000000000001000000000000000000000000000000017000000000000000000000015000000000000001800000016000000000000000000000000] (j % 19)

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

def addr19 : ℕ → ℕ := fun j => match j with
      | 149 => 28
      | _ => 0

abbrev scheme21 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0e4c878e0170700a

abbrev addr21 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme23 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_35e142cadf29a663

def addr23 : ℕ → ℕ := fun j => match j with
      | 39 => 32
      | _ => 0

abbrev scheme24 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a34a3bf8e3abf0bf

def addr24 : ℕ → ℕ := fun j => readGuide #[0x30000000250000000000000024000000000000002c00000028] (j % 9)

abbrev scheme25 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f407f483a407cf4b

def addr25 : ℕ → ℕ := fun j => match j with
      | 147 => 52
      | _ => 0

abbrev scheme27 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a128111b2dc637fd

def addr27 : ℕ → ℕ := fun j => match j with
      | 118 => 56
      | _ => 0

abbrev scheme29 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e0dd8b5ee572a8c2

def addr29 : ℕ → ℕ := fun j => match j with
      | 67 => 60
      | 82 => 64
      | 87 => 68
      | 212 => 72
      | _ => 0

abbrev scheme30 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_398f3527509ffb0c

def addr30 : ℕ → ℕ := fun j => match j with
      | 87 => 76
      | 185 => 80
      | _ => 0

abbrev scheme33 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_883b64c796d9f3ec

def addr33 : ℕ → ℕ := fun j => match j with
      | 35 => 84
      | _ => 0

abbrev scheme34 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_637570acdb055283

def addr34 : ℕ → ℕ := fun j => match j with
      | 52 => 88
      | _ => 0

abbrev scheme37 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b322b982bf2eeb1a

def addr37 : ℕ → ℕ := fun j => match j with
      | 33 => 92
      | 41 => 96
      | 231 => 100
      | 233 => 104
      | _ => 0

abbrev scheme42 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e075e54caf3f06ad

abbrev addr42 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme43 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f55a2996f543bf1e

abbrev addr43 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme49 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_59339bc3a06abb6f

def addr49 : ℕ → ℕ := fun j => match j with
      | 7 => 108
      | 15 => 110
      | 127 => 109
      | 247 => 111
      | _ => 0

abbrev scheme51 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_57010ab5a912f4fe

abbrev addr51 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme52 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_9e7e15cce42696a9

abbrev addr52 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme53 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e2857df161637798

abbrev addr53 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme55 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_b22d269109495c83

abbrev addr55 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme56 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e5dc0571836b89b2

abbrev addr56 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme57 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_c8f2169fc2d0ad55

abbrev addr57 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme61 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_204ce0ffcee97d57

abbrev addr61 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme62 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e665ce405d1e3da5

abbrev addr62 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme65 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_ccf3541d7555bf6b

abbrev addr65 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [19, 3], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [19, 2, 20, 21, 22], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [19, 2, 7], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [19, 2, 21, 23, 24], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [19, 2, 25, 26], addr5⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [19, 2, 27], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [19, 2, 11, 25], addr9⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [19, 2, 15, 27, 28, 29], addr12⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [19, 18, 30, 31], addr13⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [2, 19, 3, 20, 7, 21, 22, 23, 24, 25], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [2, 19, 5, 20, 22, 23, 26, 27, 28, 8, 21, 29], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [2, 19, 5, 20, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [2, 19, 7, 20, 38, 0, 40, 41, 42, 43, 32, 44], addr19⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [2, 19, 5, 26, 6, 22, 45, 46, 47, 9, 48, 49, 50], addr21⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [2, 19, 5, 20, 27, 23, 10, 51, 52, 3, 24, 11, 12, 53, 54, 55], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [2, 42, 0, 51, 20, 5, 23, 52, 56, 57, 26, 35, 13, 58, 59, 60, 61, 62], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [2, 61, 5, 19, 20, 9, 41, 38, 63, 0, 24, 55], addr25⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [2, 19, 20, 30, 55, 11, 54, 14, 64, 25], addr27⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [2, 0, 65, 51, 15, 10, 55, 66, 62, 67, 68, 52, 22, 38, 69, 70, 71, 72, 73], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [2, 19, 5, 20, 38, 22, 15, 23, 44, 51, 74, 11, 12, 73, 75], addr30⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [2, 61, 5, 55, 38, 59, 48, 16, 27, 73, 75, 17, 23, 45, 52, 41, 29, 76, 77], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [2, 65, 20, 42, 38, 18, 32, 9, 78, 40, 54, 27, 29], addr34⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [2, 18, 3, 22, 20, 15, 79, 29, 70, 55, 67], addr37⟩⟩
  | 42 => ⟨8, some ⟨scheme42, [2, 65, 20, 15, 46, 22, 80, 5, 55, 35, 81, 82, 71, 83, 84, 85, 58, 61, 38, 86], addr42⟩⟩
  | 43 => ⟨8, some ⟨scheme43, [2, 65, 7, 55, 22, 18, 84, 62, 5, 29, 87, 16, 53], addr43⟩⟩
  | 49 => ⟨8, some ⟨scheme49, [2, 65, 5, 61, 19, 17, 79, 30, 88, 18, 53], addr49⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0, 1, 19, 20, 2, 3], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [2, 4, 19, 5, 3], addr52⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [2], addr53⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [2, 5, 6], addr55⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [2, 5, 6, 19, 21], addr56⟩⟩
  | 57 => ⟨12, some ⟨scheme57, [2], addr57⟩⟩
  | 61 => ⟨12, some ⟨scheme61, [2, 5, 6, 19, 4], addr61⟩⟩
  | 62 => ⟨12, some ⟨scheme62, [2, 5, 19, 22, 0], addr62⟩⟩
  | 65 => ⟨12, some ⟨scheme65, [0, 21, 2, 19, 3], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x11d0000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 1, 3, 1, 0], [(7, 2), (1, 2)]⟩

end Levine.ChartWalshPrice.SignedPivot4_1041


namespace Levine.ChartWalshPrice.SignedPivot4_1041

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 1041 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_1041
