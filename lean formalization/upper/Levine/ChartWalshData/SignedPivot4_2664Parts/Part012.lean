import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_2664Parts.Part011

namespace Levine.ChartWalshPrice.SignedPivot4_2664

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => match j with
      | 7 => 24582
      | 9 => 12
      | 10 => 14
      | 15 => 24583
      | _ => 0

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => readGuide #[0x240000c0060000900600000018000000000000c007] (j % 6)

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => match j with
      | 3 => 48
      | 9 => 60
      | 10 => 62
      | _ => 0

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

def addr4 : ℕ → ℕ := fun j => match j with
      | 6 => 24594
      | 14 => 24595
      | _ => 0

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

def addr5 : ℕ → ℕ := fun j => match j with
      | 3 => 72
      | 6 => 24606
      | 14 => 24607
      | _ => 0

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => match j with
      | 3 => 84
      | _ => 0

abbrev scheme10 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1041d7e6ae7d474a

abbrev addr10 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme12 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_25b6b54486d09a97

def addr12 : ℕ → ℕ := fun j => match j with
      | 10 => 96
      | _ => 0

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme17 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a39c90b5ae0b293c

abbrev addr17 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

def addr18 : ℕ → ℕ := fun j => match j with
      | 99 => 18
      | 195 => 1
      | 227 => 19
      | _ => 0

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme21 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0e4c878e0170700a

def addr21 : ℕ → ℕ := fun j => match j with
      | 99 => 30
      | 227 => 31
      | _ => 0

abbrev scheme23 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_35e142cadf29a663

abbrev addr23 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme24 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a34a3bf8e3abf0bf

def addr24 : ℕ → ℕ := fun j => match j with
      | 83 => 42
      | 99 => 44
      | 116 => 12294
      | _ => 0

abbrev scheme25 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f407f483a407cf4b

abbrev addr25 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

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

abbrev scheme37 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b322b982bf2eeb1a

abbrev addr37 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme42 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e075e54caf3f06ad

def addr42 : ℕ → ℕ := fun j => match j with
      | 99 => 6
      | _ => 0

abbrev scheme43 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f55a2996f543bf1e

abbrev addr43 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [1, 8, 7], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [8, 1, 2, 9], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [1, 8], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [1, 8, 10], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [1, 8, 10], addr5⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [1, 10, 11, 12, 13], addr8⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [1, 10, 11, 14], addr10⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [1, 11, 10, 15], addr12⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 8, 9, 10, 11, 12], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [8, 1], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [1, 0, 8, 2, 3], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [1, 8], addr19⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [1, 8, 2, 13, 4, 11, 14, 15], addr21⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [1, 13, 14], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [1, 0, 8, 15, 5, 9, 16, 17], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [1, 8, 12], addr25⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [1, 13, 12], addr28⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [1, 14], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [1, 8, 14], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [1, 15, 14], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [1, 16, 14], addr32⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [1, 13], addr37⟩⟩
  | 42 => ⟨8, some ⟨scheme42, [1, 0, 13, 6, 9, 17], addr42⟩⟩
  | 43 => ⟨8, some ⟨scheme43, [1, 13], addr43⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0xf0070000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[2, 1, 3, 1, 2], [(7, 6), (7, 3), (0, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot4_2664


namespace Levine.ChartWalshPrice.SignedPivot4_2664

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 2664 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_2664


namespace Levine.ChartWalshPrice.SignedPivot4_2664

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 1, 3, 1, 0, 2, 1, 3, 1, 2], [(7, 6), (7, 3), (5, 4), (4, 5), (5, 4), (1, 2), (0, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot4_2664


namespace Levine.ChartWalshPrice.SignedPivot4_2664

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent1_ok : descent1.valid 2664 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_2664
