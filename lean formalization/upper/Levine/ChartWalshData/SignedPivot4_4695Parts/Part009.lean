import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_4695Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot4_4695

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => match j with
      | 5 => 44
      | 9 => 4
      | 12 => 8220
      | _ => 0

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => match j with
      | 0 => 8196
      | _ => 0

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

def addr4 : ℕ → ℕ := fun j => match j with
      | 1 => 36
      | 4 => 8204
      | 8 => 16388
      | 13 => 12
      | _ => 0

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => match j with
      | 1 => 28
      | 4 => 48
      | 13 => 29
      | _ => 0

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => match j with
      | 5 => 20
      | 9 => 21
      | 12 => 56
      | _ => 0

abbrev scheme11 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_8405f811101fee93

def addr11 : ℕ → ℕ := fun j => match j with
      | 0 => 8212
      | _ => 0

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme17 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a39c90b5ae0b293c

abbrev addr17 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

abbrev addr18 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme20 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e3c33c55f7329820

abbrev addr20 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme23 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_35e142cadf29a663

def addr23 : ℕ → ℕ := fun j => match j with
      | 99 => 8
      | 205 => 16
      | _ => 0

abbrev scheme24 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a34a3bf8e3abf0bf

abbrev addr24 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme26 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_74ab85ec4769ea72

def addr26 : ℕ → ℕ := fun j => match j with
      | 102 => 24
      | _ => 0

abbrev scheme27 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a128111b2dc637fd

abbrev addr27 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme28 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f24af0217d1636eb

abbrev addr28 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme29 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e0dd8b5ee572a8c2

def addr29 : ℕ → ℕ := fun j => match j with
      | 207 => 32
      | _ => 0

abbrev scheme32 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_31d0a63780a3ccca

abbrev addr32 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme36 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b253186a028ec7ff

def addr36 : ℕ → ℕ := fun j => match j with
      | 14 => 40
      | _ => 0

abbrev scheme38 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_ff904a991bca8209

abbrev addr38 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [9, 3], addr1⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [9, 0], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [9], addr4⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [9, 3], addr6⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [9, 3], addr8⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [9, 3, 10, 11], addr11⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 9, 10, 1, 11, 2], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [1, 10, 9, 0, 11, 12, 3], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [9, 10, 4, 11, 12, 13, 14, 5, 0, 15, 16], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0, 9, 11, 1, 10, 5, 12], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [0, 10, 9, 1, 17, 3, 14, 18], addr20⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [5, 10, 9, 0, 11, 12, 19, 20, 15, 21], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [9, 17, 11, 13, 0, 1, 14, 19, 16, 6], addr24⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [6, 9, 17, 1, 20, 3, 15, 12, 14, 7], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [5, 9, 17, 6, 11, 12, 0, 1, 22], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [9, 17, 11, 6, 0, 23, 1], addr28⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [5, 9, 10, 11, 12, 24, 25], addr29⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [9, 17, 11, 6, 1, 12, 0, 26], addr32⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [6, 9, 5, 20, 4, 15, 10, 1, 7, 8, 27], addr36⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [6, 4, 15, 20, 3], addr38⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x9]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 1, 2, 3, 0, 1, 2, 3, 1, 0, 2, 3, 1, 0], [(7, 6), (7, 5), (7, 3), (6, 7), (6, 5), (6, 4), (6, 3), (6, 2), (7, 6), (5, 7), (5, 6), (5, 4), (5, 3), (5, 2), (6, 5), (2, 3), (1, 3), (1, 0), (0, 2), (0, 1), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot4_4695


namespace Levine.ChartWalshPrice.SignedPivot4_4695

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 4695 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_4695


namespace Levine.ChartWalshPrice.SignedPivot4_4695

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 0, 1], [(7, 4), (7, 0), (6, 4), (3, 2), (3, 1), (3, 0), (2, 0), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot4_4695


namespace Levine.ChartWalshPrice.SignedPivot4_4695

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent1_ok : descent1.valid 4695 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_4695
