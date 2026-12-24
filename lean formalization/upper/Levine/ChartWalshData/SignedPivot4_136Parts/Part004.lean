import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_136Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_136

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_136


namespace Levine.ChartWalshPrice.SignedPivot4_136

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 136 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_136


namespace Levine.ChartWalshPrice.SignedPivot4_136

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => readGuide #[0x1380000000000000134000001310000013000000000000000000000012d0000012c00000139] (j % 10)

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => readGuide #[0x15c0000015800000154000001500000014c000001480000014400000000000001400000013c00000160] (j % 12)

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => readGuide #[0x174000001700000000000000000000000000000016c00000168000001640000016f00000000] (j % 11)

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => readGuide #[0x1880000000000000184000000000000000000000000000001800000017c000001790000017800000183] (j % 12)

abbrev scheme7 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_73e5f17bd7aae0af

def addr7 : ℕ → ℕ := fun j => readGuide #[0x19c00000000000001990000019800000000000000000000019500000194000000000000000000000191000001900000018c] (j % 13)

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => readGuide #[0x1ac000000000000000000000000000001a8000001a4000001a1000001a0000001ab] (j % 12)

abbrev scheme11 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_8405f811101fee93

def addr11 : ℕ → ℕ := fun j => readGuide #[0x1c000000000000001bc000000000000000000000000000001b800000000000001b4000001b0000001bb] (j % 12)

abbrev scheme14 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_203625f9b8f1155a

def addr14 : ℕ → ℕ := fun j => readGuide #[0x1cc000000000000000000000000000001c8000001cb000001c5000001c400000000] (j % 9)

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

def addr16 : ℕ → ℕ := fun j => match j with
      | 98 => 4
      | 135 => 8
      | 139 => 12
      | 209 => 16
      | _ => 0

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

def addr18 : ℕ → ℕ := fun j => readGuide #[0x14000000210000000000000025000000000000000000000000000000000000001800000029000000000000001d000000150000001c000000000000000000000000000000190000002c0000002800000000000000240000000000000020000000000000002d] (j % 27)

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

def addr19 : ℕ → ℕ := fun j => readGuide #[0x390000003800000000000000000000003000000000000000000000003400000032] (j % 11)

abbrev scheme20 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e3c33c55f7329820

def addr20 : ℕ → ℕ := fun j => readGuide #[0x500000000000000000000000000000000000000000000000000000003c000000000000000000000054000000000000000000000000000000400000000000000048000000000000005800000000000000440000004c] (j % 22)

abbrev scheme22 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0ca117e94f8d8a5f

def addr22 : ℕ → ℕ := fun j => readGuide #[0x60000000680000006c000000000000005c000000000000006400000000] (j % 8)

abbrev scheme23 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_35e142cadf29a663

def addr23 : ℕ → ℕ := fun j => readGuide #[0x7800000000000000790000000000000070000000840000000000000000000000000000000000000000000000000000007c0000000000000080000000740000000000000088] (j % 19)

abbrev scheme24 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a34a3bf8e3abf0bf

def addr24 : ℕ → ℕ := fun j => readGuide #[0x900000008c0000009400000098000000000000000000000000000000000000000000000000000000000000009600000092000000000000008e0000000000000000] (j % 18)

abbrev scheme26 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_74ab85ec4769ea72

def addr26 : ℕ → ℕ := fun j => match j with
      | 28 => 156
      | 220 => 160
      | _ => 0

abbrev scheme27 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a128111b2dc637fd

def addr27 : ℕ → ℕ := fun j => readGuide #[0xb4000000ac000000a4000000a8000000b0] (j % 6)

abbrev scheme28 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f24af0217d1636eb

def addr28 : ℕ → ℕ := fun j => match j with
      | 3 => 184
      | 7 => 188
      | _ => 0

abbrev scheme36 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b253186a028ec7ff

def addr36 : ℕ → ℕ := fun j => readGuide #[0xca0000000000000000000000000000000000000000000000cc0000000000000000000000000000000000000000000000c4000000c000000000000000c100000000000000c8000000000000000000000000] (j % 21)

abbrev scheme38 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_ff904a991bca8209

def addr38 : ℕ → ℕ := fun j => readGuide #[0xdd000000000000000000000000000000f000000000000000d0000000e4000000000000000000000000000000df000000e0000000d4000000000000000000000000000000dc00000000000000ec0000000000000000000000d8000000000000000000000000000000f100000000000000d100000000000000da000000e8000000de0000000000000000] (j % 38)

