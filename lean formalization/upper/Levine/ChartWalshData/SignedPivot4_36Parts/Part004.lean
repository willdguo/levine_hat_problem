import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_36Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_36

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_36


namespace Levine.ChartWalshPrice.SignedPivot4_36

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 36 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_36


namespace Levine.ChartWalshPrice.SignedPivot4_36

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => match j with
      | 12 => 80
      | _ => 0

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => match j with
      | 4 => 82
      | 12 => 84
      | _ => 0

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => match j with
      | 12 => 86
      | _ => 0

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

def addr4 : ℕ → ℕ := fun j => match j with
      | 4 => 88
      | 12 => 90
      | _ => 0

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

def addr5 : ℕ → ℕ := fun j => match j with
      | 4 => 92
      | 12 => 94
      | _ => 0

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => match j with
      | 4 => 96
      | _ => 0

abbrev scheme7 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_73e5f17bd7aae0af

def addr7 : ℕ → ℕ := fun j => match j with
      | 12 => 98
      | _ => 0

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => match j with
      | 4 => 100
      | 12 => 102
      | _ => 0

abbrev scheme9 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0abb1d4c1a504c20

def addr9 : ℕ → ℕ := fun j => match j with
      | 4 => 104
      | 12 => 106
      | _ => 0

abbrev scheme12 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_25b6b54486d09a97

def addr12 : ℕ → ℕ := fun j => match j with
      | 4 => 108
      | 12 => 110
      | _ => 0

abbrev scheme13 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_f136ed4dba154a55

def addr13 : ℕ → ℕ := fun j => match j with
      | 4 => 112
      | 12 => 114
      | _ => 0

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

def addr16 : ℕ → ℕ := fun j => match j with
      | 120 => 2
      | 135 => 4
      | 183 => 6
      | _ => 0

abbrev scheme17 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a39c90b5ae0b293c

def addr17 : ℕ → ℕ := fun j => match j with
      | 71 => 8
      | 120 => 10
      | 135 => 12
      | _ => 0

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

def addr18 : ℕ → ℕ := fun j => match j with
      | 71 => 14
      | _ => 0

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

def addr19 : ℕ → ℕ := fun j => match j with
      | 252 => 16
      | _ => 0

abbrev scheme20 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e3c33c55f7329820

abbrev addr20 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme21 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0e4c878e0170700a

abbrev addr21 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme22 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0ca117e94f8d8a5f

abbrev addr22 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme23 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_35e142cadf29a663

def addr23 : ℕ → ℕ := fun j => match j with
      | 120 => 18
      | 135 => 20
      | _ => 0

abbrev scheme24 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a34a3bf8e3abf0bf

abbrev addr24 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme25 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f407f483a407cf4b

abbrev addr25 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme26 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_74ab85ec4769ea72

abbrev addr26 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme29 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e0dd8b5ee572a8c2

abbrev addr29 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme30 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_398f3527509ffb0c

def addr30 : ℕ → ℕ := fun j => match j with
      | 55 => 22
      | 115 => 24
      | 124 => 26
      | _ => 0

abbrev scheme31 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_868b66ce4c3315e2

def addr31 : ℕ → ℕ := fun j => match j with
      | 55 => 28
      | 78 => 30
      | 115 => 32
      | 157 => 34
      | _ => 0

abbrev scheme32 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_31d0a63780a3ccca

def addr32 : ℕ → ℕ := fun j => match j with
      | 55 => 36
      | 251 => 38
      | _ => 0

abbrev scheme33 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_883b64c796d9f3ec

def addr33 : ℕ → ℕ := fun j => match j with
      | 243 => 40
      | _ => 0

abbrev scheme34 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_637570acdb055283

def addr34 : ℕ → ℕ := fun j => match j with
      | 63 => 42
      | _ => 0

abbrev scheme35 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_881dbb44acb94192

def addr35 : ℕ → ℕ := fun j => match j with
      | 63 => 44
      | 123 => 46
      | _ => 0

abbrev scheme36 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b253186a028ec7ff

def addr36 : ℕ → ℕ := fun j => match j with
      | 67 => 48
      | 115 => 50
      | _ => 0

abbrev scheme37 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b322b982bf2eeb1a

