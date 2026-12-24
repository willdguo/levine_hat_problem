import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_3250Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot4_3250

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 3250 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_3250


namespace Levine.ChartWalshPrice.SignedPivot4_3250

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => match j with
      | 1 => 4
      | 9 => 5
      | 10 => 8
      | _ => 0

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => readGuide #[0x20000000000000000000002024000000180000001000000028] (j % 10)

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => match j with
      | 1 => 8212
      | 2 => 48
      | 10 => 56
      | 13 => 8220
      | _ => 0

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => readGuide #[0x50000000000000004900000048000000410000004000000000] (j % 7)

abbrev scheme7 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_73e5f17bd7aae0af

def addr7 : ℕ → ℕ := fun j => readGuide #[0x600000000000000059000000580000200d0000200c00000000] (j % 7)

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => match j with
      | 1 => 104
      | 3 => 8196
      | 13 => 112
      | _ => 0

abbrev scheme10 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1041d7e6ae7d474a

def addr10 : ℕ → ℕ := fun j => match j with
      | 1 => 120
      | 5 => 128
      | 9 => 121
      | 13 => 129
      | _ => 0

abbrev scheme12 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_25b6b54486d09a97

def addr12 : ℕ → ℕ := fun j => match j with
      | 1 => 136
      | 9 => 137
      | 12 => 144
      | 13 => 152
      | _ => 0

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

abbrev addr18 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme20 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e3c33c55f7329820

abbrev addr20 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme22 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0ca117e94f8d8a5f

abbrev addr22 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme23 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_35e142cadf29a663

abbrev addr23 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme24 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a34a3bf8e3abf0bf

abbrev addr24 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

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

abbrev scheme38 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_ff904a991bca8209

abbrev addr38 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme39 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_dde25466afecee27

abbrev addr39 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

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

abbrev scheme58 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_bc707a7627ca46a9

abbrev addr58 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme63 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e21cc90f1cb3b15c

abbrev addr63 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [4, 1, 5, 0, 6, 7, 8, 9], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [6, 1, 10, 11], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [3, 6, 12], addr3⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [1, 4, 8, 13, 14], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [1, 4, 13, 8, 14], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [1, 4, 13, 6, 10], addr8⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [1, 6, 15, 5, 16], addr10⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [1, 6, 5, 17, 18], addr12⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [1, 4, 5, 2], addr16⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [1, 4, 6, 3], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [1, 4, 6], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [1, 4, 6], addr20⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [1, 4, 0, 6, 7], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [1, 0, 7, 6], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [1, 4, 6], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [1, 4, 6], addr25⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [1, 4, 0, 6, 5], addr28⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [1, 4, 8], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [1, 4, 8], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [1, 4, 6, 8], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [1, 4, 6, 8], addr32⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [1, 4, 0, 9, 8], addr37⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [1, 4, 6, 5], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [1, 4, 9], addr39⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0, 1], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [1, 0], addr52⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [0, 1], addr53⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [1, 0], addr54⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [1], addr55⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [1], addr56⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [1], addr58⟩⟩
  | 63 => ⟨12, some ⟨scheme63, [1, 0], addr63⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x40050000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[2, 1, 3, 1, 2], [(0, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot4_3250


namespace Levine.ChartWalshPrice.SignedPivot4_3250

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 3250 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_3250


namespace Levine.ChartWalshPrice.SignedPivot4_3250

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 1, 2, 1, 3, 0, 1, 0, 2, 3, 0, 1, 0, 3, 1, 2], [(7, 4), (2, 1), (1, 3), (1, 2), (2, 1), (0, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot4_3250
