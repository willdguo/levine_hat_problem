import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_363Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_363

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_363


namespace Levine.ChartWalshPrice.SignedPivot4_363

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 363 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_363


namespace Levine.ChartWalshPrice.SignedPivot4_363

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => readGuide #[0xe00000011000000000000000d000000100000000c0000000f] (j % 7)

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => readGuide #[0x1600000015000000140000001300000017000000120000000000000000] (j % 11)

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => match j with
      | 2 => 24
      | 3 => 25
      | 4 => 26
      | 14 => 27
      | _ => 0

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

def addr4 : ℕ → ℕ := fun j => readGuide #[0x220000000000000021000000200000001f0000001e000000230000001d0000001c00000000] (j % 11)

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

def addr5 : ℕ → ℕ := fun j => readGuide #[0x2700000026000000250000002400000028] (j % 7)

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => readGuide #[0x2c0000002b0000002a0000002e000000000000002d0000002900000000] (j % 8)

abbrev scheme7 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_73e5f17bd7aae0af

def addr7 : ℕ → ℕ := fun j => readGuide #[0x32000000000000000000000031000000000000000000000030000000340000002f00000033] (j % 10)

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => readGuide #[0x350000003a0000003900000038000000000000003700000036] (j % 9)

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme17 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a39c90b5ae0b293c

def addr17 : ℕ → ℕ := fun j => match j with
      | 86 => 1
      | 115 => 2
      | _ => 0

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

def addr18 : ℕ → ℕ := fun j => match j with
      | 20 => 3
      | 39 => 4
      | 114 => 5
      | _ => 0

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme20 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e3c33c55f7329820

def addr20 : ℕ → ℕ := fun j => match j with
      | 83 => 6
      | 116 => 7
      | _ => 0

abbrev scheme21 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0e4c878e0170700a

def addr21 : ℕ → ℕ := fun j => match j with
      | 53 => 8
      | _ => 0

abbrev scheme22 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0ca117e94f8d8a5f

def addr22 : ℕ → ℕ := fun j => match j with
      | 83 => 9
      | 86 => 10
      | 113 => 11
      | _ => 0

abbrev scheme23 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_35e142cadf29a663

abbrev addr23 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme24 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a34a3bf8e3abf0bf

abbrev addr24 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme25 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f407f483a407cf4b

abbrev addr25 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme29 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e0dd8b5ee572a8c2

abbrev addr29 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme30 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_398f3527509ffb0c

abbrev addr30 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme31 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_868b66ce4c3315e2

abbrev addr31 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme32 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_31d0a63780a3ccca

abbrev addr32 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme51 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_57010ab5a912f4fe

abbrev addr51 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme52 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_9e7e15cce42696a9

abbrev addr52 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme53 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e2857df161637798

abbrev addr53 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme54 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_beae82de70841666

abbrev addr54 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme55 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_b22d269109495c83

abbrev addr55 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme56 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e5dc0571836b89b2

abbrev addr56 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme57 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_c8f2169fc2d0ad55

abbrev addr57 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme58 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_bc707a7627ca46a9

abbrev addr58 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [2, 4, 0, 5, 6], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [2, 4, 0, 5, 7, 8], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [2, 4, 0, 7, 9], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [2, 10, 8], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [2, 4, 7, 8], addr5⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [2, 4, 5], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [2, 4, 5, 11], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [2, 12, 10, 7, 8, 13], addr8⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [2, 4, 0, 5, 6, 7], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [2, 4, 0, 6, 1], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [2, 6, 0, 8, 9], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [2, 6, 0, 8, 3, 10, 11], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [2, 4, 0, 6, 12], addr20⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [2, 4, 0, 8], addr21⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [2, 6, 0, 12, 13, 14], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [2, 6, 9, 15, 0, 16, 17, 18, 19], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [2, 6, 9, 0, 8], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [2, 8, 20, 0], addr25⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [2, 6, 9, 5, 21, 22], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [2, 8, 4, 6, 23, 24], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [2, 6, 0, 24, 14, 25, 7, 26], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [2, 6, 0, 24, 23, 27, 28], addr32⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0, 4, 1], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [2], addr52⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [2], addr53⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [0], addr54⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [0, 4, 1], addr55⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [0, 2, 1, 5], addr56⟩⟩
  | 57 => ⟨12, some ⟨scheme57, [0, 2, 5, 1], addr57⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [4, 3], addr58⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x3c0000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[2, 1, 3, 1, 2], [(0, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot4_363


namespace Levine.ChartWalshPrice.SignedPivot4_363

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 363 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_363
