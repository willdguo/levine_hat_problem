import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_146Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot4_146

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 146) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_146


namespace Levine.ChartWalshPrice.SignedPivot4_146

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_146


namespace Levine.ChartWalshPrice.SignedPivot4_146

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 146 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_146


namespace Levine.ChartWalshPrice.SignedPivot4_146

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => readGuide #[0xb0000000c000000000000000b8000000a9000000a800000000] (j % 7)

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => readGuide #[0xe0000000d8000000e800000000000000d0000000c800000000] (j % 8)

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => match j with
      | 2 => 240
      | 10 => 248
      | 12 => 256
      | _ => 0

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => readGuide #[0x119000001180000012000000110000001090000010800000000] (j % 8)

abbrev scheme7 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_73e5f17bd7aae0af

def addr7 : ℕ → ℕ := fun j => readGuide #[0x140000000000000000000000000000001380000000000000130000001290000012800000148] (j % 12)

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => readGuide #[0x1680000016000000000000000000000000000000000000001580000000000000000000001510000015000000170] (j % 12)

abbrev scheme9 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0abb1d4c1a504c20

def addr9 : ℕ → ℕ := fun j => match j with
      | 5 => 376
      | 9 => 384
      | 11 => 392
      | 12 => 400
      | _ => 0

abbrev scheme10 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1041d7e6ae7d474a

def addr10 : ℕ → ℕ := fun j => match j with
      | 1 => 408
      | 6 => 416
      | 12 => 424
      | _ => 0

abbrev scheme11 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_8405f811101fee93

def addr11 : ℕ → ℕ := fun j => match j with
      | 2 => 432
      | 10 => 440
      | 12 => 448
      | _ => 0

abbrev scheme14 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_203625f9b8f1155a

def addr14 : ℕ → ℕ := fun j => readGuide #[0x1e00000000000000000000001d80000000000000000000001d0000001c9000001c8000001e8] (j % 12)

abbrev scheme15 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_6ca3909b360bd5cb

def addr15 : ℕ → ℕ := fun j => readGuide #[0x1f8000002080000000000000200000001f1000001f000000000] (j % 7)

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

def addr16 : ℕ → ℕ := fun j => match j with
      | 180 => 8196
      | 191 => 8212
      | _ => 0

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

abbrev addr18 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme20 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e3c33c55f7329820

def addr20 : ℕ → ℕ := fun j => match j with
      | 180 => 8236
      | _ => 0

abbrev scheme22 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0ca117e94f8d8a5f

abbrev addr22 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme23 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_35e142cadf29a663

def addr23 : ℕ → ℕ := fun j => readGuide #[0x80000400c000000000000000000000000000000000000203c0000400d000020440000000000000000] (j % 11)

abbrev scheme24 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a34a3bf8e3abf0bf

def addr24 : ℕ → ℕ := fun j => match j with
      | 180 => 16
      | 191 => 24
      | _ => 0

abbrev scheme25 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f407f483a407cf4b

def addr25 : ℕ → ℕ := fun j => match j with
      | 191 => 32
      | _ => 0

abbrev scheme26 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_74ab85ec4769ea72

abbrev addr26 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme27 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a128111b2dc637fd

def addr27 : ℕ → ℕ := fun j => match j with
      | 110 => 40
      | 180 => 48
      | 191 => 8244
      | 251 => 8228
      | _ => 0

abbrev scheme28 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f24af0217d1636eb

def addr28 : ℕ → ℕ := fun j => match j with
      | 135 => 56
      | 247 => 64
      | _ => 0

abbrev scheme31 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_868b66ce4c3315e2

abbrev addr31 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme32 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_31d0a63780a3ccca

abbrev addr32 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme36 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b253186a028ec7ff

abbrev addr36 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme38 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_ff904a991bca8209

def addr38 : ℕ → ℕ := fun j => match j with
      | 180 => 72
      | 191 => 80
      | _ => 0

abbrev scheme39 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_dde25466afecee27

def addr39 : ℕ → ℕ := fun j => match j with
      | 51 => 88
      | 85 => 96
      | 102 => 97
      | 255 => 104
      | _ => 0

abbrev scheme40 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_139f402765a2ec50

def addr40 : ℕ → ℕ := fun j => match j with
      | 255 => 112
      | _ => 0

abbrev scheme41 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_eb14a9ed75c0252c

def addr41 : ℕ → ℕ := fun j => match j with
      | 255 => 120
      | _ => 0

abbrev scheme44 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_65c90a218861fe5f

def addr44 : ℕ → ℕ := fun j => match j with
      | 191 => 16388
      | _ => 0

abbrev scheme45 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a7aa897fa89a2339

def addr45 : ℕ → ℕ := fun j => match j with
      | 85 => 128
      | 102 => 129
      | 191 => 16404
      | _ => 0

abbrev scheme46 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_d9cfe220d462cdf9

def addr46 : ℕ → ℕ := fun j => match j with
      | 143 => 136
      | _ => 0

