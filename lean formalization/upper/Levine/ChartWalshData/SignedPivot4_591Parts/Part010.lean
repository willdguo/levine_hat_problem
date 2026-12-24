import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_591Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot4_591

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => match j with
      | 6 => 86
      | 8 => 88
      | 10 => 90
      | 14 => 92
      | _ => 0

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => readGuide #[0x600000006600000000000000640000005e0000006200000000] (j % 7)

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => match j with
      | 2 => 104
      | 6 => 106
      | 10 => 108
      | 12 => 109
      | _ => 0

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

def addr4 : ℕ → ℕ := fun j => readGuide #[0x70000000000000006e00000074000000000000007200000076] (j % 7)

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

def addr5 : ℕ → ℕ := fun j => match j with
      | 10 => 120
      | 12 => 121
      | _ => 0

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => readGuide #[0x7c0000007f0000007b0000007e0000007a0000000000000000] (j % 7)

abbrev scheme7 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_73e5f17bd7aae0af

def addr7 : ℕ → ℕ := fun j => readGuide #[0x82000000860000008000000084000000000000000000000088] (j % 7)

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => readGuide #[0x8f0000008b0000008e0000008a0000008c00000090] (j % 7)

abbrev scheme11 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_8405f811101fee93

def addr11 : ℕ → ℕ := fun j => readGuide #[0x94000000990000000000000098000000920000009600000000] (j % 7)

abbrev scheme13 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_f136ed4dba154a55

def addr13 : ℕ → ℕ := fun j => readGuide #[0xa00000009c0000009f0000009a0000009e] (j % 5)

abbrev scheme14 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_203625f9b8f1155a

def addr14 : ℕ → ℕ := fun j => readGuide #[0xa4000000a7000000a3000000a6000000a20000000000000000] (j % 7)

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

def addr16 : ℕ → ℕ := fun j => match j with
      | 129 => 2
      | 141 => 4
      | _ => 0

abbrev scheme17 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a39c90b5ae0b293c

def addr17 : ℕ → ℕ := fun j => match j with
      | 56 => 6
      | 65 => 8
      | 141 => 10
      | _ => 0

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

def addr18 : ℕ → ℕ := fun j => match j with
      | 18 => 12
      | 56 => 14
      | 65 => 16
      | _ => 0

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

def addr24 : ℕ → ℕ := fun j => readGuide #[0x18000000160000000000000022000000000000001400000012000000200000000000000000000000000000001c00000000000000000000001a000000000000001e0000000000000000000000260000000000000000000000000000002400000000] (j % 26)

abbrev scheme26 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_74ab85ec4769ea72

def addr26 : ℕ → ℕ := fun j => match j with
      | 179 => 40
      | 213 => 41
      | _ => 0

abbrev scheme27 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a128111b2dc637fd

def addr27 : ℕ → ℕ := fun j => match j with
      | 127 => 42
      | _ => 0

abbrev scheme28 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f24af0217d1636eb

def addr28 : ℕ → ℕ := fun j => readGuide #[0x3000000000000000380000002e000000000000002c0000003a0000000000000034000000000000000000000000000000000000003200000000000000000000003600000000] (j % 21)

abbrev scheme33 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_883b64c796d9f3ec

def addr33 : ℕ → ℕ := fun j => match j with
      | 231 => 60
      | _ => 0

abbrev scheme34 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_637570acdb055283

abbrev addr34 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme36 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b253186a028ec7ff

def addr36 : ℕ → ℕ := fun j => match j with
      | 139 => 62
      | 141 => 63
      | _ => 0

abbrev scheme37 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b322b982bf2eeb1a

def addr37 : ℕ → ℕ := fun j => readGuide #[0x480000004200000000000000400000000000000046000000000000004400000000] (j % 10)

abbrev scheme38 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_ff904a991bca8209

abbrev addr38 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme39 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_dde25466afecee27

abbrev addr39 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme40 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_139f402765a2ec50

def addr40 : ℕ → ℕ := fun j => match j with
      | 20 => 74
      | 33 => 75
      | 88 => 76
      | 131 => 77
      | _ => 0

abbrev scheme41 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_eb14a9ed75c0252c

def addr41 : ℕ → ℕ := fun j => match j with
      | 139 => 78
      | 141 => 79
      | _ => 0

abbrev scheme42 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e075e54caf3f06ad

def addr42 : ℕ → ℕ := fun j => match j with
      | 18 => 80
      | 65 => 81
      | 75 => 82
      | 210 => 83
      | _ => 0

abbrev scheme43 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f55a2996f543bf1e

abbrev addr43 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme50 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7d424a298d87e5aa