def addr37 : ℕ → ℕ := fun j => match j with
      | 71 => 52
      | 120 => 54
      | 135 => 56
      | 183 => 58
      | _ => 0

abbrev scheme42 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e075e54caf3f06ad

def addr42 : ℕ → ℕ := fun j => match j with
      | 71 => 60
      | 183 => 62
      | _ => 0

abbrev scheme43 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f55a2996f543bf1e

def addr43 : ℕ → ℕ := fun j => match j with
      | 166 => 64
      | 207 => 66
      | _ => 0

abbrev scheme48 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_d6b992f07b5a2046

def addr48 : ℕ → ℕ := fun j => readGuide #[0x440000004c000000000000004d00000000000000480000004b000000000000004a0000004e000000000000000000000000000000000000000000000046000000000000004900000045000000000000000000000047] (j % 22)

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

abbrev scheme59 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_ea831c778923dd1d

abbrev addr59 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme60 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_92a0b87bc05db073

abbrev addr60 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme65 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_ccf3541d7555bf6b

abbrev addr65 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [12, 5, 10], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [12, 7], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [12, 5], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [12, 0], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [12, 9], addr5⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [12, 9], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [12, 9], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [12, 7], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [12, 9], addr9⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [12, 0], addr12⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [12, 7], addr13⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 12, 13, 14, 5, 15, 16, 17, 6], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [0, 12, 18, 19, 15, 20, 5, 21], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [0, 12, 22, 20, 23, 24, 19, 15, 7, 25, 26], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0, 12, 22, 23, 27, 28, 5, 25, 8], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [0, 12, 28, 5, 27, 22, 14, 9, 29], addr20⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [0, 12, 27, 22, 15, 30, 31, 23, 32, 33, 34], addr21⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [0, 12, 23, 18, 27, 30, 10, 35, 32], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [0, 12, 13, 14, 18, 36, 37, 38, 39], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [0, 12, 13, 22, 14, 39, 40, 36, 41], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [0, 12, 13, 14, 28, 9, 40], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [0, 12, 13, 28, 5, 25, 42, 43, 44, 45], addr26⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [0, 12, 22, 27, 19, 46, 39, 47, 48, 49, 50], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [0, 12, 22, 27, 14, 51, 15, 9, 5, 23, 52, 53], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [0, 12, 22, 23, 27, 24, 46, 25, 33, 11], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [0, 12, 28, 22, 54, 27, 46, 9, 42, 21, 55], addr32⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [0, 12, 56, 27, 30, 21, 57, 7, 15], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [0, 12, 58, 27, 48, 47, 59, 19, 7, 49, 60, 61, 62, 63], addr34⟩⟩
  | 35 => ⟨8, some ⟨scheme35, [0, 12, 27, 17, 54, 64, 60, 22], addr35⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [0, 12, 23, 15, 19, 38, 33, 24, 25], addr36⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [0, 12, 58, 41, 33, 7, 30, 65, 10, 27, 66, 67], addr37⟩⟩
  | 42 => ⟨8, some ⟨scheme42, [0, 12, 59, 22, 15, 18, 68, 33, 66, 69, 70], addr42⟩⟩
  | 43 => ⟨8, some ⟨scheme43, [0, 12, 64, 5, 13, 59, 22, 15, 37, 43, 18, 61, 71, 72], addr43⟩⟩
  | 48 => ⟨8, some ⟨scheme48, [7, 12, 64, 9, 28, 27, 71, 30, 15, 73, 37, 74], addr48⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0, 12], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0, 12], addr52⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [0, 12, 1], addr53⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [0, 12, 2], addr54⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [0, 2, 3], addr55⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [0, 12, 4], addr56⟩⟩
  | 57 => ⟨12, some ⟨scheme57, [0, 12], addr57⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [0, 12], addr58⟩⟩
  | 59 => ⟨12, some ⟨scheme59, [0, 13, 12], addr59⟩⟩
  | 60 => ⟨12, some ⟨scheme60, [0], addr60⟩⟩
  | 65 => ⟨12, some ⟨scheme65, [0], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x750000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[2, 3, 0, 1, 3, 1, 0, 2, 3], [(1, 3), (0, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot4_36


namespace Levine.ChartWalshPrice.SignedPivot4_36

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 36 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_36
