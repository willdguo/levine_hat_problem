import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_158Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot4_158

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => match j with
      | 4 => 42
      | 8 => 44
      | 12 => 46
      | _ => 0

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => match j with
      | 4 => 48
      | 12 => 50
      | _ => 0

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => match j with
      | 4 => 52
      | 12 => 53
      | _ => 0

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

def addr4 : ℕ → ℕ := fun j => match j with
      | 4 => 54
      | 8 => 56
      | 12 => 58
      | _ => 0

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

def addr5 : ℕ → ℕ := fun j => match j with
      | 4 => 60
      | 12 => 61
      | _ => 0

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => match j with
      | 0 => 62
      | 4 => 64
      | 12 => 65
      | _ => 0

abbrev scheme7 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_73e5f17bd7aae0af

def addr7 : ℕ → ℕ := fun j => match j with
      | 12 => 66
      | _ => 0

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => match j with
      | 4 => 68
      | 12 => 69
      | _ => 0

abbrev scheme11 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_8405f811101fee93

def addr11 : ℕ → ℕ := fun j => match j with
      | 4 => 70
      | 12 => 71
      | _ => 0

abbrev scheme13 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_f136ed4dba154a55

def addr13 : ℕ → ℕ := fun j => match j with
      | 4 => 72
      | 8 => 74
      | 12 => 73
      | _ => 0

abbrev scheme14 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_203625f9b8f1155a

def addr14 : ℕ → ℕ := fun j => match j with
      | 0 => 76
      | 4 => 78
      | 12 => 79
      | _ => 0

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme17 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a39c90b5ae0b293c

def addr17 : ℕ → ℕ := fun j => match j with
      | 135 => 2
      | _ => 0

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

abbrev addr18 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme20 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e3c33c55f7329820

abbrev addr20 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme21 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0e4c878e0170700a

abbrev addr21 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme22 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0ca117e94f8d8a5f

abbrev addr22 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme23 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_35e142cadf29a663

abbrev addr23 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme24 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a34a3bf8e3abf0bf

def addr24 : ℕ → ℕ := fun j => match j with
      | 51 => 4
      | _ => 0

abbrev scheme26 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_74ab85ec4769ea72

def addr26 : ℕ → ℕ := fun j => match j with
      | 38 => 6
      | 46 => 7
      | _ => 0

abbrev scheme27 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a128111b2dc637fd

abbrev addr27 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme28 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f24af0217d1636eb

def addr28 : ℕ → ℕ := fun j => readGuide #[0x120000000c0000000a00000000000000100000000e00000008] (j % 7)

abbrev scheme33 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_883b64c796d9f3ec

abbrev addr33 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme34 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_637570acdb055283

abbrev addr34 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme36 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b253186a028ec7ff

def addr36 : ℕ → ℕ := fun j => readGuide #[0x1900000000000000000000001600000000000000140000000000000017000000180000001500000000] (j % 12)

abbrev scheme37 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b322b982bf2eeb1a

abbrev addr37 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme38 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_ff904a991bca8209

abbrev addr38 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme39 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_dde25466afecee27

abbrev addr39 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme40 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_139f402765a2ec50

def addr40 : ℕ → ℕ := fun j => match j with
      | 85 => 26
      | _ => 0

abbrev scheme41 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_eb14a9ed75c0252c

def addr41 : ℕ → ℕ := fun j => readGuide #[0x20000000000000001d0000000000000000000000000000001c000000210000001e0000001f] (j % 11)

abbrev scheme42 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e075e54caf3f06ad

def addr42 : ℕ → ℕ := fun j => match j with
      | 51 => 34
      | 187 => 35
      | 238 => 36
      | _ => 0

abbrev scheme43 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f55a2996f543bf1e

abbrev addr43 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme50 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7d424a298d87e5aa

