import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_493Parts.Part010

namespace Levine.ChartWalshPrice.SignedPivot4_493

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 493 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_493


namespace Levine.ChartWalshPrice.SignedPivot4_493

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => match j with
      | 1 => 32840
      | 5 => 32792
      | 6 => 128
      | 10 => 130
      | _ => 0

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => match j with
      | 1 => 32824
      | 2 => 144
      | 14 => 146
      | _ => 0

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => match j with
      | 10 => 160
      | _ => 0

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

def addr4 : ℕ → ℕ := fun j => match j with
      | 2 => 176
      | 3 => 32904
      | 9 => 32776
      | 10 => 192
      | _ => 0

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

def addr5 : ℕ → ℕ := fun j => match j with
      | 1 => 49160
      | 2 => 208
      | 10 => 32920
      | _ => 0

abbrev scheme9 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0abb1d4c1a504c20

def addr9 : ℕ → ℕ := fun j => match j with
      | 4 => 224
      | 7 => 32888
      | 9 => 32984
      | 10 => 240
      | _ => 0

abbrev scheme12 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_25b6b54486d09a97

def addr12 : ℕ → ℕ := fun j => readGuide #[0x805a000080c8000000000000000000008058000080ca000080a800000000] (j % 8)

abbrev scheme15 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_6ca3909b360bd5cb

def addr15 : ℕ → ℕ := fun j => readGuide #[0x8068000080ea00008028000000000000806a000080e8000080b800000000] (j % 8)

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme17 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a39c90b5ae0b293c

def addr17 : ℕ → ℕ := fun j => match j with
      | 177 => 88
      | _ => 0

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

abbrev addr18 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

def addr19 : ℕ → ℕ := fun j => match j with
      | 163 => 8
      | _ => 0

abbrev scheme20 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e3c33c55f7329820

abbrev addr20 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme23 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_35e142cadf29a663

abbrev addr23 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme24 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a34a3bf8e3abf0bf

abbrev addr24 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme25 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f407f483a407cf4b

abbrev addr25 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme29 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e0dd8b5ee572a8c2

def addr29 : ℕ → ℕ := fun j => readGuide #[0x40390000405900000010000040580000403800000000000000000000000000000000] (j % 11)

abbrev scheme30 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_398f3527509ffb0c

def addr30 : ℕ → ℕ := fun j => match j with
      | 122 => 24
      | 154 => 16392
      | 159 => 16408
      | 186 => 40
      | _ => 0

abbrev scheme37 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b322b982bf2eeb1a

def addr37 : ℕ → ℕ := fun j => readGuide #[0x407800000000000000000000000000000000000000000000407b0000000000000031000000300000002000000000000000000000000000004079000000000000407a00000000] (j % 20)

abbrev scheme42 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e075e54caf3f06ad

def addr42 : ℕ → ℕ := fun j => match j with
      | 24 => 64
      | 25 => 65
      | 107 => 16536
      | 109 => 16537
      | _ => 0

abbrev scheme44 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_65c90a218861fe5f

abbrev addr44 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme45 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a7aa897fa89a2339

def addr45 : ℕ → ℕ := fun j => match j with
      | 185 => 72
      | _ => 0

abbrev scheme48 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_d6b992f07b5a2046

def addr48 : ℕ → ℕ := fun j => readGuide #[0x40a8000000000000408a00000060000040680000000000000000000040280000005000000000000000000000000000000000000000000000408800000000000000000000000000000000000000000000003a000000000000000000000000000000700000402a0000000000000000000000000000404800000000000000000000003800000000] (j % 35)

abbrev scheme49 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_59339bc3a06abb6f

abbrev addr49 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme51 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_57010ab5a912f4fe

abbrev addr51 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme52 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_9e7e15cce42696a9

abbrev addr52 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme53 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e2857df161637798

abbrev addr53 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme55 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_b22d269109495c83

abbrev addr55 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme59 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_ea831c778923dd1d

abbrev addr59 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme60 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_92a0b87bc05db073

abbrev addr60 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme61 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_204ce0ffcee97d57

abbrev addr61 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme65 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_ccf3541d7555bf6b

abbrev addr65 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [2, 7, 8, 9, 10], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [7, 2, 10, 11, 12], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [7, 5, 13, 14], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [2, 14, 15, 12], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [2, 7, 16], addr5⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [2, 13, 14, 16], addr9⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [2, 13, 4], addr12⟩⟩
  | 15 => ⟨4, some ⟨scheme15, [7, 2, 5, 13], addr15⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [2, 7, 8, 0, 9, 10], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [2, 8, 11, 12, 13], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [2, 13, 14, 4, 15], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [2, 8, 16, 4, 13], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [2, 16, 8, 9, 0, 14], addr20⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [2, 8, 13, 5, 14, 17], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [2, 8, 13, 14, 18, 19], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [2, 16, 12, 19, 8], addr25⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [2, 5, 16, 14, 18, 20, 21, 22, 19, 6], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [2, 13, 5, 7, 8, 23, 1, 21, 24, 25, 26], addr30⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [5, 13, 8, 14, 12, 4, 21, 27], addr37⟩⟩
  | 42 => ⟨8, some ⟨scheme42, [5, 13, 21, 26, 14, 4, 19, 16], addr42⟩⟩
  | 44 => ⟨8, some ⟨scheme44, [2, 8, 5, 21, 28, 7], addr44⟩⟩
  | 45 => ⟨8, some ⟨scheme45, [2, 13, 8, 27, 29], addr45⟩⟩
  | 48 => ⟨8, some ⟨scheme48, [5, 2, 8, 13, 19, 30, 9], addr48⟩⟩
  | 49 => ⟨8, some ⟨scheme49, [2, 13, 7, 31, 19], addr49⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0], addr52⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [0, 1, 7, 2], addr53⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [2], addr55⟩⟩
  | 59 => ⟨12, some ⟨scheme59, [2, 8, 9, 3], addr59⟩⟩
  | 60 => ⟨12, some ⟨scheme60, [2], addr60⟩⟩
  | 61 => ⟨12, some ⟨scheme61, [0], addr61⟩⟩
  | 65 => ⟨12, some ⟨scheme65, [2], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x100090000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[2, 3, 0, 1, 2, 3, 1, 2, 3, 1, 0, 3], [(7, 5), (7, 3), (7, 2), (6, 5), (1, 3), (1, 2), (0, 3), (0, 2)]⟩

end Levine.ChartWalshPrice.SignedPivot4_493


namespace Levine.ChartWalshPrice.SignedPivot4_493

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 493 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_493


namespace Levine.ChartWalshPrice.SignedPivot4_493

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 3, 1, 0, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 3, 0, 1, 3], [(7, 5), (7, 3), (7, 2), (6, 5), (3, 2), (2, 3), (2, 1), (2, 0), (3, 2), (1, 3), (1, 2), (0, 3), (0, 2)]⟩

end Levine.ChartWalshPrice.SignedPivot4_493
