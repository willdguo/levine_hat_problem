import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_561Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_561

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_561


namespace Levine.ChartWalshPrice.SignedPivot4_561

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 561 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_561


namespace Levine.ChartWalshPrice.SignedPivot4_561

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => match j with
      | 2 => 56
      | 4 => 58
      | 6 => 60
      | 8 => 62
      | _ => 0

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => match j with
      | 2 => 64
      | 4 => 66
      | 6 => 68
      | 8 => 70
      | _ => 0

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => match j with
      | 2 => 72
      | 4 => 74
      | 6 => 75
      | _ => 0

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

def addr4 : ℕ → ℕ := fun j => match j with
      | 2 => 76
      | 4 => 78
      | 6 => 79
      | 8 => 80
      | _ => 0

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

def addr5 : ℕ → ℕ := fun j => match j with
      | 2 => 82
      | 4 => 84
      | _ => 0

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => match j with
      | 2 => 86
      | 4 => 88
      | 6 => 90
      | 8 => 92
      | _ => 0

abbrev scheme7 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_73e5f17bd7aae0af

def addr7 : ℕ → ℕ := fun j => match j with
      | 4 => 94
      | 6 => 95
      | 8 => 96
      | _ => 0

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => match j with
      | 2 => 98
      | 4 => 100
      | 6 => 101
      | 8 => 102
      | _ => 0

abbrev scheme11 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_8405f811101fee93

def addr11 : ℕ → ℕ := fun j => match j with
      | 2 => 104
      | 4 => 106
      | 6 => 107
      | _ => 0

abbrev scheme12 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_25b6b54486d09a97

def addr12 : ℕ → ℕ := fun j => match j with
      | 2 => 108
      | 4 => 110
      | 6 => 111
      | _ => 0

abbrev scheme15 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_6ca3909b360bd5cb

def addr15 : ℕ → ℕ := fun j => match j with
      | 2 => 112
      | 4 => 114
      | 6 => 115
      | 8 => 116
      | _ => 0

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

def addr16 : ℕ → ℕ := fun j => match j with
      | 129 => 2
      | 133 => 4
      | _ => 0

abbrev scheme17 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a39c90b5ae0b293c

def addr17 : ℕ → ℕ := fun j => match j with
      | 56 => 6
      | 133 => 8
      | _ => 0

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

def addr18 : ℕ → ℕ := fun j => match j with
      | 56 => 10
      | 59 => 12
      | 143 => 14
      | 248 => 16
      | _ => 0

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme20 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e3c33c55f7329820

abbrev addr20 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme21 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0e4c878e0170700a

abbrev addr21 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme22 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0ca117e94f8d8a5f

def addr22 : ℕ → ℕ := fun j => match j with
      | 120 => 18
      | 133 => 20
      | _ => 0

abbrev scheme23 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_35e142cadf29a663

def addr23 : ℕ → ℕ := fun j => match j with
      | 133 => 22
      | _ => 0

abbrev scheme24 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a34a3bf8e3abf0bf

def addr24 : ℕ → ℕ := fun j => match j with
      | 141 => 24
      | 216 => 26
      | _ => 0

abbrev scheme26 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_74ab85ec4769ea72

abbrev addr26 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme27 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a128111b2dc637fd

abbrev addr27 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme28 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f24af0217d1636eb

def addr28 : ℕ → ℕ := fun j => match j with
      | 88 => 28
      | 133 => 30
      | _ => 0

abbrev scheme29 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e0dd8b5ee572a8c2

def addr29 : ℕ → ℕ := fun j => match j with
      | 131 => 32
      | _ => 0

abbrev scheme30 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_398f3527509ffb0c

abbrev addr30 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme31 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_868b66ce4c3315e2

def addr31 : ℕ → ℕ := fun j => match j with
      | 88 => 34
      | _ => 0

abbrev scheme32 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_31d0a63780a3ccca

abbrev addr32 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme37 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b322b982bf2eeb1a

def addr37 : ℕ → ℕ := fun j => match j with
      | 213 => 36
      | _ => 0

abbrev scheme42 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e075e54caf3f06ad

abbrev addr42 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme44 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_65c90a218861fe5f

