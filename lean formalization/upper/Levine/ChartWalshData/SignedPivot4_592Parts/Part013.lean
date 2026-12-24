import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_592Parts.Part012

namespace Levine.ChartWalshPrice.SignedPivot4_592

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => match j with
      | 2 => 8
      | _ => 0

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => match j with
      | 4 => 16
      | _ => 0

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

abbrev addr3 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

abbrev addr4 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

abbrev addr5 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => match j with
      | 2 => 24596
      | 4 => 24597
      | _ => 0

abbrev scheme7 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_73e5f17bd7aae0af

def addr7 : ℕ → ℕ := fun j => match j with
      | 4 => 32772
      | _ => 0

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => match j with
      | 2 => 24588
      | 4 => 24589
      | _ => 0

abbrev scheme11 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_8405f811101fee93

def addr11 : ℕ → ℕ := fun j => match j with
      | 2 => 24
      | 4 => 25
      | 6 => 24580
      | _ => 0

abbrev scheme13 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_f136ed4dba154a55

def addr13 : ℕ → ℕ := fun j => match j with
      | 2 => 24604
      | 4 => 24605
      | _ => 0

abbrev scheme14 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_203625f9b8f1155a

abbrev addr14 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme17 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a39c90b5ae0b293c

abbrev addr17 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

def addr18 : ℕ → ℕ := fun j => match j with
      | 82 => 108
      | 87 => 12
      | 223 => 4
      | _ => 0

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

def addr19 : ℕ → ℕ := fun j => match j with
      | 55 => 20
      | 87 => 21
      | _ => 0

abbrev scheme20 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e3c33c55f7329820

abbrev addr20 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme21 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0e4c878e0170700a

abbrev addr21 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme22 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0ca117e94f8d8a5f

def addr22 : ℕ → ℕ := fun j => match j with
      | 115 => 140
      | _ => 0

abbrev scheme23 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_35e142cadf29a663

def addr23 : ℕ → ℕ := fun j => match j with
      | 155 => 8196
      | 253 => 16404
      | _ => 0

abbrev scheme24 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a34a3bf8e3abf0bf

def addr24 : ℕ → ℕ := fun j => match j with
      | 71 => 100
      | 79 => 76
      | _ => 0

abbrev scheme26 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_74ab85ec4769ea72

def addr26 : ℕ → ℕ := fun j => match j with
      | 39 => 60
      | 71 => 61
      | _ => 0

abbrev scheme27 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a128111b2dc637fd

def addr27 : ℕ → ℕ := fun j => match j with
      | 37 => 44
      | 39 => 52
      | _ => 0

abbrev scheme28 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f24af0217d1636eb

abbrev addr28 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme33 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_883b64c796d9f3ec

abbrev addr33 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme34 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_637570acdb055283

def addr34 : ℕ → ℕ := fun j => match j with
      | 43 => 8204
      | 45 => 16388
      | 155 => 132
      | _ => 0

abbrev scheme36 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b253186a028ec7ff

def addr36 : ℕ → ℕ := fun j => match j with
      | 178 => 28
      | 212 => 29
      | _ => 0

abbrev scheme37 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b322b982bf2eeb1a

def addr37 : ℕ → ℕ := fun j => match j with
      | 253 => 116
      | _ => 0

abbrev scheme38 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_ff904a991bca8209

def addr38 : ℕ → ℕ := fun j => readGuide #[0x400d000000000000400c0000000000000000000000250000004500000024000000000000000000000044] (j % 13)

abbrev scheme39 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_dde25466afecee27

def addr39 : ℕ → ℕ := fun j => match j with
      | 37 => 84
      | 41 => 92
      | 52 => 85
      | 148 => 93
      | _ => 0

abbrev scheme40 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_139f402765a2ec50

abbrev addr40 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme41 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_eb14a9ed75c0252c

abbrev addr41 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme42 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e075e54caf3f06ad

def addr42 : ℕ → ℕ := fun j => match j with
      | 79 => 124
      | 242 => 125
      | _ => 0

