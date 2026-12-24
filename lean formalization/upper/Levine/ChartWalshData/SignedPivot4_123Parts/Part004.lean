import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_123Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_123

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_123


namespace Levine.ChartWalshPrice.SignedPivot4_123

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 123 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_123


namespace Levine.ChartWalshPrice.SignedPivot4_123

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => readGuide #[0xc2000000c000000000000000bc00000000000000000000000000000000000000ba000000b8000000c4] (j % 12)

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => readGuide #[0xe4000000e0000000dc00000000000000d8000000d4000000d000000000000000cc000000c8000000e8] (j % 12)

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => readGuide #[0xf0000000f800000000000000ec000000f400000000000000fc] (j % 7)

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => readGuide #[0x1160000011400000110000000000000010e0000010c0000010800000104000001020000010000000118] (j % 12)

abbrev scheme7 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_73e5f17bd7aae0af

def addr7 : ℕ → ℕ := fun j => readGuide #[0x130000000000000012e0000012c0000000000000128000001240000000000000000000001200000011e0000011c00000134] (j % 14)

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => readGuide #[0x14e0000014c00000148000000000000014600000144000001400000013c0000013a0000013800000150] (j % 12)

abbrev scheme11 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_8405f811101fee93

def addr11 : ℕ → ℕ := fun j => readGuide #[0x17400000170000000000000016c000000000000000000000168000000000000016400000160000000000000015c0000015800000154] (j % 14)

abbrev scheme14 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_203625f9b8f1155a

def addr14 : ℕ → ℕ := fun j => readGuide #[0x18600000184000000000000000000000182000001800000017c000000000000017a0000017800000188] (j % 12)

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

def addr18 : ℕ → ℕ := fun j => readGuide #[0x22000000000000001200000000000000140000000000000000000000000000000000000010000000000000000000000008000000200000000c0000001c000000240000000000000000000000000000000e0000001a0000001e0000000000000018] (j % 26)

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme20 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e3c33c55f7329820

def addr20 : ℕ → ℕ := fun j => match j with
      | 139 => 40
      | 230 => 44
      | _ => 0

abbrev scheme22 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0ca117e94f8d8a5f

def addr22 : ℕ → ℕ := fun j => match j with
      | 66 => 48
      | 70 => 52
      | 135 => 56
      | 230 => 60
      | _ => 0

abbrev scheme23 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_35e142cadf29a663

def addr23 : ℕ → ℕ := fun j => readGuide #[0x4800000046000000440000000000000000000000420000004000000000] (j % 8)

abbrev scheme24 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a34a3bf8e3abf0bf

def addr24 : ℕ → ℕ := fun j => readGuide #[0x550000000000000000000000540000005000000060000000000000000000000000000000000000004d0000005c000000690000004c0000006d000000000000005800000000000000000000000000000000000000000000000000000000000000000000006400000000000000000000006c000000590000000000000068000000000000006100000000] (j % 35)

abbrev scheme26 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_74ab85ec4769ea72

def addr26 : ℕ → ℕ := fun j => match j with
      | 51 => 112
      | _ => 0

abbrev scheme27 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a128111b2dc637fd

def addr27 : ℕ → ℕ := fun j => match j with
      | 51 => 116
      | 56 => 120
      | 216 => 124
      | _ => 0

abbrev scheme28 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f24af0217d1636eb

def addr28 : ℕ → ℕ := fun j => match j with
      | 119 => 128
      | 135 => 132
      | 141 => 136
      | _ => 0

abbrev scheme36 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b253186a028ec7ff

def addr36 : ℕ → ℕ := fun j => match j with
      | 51 => 140
      | 100 => 144
      | _ => 0

abbrev scheme38 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_ff904a991bca8209

def addr38 : ℕ → ℕ := fun j => match j with
      | 67 => 148
      | 88 => 152
      | 164 => 156
      | 195 => 160
      | _ => 0

abbrev scheme39 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_dde25466afecee27

def addr39 : ℕ → ℕ := fun j => match j with
      | 208 => 164
      | _ => 0

abbrev scheme40 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_139f402765a2ec50

def addr40 : ℕ → ℕ := fun j => readGuide #[0xb3000000b000000000000000ac0000000000000000000000af000000ab000000a8] (j % 11)

abbrev scheme41 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_eb14a9ed75c0252c

def addr41 : ℕ → ℕ := fun j => match j with
      | 3 => 180
      | _ => 0

abbrev scheme50 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7d424a298d87e5aa

abbrev addr50 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme51 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_57010ab5a912f4fe

abbrev addr51 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme52 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_9e7e15cce42696a9

abbrev addr52 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme54 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_beae82de70841666

abbrev addr54 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme55 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_b22d269109495c83

def addr55 : ℕ → ℕ := fun j => match j with
      | 3414 => 4
      | 3723 => 5
      | _ => 0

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
  | 1 => ⟨4, some ⟨scheme1, [8, 7, 9, 4], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [8, 7, 10], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [0, 8, 11, 12], addr3⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [8, 7], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [8, 7, 0, 13], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [8, 7], addr8⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [8, 7, 12], addr11⟩⟩
  | 14 => ⟨4, some ⟨scheme14, [8, 7, 14, 11], addr14⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 8, 1, 9, 10, 2, 11, 12, 4, 13, 14, 15, 16], addr16⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [8, 0, 12, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0, 8, 14, 28, 17, 29, 30, 22, 20], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [0, 8, 19, 9, 1, 14, 23, 12, 26, 31, 24, 21, 20, 32, 33], addr20⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [8, 0, 1, 17, 28, 4, 34, 35, 20, 36], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [8, 1, 37, 0, 38, 28, 39, 15, 40, 36, 5], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [8, 1, 12, 41, 18, 42, 17, 43, 44, 26, 16, 45, 46, 47, 48, 49, 50], addr24⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [8, 0, 29, 1, 38, 37, 14, 16, 23, 51, 22, 42, 52, 53], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [8, 1, 12, 0, 18, 14, 29, 54, 24, 41, 55, 39, 56, 57], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [8, 1, 19, 29, 41, 58, 53, 56, 26, 6, 59, 60], addr28⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [8, 0, 29, 1, 17, 28, 51, 19, 30, 34, 24, 20], addr36⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [8, 7, 45, 1, 19, 47, 35, 61, 17, 52, 42, 62], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [0, 8, 12, 1, 48, 5, 19, 57, 35, 59], addr39⟩⟩
  | 40 => ⟨8, some ⟨scheme40, [8, 7, 19, 1, 44, 26, 63, 18], addr40⟩⟩
  | 41 => ⟨8, some ⟨scheme41, [0, 8, 19, 7, 57, 18, 29, 59], addr41⟩⟩
  | 50 => ⟨8, some ⟨scheme50, [8, 1, 19, 9, 64, 4, 3, 35, 36, 65], addr50⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0, 8, 9, 1, 10, 2, 11], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0, 8, 9, 1, 10, 2], addr52⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [0, 1, 9, 10, 12, 13], addr54⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [0, 1, 14, 15, 16, 17, 18, 19, 20, 21], addr55⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [1, 0, 15, 10, 22], addr56⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [0, 15, 1, 19, 12], addr58⟩⟩
  | 63 => ⟨12, some ⟨scheme63, [0, 15, 23, 1, 19], addr63⟩⟩
  | 64 => ⟨12, some ⟨scheme64, [0, 15, 1, 10, 3, 24], addr64⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x18d0000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[1], [(5, 4), (4, 5), (5, 4), (2, 1), (1, 2), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot4_123


namespace Levine.ChartWalshPrice.SignedPivot4_123

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 123 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_123