def addr50 : ℕ → ℕ := fun j => match j with
      | 7 => 38
      | 15 => 40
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
  | 1 => ⟨4, some ⟨scheme1, [40, 6], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [40, 22], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [40, 29], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [40, 6], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [40, 16], addr5⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [40, 6], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [40, 17], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [40, 9], addr8⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [40, 2], addr11⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [40, 6], addr13⟩⟩
  | 14 => ⟨4, some ⟨scheme14, [40, 22], addr14⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [5, 40, 41, 2, 42, 43, 44], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [40, 1, 45, 41, 46, 47, 43, 48, 11, 49, 12, 13, 14, 50, 51, 52], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [40, 11, 46, 41, 53, 54, 15, 55, 56, 57], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [40, 1, 5, 48, 53, 46, 41, 44, 58, 12, 45, 14, 16, 59], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [40, 5, 11, 45, 46, 44, 41, 60, 17, 56, 61, 62, 63], addr20⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [11, 40, 45, 12, 41, 8, 60, 64, 65, 2, 66, 67, 68], addr21⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [40, 1, 45, 47, 46, 41, 60, 53, 17, 43], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [40, 2, 45, 47, 41, 9, 61, 69, 43, 70, 8, 56, 52, 71], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [40, 11, 72, 9, 73, 74, 75, 8, 76, 77, 78], addr24⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [40, 5, 61, 2, 41, 44, 45, 9, 79, 16, 66, 18, 80, 81, 19, 20, 82], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [2, 40, 45, 41, 69, 8, 83, 61, 21, 84, 64, 56, 77, 48, 75, 22, 23, 85, 86, 87], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [40, 2, 45, 47, 41, 72, 43, 8, 61, 81, 84, 73, 24, 88, 64, 71, 25, 26, 27, 28, 89, 90, 91], addr28⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [40, 16, 61, 9, 41, 29, 92, 93, 80, 94, 95, 96], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [40, 8, 45, 46, 92, 69, 41, 29, 61, 11, 56, 95, 97], addr34⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [40, 2, 61, 53, 92, 41, 79, 16, 21, 46, 81, 94, 49, 48, 98, 99, 100, 101], addr36⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [40, 2, 41, 45, 42, 20, 92, 43, 47], addr37⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [72, 1, 53, 9, 40, 46, 102, 49, 30, 103, 7, 88, 31, 32, 33, 104], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [2, 40, 45, 30, 17, 102, 60, 69, 8, 105, 106, 107, 108, 109, 110], addr39⟩⟩
  | 40 => ⟨8, some ⟨scheme40, [72, 2, 16, 40, 11, 8, 46, 73, 111, 56, 32, 33, 88, 52, 102, 34, 112, 113, 114, 115, 116, 117], addr40⟩⟩
  | 41 => ⟨8, some ⟨scheme41, [40, 16, 45, 2, 82, 29, 61, 102, 12, 118, 14, 32, 33, 104, 94, 74, 35, 36, 37, 119, 120, 121], addr41⟩⟩
  | 42 => ⟨8, some ⟨scheme42, [72, 11, 41, 106, 32, 40, 70, 45, 122], addr42⟩⟩
  | 43 => ⟨8, some ⟨scheme43, [40, 5, 41, 42, 61, 1, 44, 92, 94, 66, 99, 38, 39, 123, 124, 125, 126, 127], addr43⟩⟩
  | 50 => ⟨8, some ⟨scheme50, [40, 1, 41, 47, 102, 43, 128, 61, 16, 8, 129, 130], addr50⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0, 40, 41, 42, 1, 43, 2, 44, 45, 46, 47, 3], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0, 41, 40, 4, 47, 44, 2, 43, 45, 48, 5, 49, 6], addr52⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [1, 41, 45, 0, 43, 46, 2, 50, 5, 51], addr53⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [0, 41, 43, 52, 4, 46, 2, 45, 49, 7], addr54⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [1, 41, 43, 2, 50, 52, 8, 9, 53], addr55⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [5, 41, 54, 42, 43, 2, 52, 55, 1, 56, 44], addr56⟩⟩
  | 57 => ⟨12, some ⟨scheme57, [1, 41, 45, 8, 42, 43, 5, 57, 47, 49, 58, 59], addr57⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [1, 57, 45, 43, 4, 9, 44, 5, 60, 52, 55, 10], addr58⟩⟩
  | 63 => ⟨12, some ⟨scheme63, [8, 57, 56, 41, 1, 43, 45, 61, 58, 62, 46], addr63⟩⟩
  | 64 => ⟨12, some ⟨scheme64, [1, 49, 45, 0, 43, 57, 48, 8, 42, 58, 44, 4, 47, 50], addr64⟩⟩
  | 65 => ⟨12, some ⟨scheme65, [5, 57, 1, 0, 43, 8, 56, 58, 2, 60, 63, 64], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x510000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 0], [(7, 6), (7, 2), (7, 1), (7, 0), (3, 2), (3, 1), (3, 0), (2, 1), (1, 2), (1, 0), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot4_158

namespace Levine.ChartWalshPrice.SignedPivot4_158

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 158 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_158
