import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_395Parts.Part011

namespace Levine.ChartWalshPrice.SignedPivot4_395

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => match j with
      | 2 => 72
      | 4 => 80
      | 8 => 16388
      | 10 => 88
      | _ => 0

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => match j with
      | 2 => 96
      | 8 => 104
      | 10 => 112
      | _ => 0

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => match j with
      | 2 => 120
      | 6 => 128
      | 10 => 136
      | _ => 0

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

def addr4 : ℕ → ℕ := fun j => match j with
      | 2 => 144
      | 8 => 152
      | 10 => 160
      | _ => 0

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

def addr5 : ℕ → ℕ := fun j => match j with
      | 6 => 168
      | 10 => 176
      | _ => 0

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => match j with
      | 6 => 184
      | 8 => 192
      | 10 => 200
      | _ => 0

abbrev scheme7 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_73e5f17bd7aae0af

def addr7 : ℕ → ℕ := fun j => match j with
      | 0 => 208
      | 2 => 216
      | 8 => 16396
      | 10 => 224
      | _ => 0

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => readGuide #[0xf000000100000000e8000000f800000108] (j % 5)

abbrev scheme11 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_8405f811101fee93

def addr11 : ℕ → ℕ := fun j => match j with
      | 2 => 272
      | 6 => 280
      | 10 => 288
      | _ => 0

abbrev scheme13 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_f136ed4dba154a55

def addr13 : ℕ → ℕ := fun j => match j with
      | 2 => 296
      | 6 => 304
      | 10 => 312
      | _ => 0

abbrev scheme14 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_203625f9b8f1155a

def addr14 : ℕ → ℕ := fun j => readGuide #[0x14800000158000001400000015000000160] (j % 5)

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

def addr16 : ℕ → ℕ := fun j => match j with
      | 24 => 28
      | 248 => 12
      | _ => 0

abbrev scheme17 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a39c90b5ae0b293c

def addr17 : ℕ → ℕ := fun j => match j with
      | 216 => 8196
      | _ => 0

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

def addr18 : ℕ → ℕ := fun j => match j with
      | 41 => 8
      | 44 => 16
      | _ => 0

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme20 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e3c33c55f7329820

def addr20 : ℕ → ℕ := fun j => match j with
      | 247 => 52
      | _ => 0

abbrev scheme21 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0e4c878e0170700a

def addr21 : ℕ → ℕ := fun j => match j with
      | 87 => 24
      | 93 => 8204
      | 145 => 76
      | _ => 0

abbrev scheme22 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0ca117e94f8d8a5f

abbrev addr22 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme23 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_35e142cadf29a663

abbrev addr23 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme24 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a34a3bf8e3abf0bf

def addr24 : ℕ → ℕ := fun j => match j with
      | 155 => 32
      | _ => 0

abbrev scheme26 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_74ab85ec4769ea72

abbrev addr26 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme27 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a128111b2dc637fd

def addr27 : ℕ → ℕ := fun j => match j with
      | 33 => 40
      | 129 => 44
      | _ => 0

abbrev scheme28 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f24af0217d1636eb

abbrev addr28 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme33 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_883b64c796d9f3ec

abbrev addr33 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme34 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_637570acdb055283

def addr34 : ℕ → ℕ := fun j => match j with
      | 143 => 60
      | _ => 0

abbrev scheme36 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b253186a028ec7ff

abbrev addr36 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme37 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b322b982bf2eeb1a

def addr37 : ℕ → ℕ := fun j => match j with
      | 24 => 68
      | _ => 0

abbrev scheme38 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_ff904a991bca8209

abbrev addr38 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme39 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_dde25466afecee27

def addr39 : ℕ → ℕ := fun j => readGuide #[0x14000000150000000000000031000000000000000000000000000000000000003000000000000000000000000500000004] (j % 13)

abbrev scheme40 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_139f402765a2ec50

def addr40 : ℕ → ℕ := fun j => match j with
      | 37 => 56
      | 43 => 64
      | 82 => 57
      | 178 => 65
      | _ => 0

abbrev scheme41 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_eb14a9ed75c0252c

abbrev addr41 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme42 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e075e54caf3f06ad

abbrev addr42 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme43 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f55a2996f543bf1e

abbrev addr43 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme50 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7d424a298d87e5aa

def addr50 : ℕ → ℕ := fun j => match j with
      | 120 => 36
      | 127 => 37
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

abbrev scheme57 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_c8f2169fc2d0ad55

abbrev addr57 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme58 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_bc707a7627ca46a9

abbrev addr58 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme63 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e21cc90f1cb3b15c

abbrev addr63 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme64 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_dbde4308a1e176d1