def addr44 : ℕ → ℕ := fun j => match j with
      | 139 => 38
      | _ => 0

abbrev scheme45 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a7aa897fa89a2339

def addr45 : ℕ → ℕ := fun j => match j with
      | 184 => 40
      | 247 => 42
      | _ => 0

abbrev scheme47 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_9953afa94d668d96

def addr47 : ℕ → ℕ := fun j => match j with
      | 179 => 44
      | 184 => 46
      | _ => 0

abbrev scheme48 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_d6b992f07b5a2046

abbrev addr48 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme49 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_59339bc3a06abb6f

def addr49 : ℕ → ℕ := fun j => match j with
      | 120 => 48
      | 127 => 50
      | 139 => 52
      | 184 => 54
      | _ => 0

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

abbrev scheme59 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_ea831c778923dd1d

abbrev addr59 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme60 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_92a0b87bc05db073

abbrev addr60 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme61 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_204ce0ffcee97d57

abbrev addr61 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme62 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e665ce405d1e3da5

abbrev addr62 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme65 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_ccf3541d7555bf6b

abbrev addr65 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [10, 2], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [10, 2], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [10, 2], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [10, 2], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [10, 2], addr5⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [10, 2], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [10, 2], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [10, 2], addr8⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [10, 2], addr11⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [10, 2], addr12⟩⟩
  | 15 => ⟨4, some ⟨scheme15, [10, 2], addr15⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [10, 7, 11, 2], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [10, 6, 11, 3, 12, 13, 14], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [10, 2, 14, 7, 12, 11, 15, 16], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [10, 2, 11, 12, 13], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [10, 2, 14, 1, 17], addr20⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [10, 2, 14, 8, 0, 16], addr21⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [10, 2, 13, 8, 18], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [10, 7, 18, 2, 12, 11], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [10, 2, 14, 18], addr24⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [10, 2, 14, 3, 16], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [10, 7, 19, 2], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [10, 7, 13, 18, 2], addr28⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [10, 3, 14, 8, 19, 17], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [10, 6, 7], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [10, 2, 18, 20, 8, 21], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [10, 1, 8, 13, 18], addr32⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [10, 7, 13, 21, 18], addr37⟩⟩
  | 42 => ⟨8, some ⟨scheme42, [10, 2, 14, 0, 18], addr42⟩⟩
  | 44 => ⟨8, some ⟨scheme44, [10, 2, 19, 11, 12, 8], addr44⟩⟩
  | 45 => ⟨8, some ⟨scheme45, [10, 1, 2, 12, 22, 18], addr45⟩⟩
  | 47 => ⟨8, some ⟨scheme47, [10, 13, 16, 9, 17, 1], addr47⟩⟩
  | 48 => ⟨8, some ⟨scheme48, [10, 2, 16, 13], addr48⟩⟩
  | 49 => ⟨8, some ⟨scheme49, [10, 2, 16, 19, 18, 23], addr49⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0, 10, 1, 2, 3, 11, 12], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [10, 2, 1, 13, 4, 5, 14], addr52⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [10, 2, 1, 4, 15], addr53⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [0, 10, 4, 2, 1, 16], addr54⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [3, 2, 10, 1, 0], addr55⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [3, 10, 2, 13, 0], addr56⟩⟩
  | 59 => ⟨12, some ⟨scheme59, [2, 10, 3, 1, 17, 18], addr59⟩⟩
  | 60 => ⟨12, some ⟨scheme60, [1, 10, 13, 2, 6], addr60⟩⟩
  | 61 => ⟨12, some ⟨scheme61, [1, 0, 10, 13, 2, 18], addr61⟩⟩
  | 62 => ⟨12, some ⟨scheme62, [6, 10, 2, 1, 13, 7], addr62⟩⟩
  | 65 => ⟨12, some ⟨scheme65, [0, 2, 10, 1, 5, 13, 7], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x770000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[2, 3, 1, 0, 2, 3, 0, 1, 0, 2, 3, 0, 1, 3], [(5, 6), (3, 1), (3, 0), (2, 1), (2, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot4_561


namespace Levine.ChartWalshPrice.SignedPivot4_561

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 561 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_561
