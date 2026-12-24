import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_287Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot4_287

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => readGuide #[0x40000000000000003000000000000000000000000000000000000000200000001000000050] (j % 10)

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => readGuide #[0x61000000810000000000000070000000800000006000000000] (j % 8)

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => match j with
      | 2 => 144
      | 6 => 160
      | 10 => 176
      | _ => 0

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

def addr4 : ℕ → ℕ := fun j => readGuide #[0xe1000000c1000000f0000000d0000000c0000000e000000000] (j % 8)

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => readGuide #[0x140000000000000013000000000000000000000000000000101000001110000000000000120000001100000010000000131] (j % 13)

abbrev scheme9 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0abb1d4c1a504c20

def addr9 : ℕ → ℕ := fun j => readGuide #[0x18000000170000001600000015000000190] (j % 5)

abbrev scheme10 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1041d7e6ae7d474a

def addr10 : ℕ → ℕ := fun j => readGuide #[0x1e00000000000000000000001d00000000000000000000001a1000001b100000000000001c0000001b0000001a0000001d1] (j % 14)

abbrev scheme12 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_25b6b54486d09a97

def addr12 : ℕ → ℕ := fun j => match j with
      | 2 => 496
      | 5 => 497
      | 10 => 512
      | 11 => 528
      | _ => 0

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme17 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a39c90b5ae0b293c

abbrev addr17 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

abbrev addr18 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme22 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0ca117e94f8d8a5f

abbrev addr22 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme23 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_35e142cadf29a663

abbrev addr23 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme24 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a34a3bf8e3abf0bf

abbrev addr24 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme25 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f407f483a407cf4b

abbrev addr25 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme27 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a128111b2dc637fd

abbrev addr27 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme28 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f24af0217d1636eb

abbrev addr28 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme29 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e0dd8b5ee572a8c2

abbrev addr29 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme30 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_398f3527509ffb0c

abbrev addr30 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme31 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_868b66ce4c3315e2

abbrev addr31 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme32 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_31d0a63780a3ccca

abbrev addr32 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme42 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e075e54caf3f06ad

def addr42 : ℕ → ℕ := fun j => match j with
      | 145 => 16392
      | 152 => 16394
      | 230 => 16393
      | 232 => 16395
      | _ => 0

abbrev scheme45 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a7aa897fa89a2339

abbrev addr45 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme51 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_57010ab5a912f4fe

abbrev addr51 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme52 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_9e7e15cce42696a9

abbrev addr52 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme53 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e2857df161637798

abbrev addr53 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme54 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_beae82de70841666

abbrev addr54 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme55 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_b22d269109495c83

def addr55 : ℕ → ℕ := fun j => readGuide #[0x18000000000000001b000000000000001a000000020000000a00000000000000090000000b00000000000000000000000000000000000000000000001900000008] (j % 18)

abbrev scheme56 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e5dc0571836b89b2

abbrev addr56 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme59 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_ea831c778923dd1d

abbrev addr59 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme62 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e665ce405d1e3da5

abbrev addr62 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [0, 15, 16, 17], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [18, 0], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [0, 15, 19, 20], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [18, 0, 16, 21], addr4⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [15, 7, 16], addr6⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [0, 15, 16, 22], addr9⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [15, 14, 23], addr10⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [0, 15, 24, 25], addr12⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 15, 16, 17, 12, 18, 19], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [0, 15, 18, 13, 20], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [0, 15, 18, 21, 22], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0, 15, 13, 18, 23], addr19⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [0, 15, 18, 20, 24], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [0, 15, 25, 18, 21], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [0, 15, 18, 21, 26], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [0, 15, 18, 21, 27], addr25⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [0, 15, 18, 27, 20], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [0, 15, 18, 27, 16], addr28⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [0, 15, 16, 2, 18, 28], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [0, 15, 16, 21, 18, 29, 11, 6, 30], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [0, 15, 7, 18, 14], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [0, 15, 18, 31, 6, 32, 29, 33, 34], addr32⟩⟩
  | 42 => ⟨8, some ⟨scheme42, [0, 15, 16, 21, 35], addr42⟩⟩
  | 45 => ⟨8, some ⟨scheme45, [0, 15, 25, 16, 21], addr45⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0], addr52⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [0, 15, 1, 16, 2, 17, 3, 4], addr53⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [0, 16, 5, 2, 6, 15], addr54⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [0, 15, 7, 2, 8, 18, 19, 17, 20, 21, 22, 23, 9], addr55⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [0, 16, 1, 19, 20, 6, 2, 18, 10, 24, 25, 23, 26, 11], addr56⟩⟩
  | 59 => ⟨12, some ⟨scheme59, [0, 4, 15, 16, 18, 27, 26, 1], addr59⟩⟩
  | 62 => ⟨12, some ⟨scheme62, [0], addr62⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x2210000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 3, 0, 1, 0, 3, 0, 1], [(6, 5), (6, 4), (6, 0), (5, 4), (4, 5), (5, 4), (2, 0), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot4_287


namespace Levine.ChartWalshPrice.SignedPivot4_287

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 287 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_287


namespace Levine.ChartWalshPrice.SignedPivot4_287

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[3, 1, 0, 2, 3, 0, 1, 0, 2, 3, 0, 1, 3], [(3, 2), (2, 3), (2, 1), (2, 0), (3, 2)]⟩

end Levine.ChartWalshPrice.SignedPivot4_287


namespace Levine.ChartWalshPrice.SignedPivot4_287

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent1_ok : descent1.valid 287 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_287