abbrev addr64 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme65 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_ccf3541d7555bf6b

abbrev addr65 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [48, 1, 49], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [48, 1, 50, 51], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [48, 2], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [48, 1, 49, 51], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [48, 25], addr5⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [48, 47], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [48, 1, 51], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [48, 1], addr8⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [48, 15], addr11⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [48, 0], addr13⟩⟩
  | 14 => ⟨4, some ⟨scheme14, [48, 3], addr14⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 48, 49, 50, 51, 52, 53, 54, 4, 55, 56, 57, 58, 59], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [48, 0, 58, 49, 60, 52, 61, 62, 63, 64], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [48, 0, 60, 49, 51, 65, 66, 67], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0, 48, 58, 21, 53, 68, 25], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [48, 0, 49, 69, 58, 70, 63, 26, 22, 62, 27, 28, 29, 71, 72, 73], addr20⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [48, 0, 73, 60, 49, 30, 51, 58, 66, 31, 74, 75, 76], addr21⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [48, 0, 58, 49, 77, 78, 63, 79, 1, 80, 81, 82], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [48, 0, 69, 73, 61, 32, 50, 52, 33, 21, 78, 60, 58, 82, 63, 34, 83], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [48, 0, 69, 51, 61, 60, 73, 35, 84, 4, 65, 58, 68, 36, 37, 85], addr24⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [48, 35, 49, 69, 38, 61, 77, 58], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [48, 0, 60, 51, 78, 39, 65, 33, 4, 50, 57, 76, 85, 40], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [48, 0, 49, 69, 32, 52, 19, 65, 41, 61, 77, 58, 63, 86, 87], addr28⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [48, 35, 49, 88, 15, 61, 60, 89], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [48, 0, 60, 78, 56, 63, 42, 62, 69, 43, 90], addr34⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [0, 48, 60, 73, 15, 65, 88], addr36⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [48, 0, 49, 91, 52, 60, 92, 32, 61, 55, 56, 93], addr37⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [48, 0, 68, 14, 60, 61, 94, 35, 86, 89, 95], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [48, 0, 14, 78, 60, 68, 70, 44, 1, 63, 96, 39, 43, 97, 98, 99], addr39⟩⟩
  | 40 => ⟨8, some ⟨scheme40, [48, 0, 69, 14, 60, 78, 68, 36, 100, 101, 42, 102, 103, 104, 105, 106], addr40⟩⟩
  | 41 => ⟨8, some ⟨scheme41, [48, 0, 14, 60, 103, 15, 25, 65, 68, 97, 104], addr41⟩⟩
  | 42 => ⟨8, some ⟨scheme42, [48, 0, 60, 14, 107, 51, 103, 91, 108, 1, 65, 99, 109], addr42⟩⟩
  | 43 => ⟨8, some ⟨scheme43, [48, 0, 78, 14, 68, 15, 70, 5, 21, 89], addr43⟩⟩
  | 50 => ⟨8, some ⟨scheme50, [48, 0, 3, 60, 52, 50, 103, 89, 45, 46, 61, 86, 99, 68], addr50⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0, 48, 49, 50, 51, 1, 52, 53, 54, 2, 55, 56, 57], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0, 48, 51, 50, 52, 54, 58, 59, 3, 4], addr52⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [0, 57, 59, 60, 52, 50, 61, 48, 3], addr53⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [0, 48, 61, 50, 53, 1, 62, 63, 64, 5], addr54⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [0, 50, 3, 48, 57, 1, 64, 65, 53, 52, 6, 66, 7, 67, 55, 68], addr55⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [0, 64, 3, 50, 52, 61, 8, 53, 66, 59, 65, 56, 49, 6, 9, 10, 11, 12], addr56⟩⟩
  | 57 => ⟨12, some ⟨scheme57, [0, 57, 9, 60, 67, 52, 1, 64, 50, 13, 69], addr57⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [0, 48, 14, 50, 52, 15, 2, 57, 70, 16], addr58⟩⟩
  | 63 => ⟨12, some ⟨scheme63, [0, 48, 14, 62, 60, 52, 1, 71, 50, 54, 17, 3, 70, 18], addr63⟩⟩
  | 64 => ⟨12, some ⟨scheme64, [0, 48, 16, 57, 50, 8, 1, 51, 19, 52, 65], addr64⟩⟩
  | 65 => ⟨12, some ⟨scheme65, [0, 48, 16, 20, 62, 50, 57, 61, 71, 1, 52, 21, 22, 23, 24], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x1690000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 0], [(3, 2), (3, 1), (3, 0), (2, 1), (1, 2), (1, 0), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot4_395

namespace Levine.ChartWalshPrice.SignedPivot4_395

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 395 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_395