abbrev scheme39 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_dde25466afecee27

def addr39 : ℕ → ℕ := fun j => readGuide #[0x103000000fc0000000000000000000000f5000000f40000000000000000000000000000000000000100000000000000000000000000000000ff00000000000000f80000000000000000] (j % 19)

abbrev scheme40 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_139f402765a2ec50

def addr40 : ℕ → ℕ := fun j => readGuide #[0x110000001070000010f00000104000001080000010c000000000000000000000114] (j % 9)

abbrev scheme41 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_eb14a9ed75c0252c

def addr41 : ℕ → ℕ := fun j => match j with
      | 36 => 280
      | 70 => 284
      | 88 => 288
      | _ => 0

abbrev scheme50 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7d424a298d87e5aa

def addr50 : ℕ → ℕ := fun j => match j with
      | 135 => 292
      | 141 => 296
      | 143 => 295
      | _ => 0

abbrev scheme51 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_57010ab5a912f4fe

abbrev addr51 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme52 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_9e7e15cce42696a9

abbrev addr52 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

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

abbrev scheme64 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_dbde4308a1e176d1

abbrev addr64 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [7, 1], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [8, 1], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [8, 3, 7], addr3⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [8, 1, 9], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [8, 5, 7], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [8, 1, 10, 11], addr8⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [8, 1, 7, 12], addr11⟩⟩
  | 14 => ⟨4, some ⟨scheme14, [8, 1, 10, 13, 14], addr14⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 7, 1, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22], addr16⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [7, 0, 1, 13, 8, 20, 23, 24, 25, 26, 27, 15, 28, 29, 30], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0, 27, 8, 31, 32, 33, 3, 34, 15, 9, 4, 11, 17, 14, 18, 24, 35], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [7, 0, 9, 8, 13, 32, 14, 5, 12, 36, 17, 10, 24, 37, 38, 39], addr20⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [7, 5, 1, 26, 31, 0, 30, 8, 40, 41, 11, 42], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [7, 0, 1, 32, 43, 26, 8, 11, 14], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [7, 0, 32, 43, 26, 8, 27, 20, 44, 13, 29, 45, 46, 47, 48, 49], addr24⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [7, 0, 27, 8, 34, 32, 43, 9, 19, 36, 14, 3, 12, 24, 50, 51, 52], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [7, 0, 33, 36, 53, 54, 55, 13, 27, 18, 20, 6, 56, 57, 58], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [7, 0, 33, 54, 1, 36, 15, 52, 55, 27], addr28⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [7, 5, 8, 31, 0, 27, 36, 43, 11, 33, 26, 40, 41, 30, 34, 19, 59, 60], addr36⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [7, 0, 8, 5, 32, 33, 26, 31, 43, 40, 61, 42, 53, 19], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [7, 0, 33, 5, 8, 61, 36, 19, 41, 12, 59, 62, 63, 64, 65], addr39⟩⟩
  | 40 => ⟨8, some ⟨scheme40, [7, 0, 33, 8, 5, 66, 32, 52, 12, 45, 27, 19, 57, 67, 68, 69, 70, 71, 72], addr40⟩⟩
  | 41 => ⟨8, some ⟨scheme41, [7, 0, 33, 8, 36, 27, 73, 66, 32, 19, 51, 74, 75], addr41⟩⟩
  | 50 => ⟨8, some ⟨scheme50, [7, 0, 33, 1, 2, 8, 11, 76, 12, 53, 63, 77, 78], addr50⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0, 7, 8, 9, 1], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0, 7, 8, 1, 10, 9], addr52⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [0, 7, 1, 8, 11, 12, 13], addr54⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [0, 1, 7, 11, 12, 13, 14, 15], addr55⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [0, 7, 8, 14, 15], addr56⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [0, 7, 1], addr58⟩⟩
  | 63 => ⟨12, some ⟨scheme63, [0, 7, 1, 8, 13, 11, 2], addr63⟩⟩
  | 64 => ⟨12, some ⟨scheme64, [0, 7, 8, 12, 16], addr64⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x1d10000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[1], [(5, 4), (4, 5), (5, 4), (2, 1), (1, 2), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot4_136


namespace Levine.ChartWalshPrice.SignedPivot4_136

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 136 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_136
