import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_608Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_608

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_608


namespace Levine.ChartWalshPrice.SignedPivot4_608

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 608 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_608


namespace Levine.ChartWalshPrice.SignedPivot4_608

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => readGuide #[0x440000004200000000000000400000003e000000000000000000000000000000000000003c0000003a000000380000003600000046] (j % 14)

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => readGuide #[0x500000004e000000000000004c00000000000000000000004a000000540000004800000052] (j % 10)

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => match j with
      | 2 => 86
      | 4 => 87
      | 14 => 88
      | 15 => 90
      | _ => 0

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

def addr4 : ℕ → ℕ := fun j => readGuide #[0x6200000000000000000000006000000000000000000000005e000000660000005c00000064] (j % 10)

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

def addr5 : ℕ → ℕ := fun j => readGuide #[0x6e0000006c000000000000000000000000000000000000006b000000000000006a000000680000006f] (j % 12)

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => readGuide #[0x7800000072000000000000007700000000000000760000007000000074] (j % 8)

abbrev scheme7 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_73e5f17bd7aae0af

def addr7 : ℕ → ℕ := fun j => readGuide #[0x7e000000000000007c00000082000000800000007a00000000] (j % 10)

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => readGuide #[0x88000000860000008b000000840000008a] (j % 5)

abbrev scheme11 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_8405f811101fee93

def addr11 : ℕ → ℕ := fun j => readGuide #[0x97000000000000009600000094000000000000009200000090000000000000008f000000000000008e0000008c00000098] (j % 14)

abbrev scheme13 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_f136ed4dba154a55

def addr13 : ℕ → ℕ := fun j => readGuide #[0xa400000000000000a2000000a0000000000000009f000000a60000009e0000009c0000009a] (j % 11)

abbrev scheme14 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_203625f9b8f1155a

def addr14 : ℕ → ℕ := fun j => readGuide #[0xac000000aa000000af000000a8000000ae] (j % 5)

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme17 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a39c90b5ae0b293c

abbrev addr17 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

def addr18 : ℕ → ℕ := fun j => match j with
      | 56 => 2
      | 59 => 4
      | 120 => 6
      | 162 => 8
      | _ => 0

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme20 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e3c33c55f7329820

abbrev addr20 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme21 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0e4c878e0170700a

abbrev addr21 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme22 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0ca117e94f8d8a5f

def addr22 : ℕ → ℕ := fun j => match j with
      | 18 => 10
      | 141 => 12
      | 242 => 14
      | _ => 0

abbrev scheme23 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_35e142cadf29a663

def addr23 : ℕ → ℕ := fun j => match j with
      | 78 => 16
      | 141 => 18
      | _ => 0

abbrev scheme24 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a34a3bf8e3abf0bf

def addr24 : ℕ → ℕ := fun j => match j with
      | 66 => 20
      | 141 => 22
      | 216 => 24
      | _ => 0

abbrev scheme26 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_74ab85ec4769ea72

abbrev addr26 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme27 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a128111b2dc637fd

abbrev addr27 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme28 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f24af0217d1636eb

def addr28 : ℕ → ℕ := fun j => match j with
      | 141 => 26
      | _ => 0

abbrev scheme33 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_883b64c796d9f3ec

def addr33 : ℕ → ℕ := fun j => match j with
      | 143 => 28
      | _ => 0

abbrev scheme34 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_637570acdb055283

def addr34 : ℕ → ℕ := fun j => match j with
      | 187 => 30
      | _ => 0

abbrev scheme36 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b253186a028ec7ff

def addr36 : ℕ → ℕ := fun j => match j with
      | 248 => 32
      | 255 => 34
      | _ => 0

abbrev scheme37 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b322b982bf2eeb1a

def addr37 : ℕ → ℕ := fun j => match j with
      | 85 => 36
      | 141 => 38
      | 143 => 40
      | _ => 0

abbrev scheme38 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_ff904a991bca8209

def addr38 : ℕ → ℕ := fun j => match j with
      | 143 => 42
      | _ => 0

abbrev scheme39 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_dde25466afecee27

abbrev addr39 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme40 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_139f402765a2ec50

def addr40 : ℕ → ℕ := fun j => match j with
      | 131 => 44
      | _ => 0

abbrev scheme41 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_eb14a9ed75c0252c

abbrev addr41 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme42 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e075e54caf3f06ad