abbrev scheme47 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_9953afa94d668d96

def addr47 : ℕ → ℕ := fun j => match j with
      | 75 => 8220
      | 143 => 144
      | 248 => 152
      | 251 => 8204
      | _ => 0

abbrev scheme50 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7d424a298d87e5aa

def addr50 : ℕ → ℕ := fun j => match j with
      | 15 => 160
      | _ => 0

abbrev scheme51 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_57010ab5a912f4fe

abbrev addr51 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme52 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_9e7e15cce42696a9

def addr52 : ℕ → ℕ := fun j => readGuide #[0x400000000000000340000000000000024000000000000001c0000000000000000000000000000002c00000000000000140000000000000000000000000000000c] (j % 20)

abbrev scheme54 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_beae82de70841666

abbrev addr54 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme55 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_b22d269109495c83

abbrev addr55 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme56 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e5dc0571836b89b2

abbrev addr56 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme58 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_bc707a7627ca46a9

abbrev addr58 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme59 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_ea831c778923dd1d

abbrev addr59 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme60 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_92a0b87bc05db073

abbrev addr60 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme62 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e665ce405d1e3da5

abbrev addr62 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme63 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e21cc90f1cb3b15c

def addr63 : ℕ → ℕ := fun j => match j with
      | 370 => 60
      | 484 => 68
      | 625 => 61
      | 724 => 69
      | _ => 0

abbrev scheme64 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_dbde4308a1e176d1

abbrev addr64 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [0, 9, 10, 11], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [10, 0, 11, 12, 13], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [12, 0, 10, 9, 14], addr3⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [10, 0, 15, 16], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [15, 0, 13, 11], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [10, 0, 17], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [0, 12, 10, 11], addr9⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [12, 0, 10, 17, 18], addr10⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [12, 0, 10, 15, 5, 19], addr11⟩⟩
  | 14 => ⟨4, some ⟨scheme14, [10, 0, 17], addr14⟩⟩
  | 15 => ⟨4, some ⟨scheme15, [12, 0, 10, 11, 20], addr15⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 9, 10, 8, 11, 12], addr16⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [0, 9, 12, 11, 6, 13, 14], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0, 9, 12, 6, 11, 15, 8], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [0, 9, 1, 16, 11, 10, 14, 15], addr20⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [0, 9, 12, 6, 17, 18, 10, 19], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [0, 9, 20, 21, 22, 11, 23, 24], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [0, 9, 12, 15, 20, 25, 13], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [0, 9, 1, 16, 12, 11, 15, 5, 22, 23, 26], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [0, 9, 5, 20, 11, 27, 10, 26], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [0, 9, 18, 1, 28, 11, 29, 30, 8], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [0, 9, 31, 17, 29, 32, 33, 34], addr28⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [0, 9, 30, 35, 36, 6], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [0, 9, 18, 30, 37, 1, 38, 39], addr32⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [0, 9, 30, 20, 6, 4, 28], addr36⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [0, 9, 35, 40], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [0, 9, 18, 1, 15, 20, 33, 41], addr39⟩⟩
  | 40 => ⟨8, some ⟨scheme40, [0, 9, 35, 15, 40, 29, 42], addr40⟩⟩
  | 41 => ⟨8, some ⟨scheme41, [0, 9, 31, 30, 1, 37, 41, 17], addr41⟩⟩
  | 44 => ⟨8, some ⟨scheme44, [0, 9, 30, 21, 43, 18, 22], addr44⟩⟩
  | 45 => ⟨8, some ⟨scheme45, [0, 9, 1, 15, 21, 35, 30, 6, 41], addr45⟩⟩
  | 46 => ⟨8, some ⟨scheme46, [0, 9, 31, 15, 1, 42, 4, 2], addr46⟩⟩
  | 47 => ⟨8, some ⟨scheme47, [0, 9, 31, 11, 4, 13, 44], addr47⟩⟩
  | 50 => ⟨8, some ⟨scheme50, [0, 9, 10, 11, 24, 41, 12], addr50⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0, 1, 9, 10, 2, 11, 3, 4, 5, 12], addr52⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [0], addr54⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [0], addr55⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [0, 1, 10, 4, 9, 13, 14, 12, 15], addr56⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [0], addr58⟩⟩
  | 59 => ⟨12, some ⟨scheme59, [0, 1, 10, 4, 9, 16, 17], addr59⟩⟩
  | 60 => ⟨12, some ⟨scheme60, [0], addr60⟩⟩
  | 62 => ⟨12, some ⟨scheme62, [0, 9, 4, 14, 10, 13, 6], addr62⟩⟩
  | 63 => ⟨12, some ⟨scheme63, [2, 9, 4, 0, 1, 11, 7], addr63⟩⟩
  | 64 => ⟨12, some ⟨scheme64, [0], addr64⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x2110000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[1], [(5, 4), (4, 5), (5, 4), (2, 1), (1, 2), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot4_146