def addr50 : ℕ → ℕ := fun j => match j with
      | 56 => 84
      | 93 => 85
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
  | 1 => ⟨4, some ⟨scheme1, [8, 0, 9, 10, 11], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [8, 0, 12, 13], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [8, 0, 11, 14], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [8, 0, 11, 15], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [8, 0, 9, 15, 16], addr5⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [8, 0, 13], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [8, 0], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [8, 0, 11], addr8⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [8, 0, 16, 14], addr11⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [8, 0, 9, 15], addr13⟩⟩
  | 14 => ⟨4, some ⟨scheme14, [8, 0, 13], addr14⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 8, 9, 10, 11, 12, 13, 14, 15, 1, 16, 17, 18, 19, 20, 21, 22], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [0, 8, 10, 11, 23, 19, 24, 25, 26, 27, 28, 29, 9, 22, 30, 31, 32, 33], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [0, 8, 9, 34, 16, 32, 11, 10, 31, 35, 36, 24, 26, 37, 30, 38], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0, 8, 9, 34, 29, 39, 35, 12, 27, 19, 13, 37, 40], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [0, 8, 34, 10, 26, 14, 12, 25, 41, 36, 32, 22, 2, 3, 42], addr20⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [0, 8, 10, 11, 25, 43, 34, 29, 44, 22, 45, 46, 47], addr21⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [0, 8, 9, 48, 11, 10, 35, 34, 47, 37, 39, 21], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [0, 8, 34, 31, 19, 23, 11, 49, 50, 51, 14, 25, 48, 52, 53], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [0, 8, 31, 34, 11, 16, 51, 32, 39, 25, 36, 54, 55, 26, 53], addr24⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [0, 8, 34, 31, 36, 39, 12, 23, 26, 51, 56, 47, 53, 4, 5, 57, 58, 59], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [0, 8, 43, 25, 11, 49, 44, 34, 23, 50, 36, 14], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [0, 8, 9, 23, 43, 16, 19, 11, 31, 25, 26, 50, 54, 21], addr28⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [0, 8, 48, 51, 19, 23, 26, 53, 29, 60, 9, 61, 62, 63, 64], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [0, 8, 24, 23, 49, 19, 26, 32, 48, 41, 54, 30, 31, 65, 66], addr34⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [0, 8, 48, 39, 23, 34, 35, 24, 9, 37, 19, 36, 31, 26, 67], addr36⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [0, 8, 9, 19, 23, 11, 43, 68, 24, 10, 15, 69, 70, 66, 71], addr37⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [0, 8, 48, 51, 16, 36, 35, 39, 31, 26, 37, 43, 53], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [0, 8, 43, 25, 47, 72], addr39⟩⟩
  | 40 => ⟨8, some ⟨scheme40, [0, 8, 34, 43, 24, 11, 25, 26, 36, 31, 32, 2, 30, 9, 6], addr40⟩⟩
  | 41 => ⟨8, some ⟨scheme41, [0, 8, 43, 72, 11, 7, 73, 27, 29, 74], addr41⟩⟩
  | 42 => ⟨8, some ⟨scheme42, [0, 8, 43, 9, 11, 68, 25, 44, 75, 10, 36, 76], addr42⟩⟩
  | 43 => ⟨8, some ⟨scheme43, [0, 8, 69, 9, 54, 57, 48, 23, 35, 16, 14, 56, 12, 77, 78], addr43⟩⟩
  | 50 => ⟨8, some ⟨scheme50, [0, 8, 9, 11, 68, 43, 79, 25, 50], addr50⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0, 8, 9, 10, 11, 12], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0, 10, 8, 13], addr52⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [0, 10, 14, 15, 11, 16], addr53⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [0, 10, 15, 8, 17, 18], addr54⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [0, 10, 8], addr55⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [0, 19, 10, 17, 8, 15], addr56⟩⟩
  | 57 => ⟨12, some ⟨scheme57, [0, 10, 17, 8, 14, 19, 20], addr57⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [0, 10, 11, 15, 17], addr58⟩⟩
  | 63 => ⟨12, some ⟨scheme63, [0, 10, 8, 16], addr63⟩⟩
  | 64 => ⟨12, some ⟨scheme64, [0, 10, 14, 15], addr64⟩⟩
  | 65 => ⟨12, some ⟨scheme65, [0, 8, 10], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x8]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 0], [(6, 5), (5, 6), (6, 5), (3, 2), (3, 1), (3, 0), (2, 1), (1, 2), (1, 0), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot4_591

namespace Levine.ChartWalshPrice.SignedPivot4_591

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 591 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_591