def addr42 : ℕ → ℕ := fun j => readGuide #[0x330000002e000000000000000000000000000000300000000000000032000000000000002f0000000000000034] (j % 12)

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
  | 1 => ⟨4, some ⟨scheme1, [17, 2, 18, 19], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [17, 3, 20, 21, 22, 23], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [17, 1, 24, 25, 26], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [17, 3, 24, 22, 25, 27, 28], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [17, 4, 29, 30], addr5⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [17, 24, 3, 2, 21, 19], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [17, 12, 23, 25, 29, 31], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [17, 24, 25, 3, 21, 29], addr8⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [17, 25, 3, 32], addr11⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [17, 24, 3, 19], addr13⟩⟩
  | 14 => ⟨4, some ⟨scheme14, [17, 0, 20, 22, 26, 33], addr14⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [1, 17, 18, 2, 19, 20, 11, 21, 22, 23, 24], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [17, 0, 18, 2, 19, 25, 26, 11, 27, 28, 29, 30], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [17, 0, 18, 2, 19, 31, 25, 23, 32, 8, 20, 33, 34, 35], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0, 17, 18, 19, 29, 23, 1, 36, 37, 38], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [0, 17, 18, 25, 19, 12, 23, 2, 29, 32], addr20⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [0, 17, 18, 12, 19, 2, 31, 39, 40, 41, 33, 42, 43], addr21⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [17, 0, 31, 13, 38, 41, 14, 15, 37, 42, 35, 16], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [17, 14, 18, 23, 11, 19, 15, 44, 42, 20, 45], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [17, 2, 45, 20, 31, 46, 8, 47, 48, 24, 19, 33, 49, 50], addr24⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [17, 1, 19, 45, 2, 25, 23, 50, 20], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [17, 14, 18, 19, 2, 25, 23, 31, 34, 42, 39, 43, 33, 51, 52], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [17, 2, 18, 19, 25, 11, 53, 42, 14, 15, 37, 43, 48, 54], addr28⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [17, 0, 45, 19, 2, 23, 18, 38, 43, 20, 55, 56], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [17, 14, 18, 45, 2, 25, 32, 19, 23, 24, 56, 57], addr34⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [17, 14, 45, 2, 25, 5, 0, 23, 58, 28, 34, 42], addr36⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [17, 2, 45, 59, 15, 43, 50, 11, 60, 44, 61, 62], addr37⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [17, 14, 23, 19, 45, 1, 4, 38, 5, 37, 20], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [17, 18, 12, 19, 23, 0, 8, 52], addr39⟩⟩
  | 40 => ⟨8, some ⟨scheme40, [17, 14, 18, 53, 2, 19, 32, 5, 37, 25, 48, 28, 60, 23], addr40⟩⟩
  | 41 => ⟨8, some ⟨scheme41, [0, 18, 17, 19, 25, 2, 40], addr41⟩⟩
  | 42 => ⟨8, some ⟨scheme42, [17, 2, 18, 31, 59, 23, 19, 46, 63, 8, 43, 64, 65], addr42⟩⟩
  | 43 => ⟨8, some ⟨scheme43, [0, 17, 18, 19, 5, 45, 49, 60, 23, 24, 66], addr43⟩⟩
  | 50 => ⟨8, some ⟨scheme50, [17, 14, 18, 19, 2, 23, 67, 11, 0, 68, 1], addr50⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0, 17, 1, 2, 18, 3, 4, 19], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [17, 2], addr52⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [2, 17], addr53⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [0, 17, 5, 6, 20, 21, 2, 18, 7, 22], addr54⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [0, 2, 23, 7, 8, 9, 10, 24, 25], addr55⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [2, 17], addr56⟩⟩
  | 57 => ⟨12, some ⟨scheme57, [17, 2], addr57⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [23, 1, 2, 4, 3, 20], addr58⟩⟩
  | 63 => ⟨12, some ⟨scheme63, [0, 17, 26, 2, 18, 27, 11], addr63⟩⟩
  | 64 => ⟨12, some ⟨scheme64, [2, 17], addr64⟩⟩
  | 65 => ⟨12, some ⟨scheme65, [17, 2], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0xb10000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 0], [(6, 5), (5, 6), (6, 5), (3, 2), (3, 1), (3, 0), (2, 1), (1, 2), (1, 0), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot4_608


namespace Levine.ChartWalshPrice.SignedPivot4_608

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 608 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_608
