import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_1019Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot4_1019

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 1019) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_1019


namespace Levine.ChartWalshPrice.SignedPivot4_1019

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_1019


namespace Levine.ChartWalshPrice.SignedPivot4_1019

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 1019 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_1019


namespace Levine.ChartWalshPrice.SignedPivot4_1019

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => match j with
      | 1 => 16520
      | 7 => 16
      | 9 => 16408
      | 14 => 32
      | _ => 0

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => match j with
      | 3 => 16456
      | 5 => 16458
      | 11 => 16459
      | 13 => 16457
      | _ => 0

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => match j with
      | 6 => 48
      | 9 => 64
      | 15 => 80
      | _ => 0

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

def addr4 : ℕ → ℕ := fun j => readGuide #[0x40b8000000800000000000000000000000700000000000000000000000600000000000000000000040d800000000000040c800000090] (j % 14)

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

def addr5 : ℕ → ℕ := fun j => match j with
      | 3 => 160
      | 9 => 16488
      | 13 => 16552
      | _ => 0

abbrev scheme12 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_25b6b54486d09a97

def addr12 : ℕ → ℕ := fun j => readGuide #[0x40590000405a0000405b000040580000000000000000000000b0] (j % 7)

abbrev scheme13 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_f136ed4dba154a55

def addr13 : ℕ → ℕ := fun j => match j with
      | 15 => 32776
      | _ => 0

abbrev scheme14 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_203625f9b8f1155a

def addr14 : ℕ → ℕ := fun j => readGuide #[0x4029000000000000402b00000000000040080000000000000000000000d00000402a000000000000402800000000000000c000004078] (j % 14)

abbrev scheme15 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_6ca3909b360bd5cb

def addr15 : ℕ → ℕ := fun j => match j with
      | 1 => 224
      | 7 => 16536
      | 9 => 16440
      | _ => 0

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme17 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a39c90b5ae0b293c

abbrev addr17 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

abbrev addr18 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme21 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0e4c878e0170700a

abbrev addr21 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme29 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e0dd8b5ee572a8c2

abbrev addr29 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme30 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_398f3527509ffb0c

abbrev addr30 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme33 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_883b64c796d9f3ec

abbrev addr33 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme37 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b322b982bf2eeb1a

abbrev addr37 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme38 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_ff904a991bca8209

def addr38 : ℕ → ℕ := fun j => match j with
      | 31 => 8
      | 241 => 9
      | _ => 0

abbrev scheme39 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_dde25466afecee27

abbrev addr39 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme42 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e075e54caf3f06ad

abbrev addr42 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme43 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f55a2996f543bf1e

abbrev addr43 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme44 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_65c90a218861fe5f

abbrev addr44 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme48 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_d6b992f07b5a2046

abbrev addr48 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme49 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_59339bc3a06abb6f

abbrev addr49 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme50 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7d424a298d87e5aa

def addr50 : ℕ → ℕ := fun j => match j with
      | 225 => 24
      | _ => 0

abbrev scheme51 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_57010ab5a912f4fe

abbrev addr51 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme53 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e2857df161637798

abbrev addr53 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme55 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_b22d269109495c83

abbrev addr55 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme56 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e5dc0571836b89b2

abbrev addr56 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme57 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_c8f2169fc2d0ad55

abbrev addr57 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme59 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_ea831c778923dd1d

abbrev addr59 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme61 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_204ce0ffcee97d57

abbrev addr61 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme63 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e21cc90f1cb3b15c

abbrev addr63 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme65 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_ccf3541d7555bf6b

abbrev addr65 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [0, 2, 3], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [0, 2, 4, 5], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [0, 2, 3], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [0, 4, 6, 7], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [0, 5, 8], addr5⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [0, 4, 9], addr12⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [0, 5, 8, 4, 10], addr13⟩⟩
  | 14 => ⟨4, some ⟨scheme14, [0, 4, 1], addr14⟩⟩
  | 15 => ⟨4, some ⟨scheme15, [0, 5, 8, 4], addr15⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 2, 3, 4], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [0, 2, 5, 6, 7], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [0, 2, 6], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0, 2, 8], addr19⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [0, 6, 9], addr21⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [0, 6, 8, 4], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [0, 6, 4, 8], addr30⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [0, 2, 6], addr33⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [0, 2, 8, 10, 7], addr37⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [0, 6, 1, 8, 11], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [0, 2, 1, 8, 6, 9], addr39⟩⟩
  | 42 => ⟨8, some ⟨scheme42, [0, 2, 1, 12], addr42⟩⟩
  | 43 => ⟨8, some ⟨scheme43, [0, 6, 1, 8], addr43⟩⟩
  | 44 => ⟨8, some ⟨scheme44, [0, 6, 8, 13], addr44⟩⟩
  | 48 => ⟨8, some ⟨scheme48, [0, 2, 8, 11], addr48⟩⟩
  | 49 => ⟨8, some ⟨scheme49, [0, 11, 10], addr49⟩⟩
  | 50 => ⟨8, some ⟨scheme50, [0, 2, 1, 8, 13, 14, 11, 15], addr50⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0], addr51⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [0], addr53⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [0, 1], addr55⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [0, 1], addr56⟩⟩
  | 57 => ⟨12, some ⟨scheme57, [0, 1], addr57⟩⟩
  | 59 => ⟨12, some ⟨scheme59, [0], addr59⟩⟩
  | 61 => ⟨12, some ⟨scheme61, [0], addr61⟩⟩
  | 63 => ⟨12, some ⟨scheme63, [0, 1], addr63⟩⟩
  | 65 => ⟨12, some ⟨scheme65, [0, 1], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0xc0090000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[2], [(6, 5), (5, 6), (6, 5), (3, 2), (2, 3), (3, 2)]⟩

end Levine.ChartWalshPrice.SignedPivot4_1019
