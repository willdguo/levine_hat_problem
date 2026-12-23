import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_546Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_546

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_546


namespace Levine.ChartWalshPrice.SignedPivot4_546

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 546 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_546


namespace Levine.ChartWalshPrice.SignedPivot4_546

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => readGuide #[0x8000000000000000000000007d00000000000000000000000000000078000000000000000000000070000000000000006800000088] (j % 14)

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => readGuide #[0xad000000b0000000a500000000000000a800000000000000a0000000c00000009800000090000000b8] (j % 12)

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => readGuide #[0xd5000000cd0000000000000000000000d0000000c8000000e0000000d400000000000000d800000000] (j % 11)

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

def addr5 : ℕ → ℕ := fun j => readGuide #[0xef00000100000000fd00000000000000ea00000000000000f8000000f0000000e800000108000000fc] (j % 12)

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => readGuide #[0x11d0000011500000000000000000000011800000110000001280000011c000000000000012000000000] (j % 11)

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme17 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a39c90b5ae0b293c

def addr17 : ℕ → ℕ := fun j => match j with
      | 227 => 1
      | 239 => 8
      | 254 => 9
      | _ => 0

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

def addr18 : ℕ → ℕ := fun j => match j with
      | 233 => 16
      | _ => 0

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme21 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0e4c878e0170700a

def addr21 : ℕ → ℕ := fun j => readGuide #[0x2100000019000000000000000000000000000000000000000000000000000000180000000000000028000000200000000000000000000000290000000000000000] (j % 17)

abbrev scheme23 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_35e142cadf29a663

def addr23 : ℕ → ℕ := fun j => match j with
      | 30 => 48
      | 94 => 56
      | 95 => 50
      | _ => 0

abbrev scheme24 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a34a3bf8e3abf0bf

def addr24 : ℕ → ℕ := fun j => readGuide #[0x48000000000000005c00000000000000640000000000000000000000400000000000000000000000000000000000000000000000000000000000000000000000550000000000000065000000540000006300000000000000000000000000000000000000580000000000000000000000500000006200000060000000000000000000000066000000430000004b] (j % 36)

abbrev scheme51 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_57010ab5a912f4fe

abbrev addr51 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme52 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_9e7e15cce42696a9

abbrev addr52 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme53 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e2857df161637798

abbrev addr53 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme54 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_beae82de70841666

abbrev addr54 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme61 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_204ce0ffcee97d57

abbrev addr61 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [0, 5, 6, 7, 8, 9], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [5, 0, 10, 11], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [1, 5, 11], addr3⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [5, 0, 11, 12], addr5⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [1, 5, 11], addr6⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 5, 1, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [0, 5, 1, 7, 15, 16, 17, 18], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [1, 5, 7, 9, 19, 0, 20, 21, 14, 16, 22, 23], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [1, 5, 7, 9, 6, 16, 24, 25, 26], addr19⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [1, 5, 23, 20, 9, 0, 27, 6, 17, 2, 22, 15, 3, 28], addr21⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [0, 5, 1, 20, 9, 8, 7, 29, 11, 16, 15, 30, 31], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [1, 5, 30, 9, 6, 0, 20, 15, 2, 19, 4, 24, 29, 32, 33, 34, 35], addr24⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0], addr52⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [0], addr53⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [0], addr54⟩⟩
  | 61 => ⟨12, some ⟨scheme61, [0], addr61⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x1310000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 2, 1, 3, 1, 0, 2], [(7, 6), (6, 7), (7, 6), (1, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot4_546


namespace Levine.ChartWalshPrice.SignedPivot4_546

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 546 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_546