abbrev scheme43 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f55a2996f543bf1e

abbrev addr43 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme50 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7d424a298d87e5aa

abbrev addr50 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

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
  | 1 => ⟨4, some ⟨scheme1, [32, 5, 33, 34, 35, 36], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [32, 5, 13, 37, 38, 39], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [32, 5, 35, 40, 41], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [32, 5, 33, 34, 31, 42, 43], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [32, 12, 15, 44, 45, 46], addr5⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [32, 5, 31, 47, 48], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [32, 5, 49, 50], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [32, 5, 51, 52, 53], addr8⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [32, 3, 40, 38, 54], addr11⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [32, 20, 23, 44, 52, 55], addr13⟩⟩
  | 14 => ⟨4, some ⟨scheme14, [32, 20, 35, 41, 56, 57, 58], addr14⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [5, 32, 33, 34, 35, 36, 37, 38, 2, 13, 39], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [5, 32, 33, 2, 40, 41, 42, 12, 38], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [5, 32, 33, 12, 43, 8, 44, 45, 34, 37, 42, 46], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [5, 32, 44, 47, 33, 13, 48, 49, 50], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [5, 32, 47, 44, 12, 33, 14], addr20⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [5, 32, 51, 40, 52, 13, 53, 44, 35, 43, 15, 16, 54], addr21⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [5, 32, 52, 48, 2, 34, 44, 40, 3, 41, 45, 17], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [5, 32, 37, 44, 39, 34, 55, 41, 18, 56], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [5, 32, 44, 33, 36, 57, 16, 17, 42, 58, 59, 60, 61], addr24⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [5, 32, 33, 47, 44, 62, 43, 19], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [5, 32, 44, 34, 13, 37, 63, 3, 53, 64], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [17, 33, 32, 44, 0, 35, 42], addr28⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [5, 32, 33, 44, 62, 6, 56, 65, 16, 43, 40, 20, 21, 22, 66, 67, 68], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [17, 32, 37, 52, 62, 23, 44, 69, 12, 39, 55], addr34⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [5, 32, 44, 67, 34, 8, 70, 24, 71, 23, 47, 49, 25], addr36⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [17, 32, 33, 36, 52, 37, 23, 72, 34, 39, 55, 69, 26, 73, 74], addr37⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [5, 32, 33, 44, 19, 49, 23, 47, 27, 28], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [5, 32, 70, 37, 75, 18, 0, 29, 30], addr39⟩⟩
  | 40 => ⟨8, some ⟨scheme40, [17, 32, 33, 49, 12, 15], addr40⟩⟩
  | 41 => ⟨8, some ⟨scheme41, [5, 32, 33, 44, 47, 18, 50, 40], addr41⟩⟩
  | 42 => ⟨8, some ⟨scheme42, [5, 32, 33, 13, 76, 77, 78, 79, 34, 80], addr42⟩⟩
  | 43 => ⟨8, some ⟨scheme43, [5, 32, 33, 23, 20, 81, 26, 67, 69, 82], addr43⟩⟩
  | 50 => ⟨8, some ⟨scheme50, [5, 33, 32, 35], addr50⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0, 32, 33, 1, 2, 34, 35], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [2, 3], addr52⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [2, 36, 4, 5, 37, 6, 38, 7], addr53⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [3], addr54⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [3], addr55⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [0, 36, 2, 8, 9], addr56⟩⟩
  | 57 => ⟨12, some ⟨scheme57, [3], addr57⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [2, 6, 36, 5, 32, 10, 39, 11], addr58⟩⟩
  | 63 => ⟨12, some ⟨scheme63, [3], addr63⟩⟩
  | 64 => ⟨12, some ⟨scheme64, [5, 33, 36, 0, 32, 12], addr64⟩⟩
  | 65 => ⟨12, some ⟨scheme65, [3], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x20]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 0], [(6, 5), (5, 6), (6, 5), (3, 2), (3, 1), (3, 0), (2, 1), (1, 2), (1, 0), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot4_592

namespace Levine.ChartWalshPrice.SignedPivot4_592

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 592 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_592
