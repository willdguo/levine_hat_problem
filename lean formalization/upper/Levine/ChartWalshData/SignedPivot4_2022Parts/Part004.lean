import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_2022Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_2022

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_2022


namespace Levine.ChartWalshPrice.SignedPivot4_2022

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 2022 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_2022


namespace Levine.ChartWalshPrice.SignedPivot4_2022

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => readGuide #[0x8000000100000000e0000000c000000000000000a00000000] (j % 7)

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => readGuide #[0x14000000120000001a000000000000001800000016] (j % 8)

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => match j with
      | 12 => 28
      | _ => 0

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => match j with
      | 12 => 30
      | 15 => 32
      | _ => 0

abbrev scheme7 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_73e5f17bd7aae0af

def addr7 : ℕ → ℕ := fun j => match j with
      | 5 => 34
      | 10 => 36
      | _ => 0

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => match j with
      | 1 => 38
      | 15 => 39
      | _ => 0

abbrev scheme9 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0abb1d4c1a504c20

def addr9 : ℕ → ℕ := fun j => match j with
      | 5 => 40
      | 9 => 42
      | 11 => 41
      | _ => 0

abbrev scheme10 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1041d7e6ae7d474a

def addr10 : ℕ → ℕ := fun j => match j with
      | 6 => 44
      | 7 => 46
      | _ => 0

abbrev scheme11 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_8405f811101fee93

def addr11 : ℕ → ℕ := fun j => match j with
      | 2 => 48
      | 11 => 50
      | 12 => 52
      | _ => 0

abbrev scheme14 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_203625f9b8f1155a

def addr14 : ℕ → ℕ := fun j => readGuide #[0x3700000038000000000000003c000000000000003a0000003600000000] (j % 8)

abbrev scheme15 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_6ca3909b360bd5cb

def addr15 : ℕ → ℕ := fun j => readGuide #[0x3e000000440000003f000000420000000000000040] (j % 8)

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

abbrev addr18 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme20 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e3c33c55f7329820

abbrev addr20 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme22 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0ca117e94f8d8a5f

abbrev addr22 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme23 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_35e142cadf29a663

abbrev addr23 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme24 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a34a3bf8e3abf0bf

abbrev addr24 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme25 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f407f483a407cf4b

abbrev addr25 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme26 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_74ab85ec4769ea72

abbrev addr26 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme27 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a128111b2dc637fd

abbrev addr27 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme28 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f24af0217d1636eb

abbrev addr28 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme31 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_868b66ce4c3315e2

abbrev addr31 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme32 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_31d0a63780a3ccca

abbrev addr32 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme36 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b253186a028ec7ff

abbrev addr36 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme38 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_ff904a991bca8209

abbrev addr38 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme39 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_dde25466afecee27

abbrev addr39 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme40 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_139f402765a2ec50

abbrev addr40 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme41 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_eb14a9ed75c0252c

abbrev addr41 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme44 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_65c90a218861fe5f

abbrev addr44 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme45 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a7aa897fa89a2339

abbrev addr45 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme46 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_d9cfe220d462cdf9

abbrev addr46 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme47 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_9953afa94d668d96

def addr47 : ℕ → ℕ := fun j => match j with
      | 248 => 2
      | _ => 0

abbrev scheme50 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7d424a298d87e5aa

def addr50 : ℕ → ℕ := fun j => match j with
      | 140 => 4
      | 248 => 6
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

abbrev scheme59 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_ea831c778923dd1d

abbrev addr59 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme60 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_92a0b87bc05db073

abbrev addr60 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme62 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e665ce405d1e3da5

abbrev addr62 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme63 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e21cc90f1cb3b15c

abbrev addr63 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme64 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_dbde4308a1e176d1

abbrev addr64 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [18, 1, 19, 20, 21, 22], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [18, 23, 9, 20, 24, 25, 26], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [10, 27, 19, 28, 29, 30], addr3⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [14, 23, 19, 21, 28, 31, 32, 33], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [18, 13, 32, 23, 20, 34, 35], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [18, 3, 36, 20, 23, 37, 38], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [1, 23, 18, 19, 32, 26, 29], addr9⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [23, 1, 32, 24, 21, 27, 29, 39], addr10⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [36, 18, 9, 20, 19, 21, 34, 26], addr11⟩⟩
  | 14 => ⟨4, some ⟨scheme14, [36, 18, 9, 20, 37, 34, 38], addr14⟩⟩
  | 15 => ⟨4, some ⟨scheme15, [19, 9, 39, 32, 21, 18, 27, 26], addr15⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 18, 2, 19, 20, 21, 4, 22, 23, 24], addr16⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [0, 18, 25, 9, 26, 27, 10, 28], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0, 18, 29, 30], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [0, 18, 29, 19, 11, 31], addr20⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [0, 18, 29, 1, 19, 32, 11, 21, 33], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [0, 18, 3, 19, 23, 34, 21], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [0, 18, 29, 26, 35, 2, 19, 36], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [0, 18, 29, 1, 25, 34], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [18, 3, 21, 10, 29, 37], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [0, 18, 19, 31, 33, 25, 38, 21, 39, 40], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [0, 18, 21, 31, 38, 1, 41, 26, 19, 12, 42], addr28⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [0, 18, 26, 43, 44, 34], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [0, 18, 11, 31, 43, 38, 45, 21], addr32⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [0, 18, 9, 25, 46, 47, 33, 21, 48, 23], addr36⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [0, 18, 3, 29, 38, 49, 46, 33, 48], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [0, 31, 26, 47, 13, 1, 39, 21, 50], addr39⟩⟩
  | 40 => ⟨8, some ⟨scheme40, [0, 18, 29, 26, 50, 41, 1, 36, 19, 51, 6, 21, 52], addr40⟩⟩
  | 41 => ⟨8, some ⟨scheme41, [0, 18, 3, 29, 21, 47, 53, 39, 26, 19, 25, 14, 54, 55], addr41⟩⟩
  | 44 => ⟨8, some ⟨scheme44, [14, 18, 11, 32, 21, 2, 45, 38, 50, 15, 16, 56], addr44⟩⟩
  | 45 => ⟨8, some ⟨scheme45, [18, 1, 21, 9, 0, 11, 44, 50], addr45⟩⟩
  | 46 => ⟨8, some ⟨scheme46, [18, 3, 21, 16, 33, 4, 50, 57, 0, 58], addr46⟩⟩
  | 47 => ⟨8, some ⟨scheme47, [14, 18, 21, 2, 47, 42, 50, 59, 52, 51, 60, 3, 43, 17, 61, 62], addr47⟩⟩
  | 50 => ⟨8, some ⟨scheme50, [14, 18, 1, 21, 0, 19, 29, 3, 63, 54, 41, 52, 62, 51, 50, 64, 65, 66, 67], addr50⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0, 1, 18, 2], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0, 19, 20, 3, 21], addr52⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [0, 3, 20], addr54⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [0, 20, 1, 19], addr55⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [0, 4, 20, 18, 1], addr56⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [0, 19, 5, 18], addr58⟩⟩
  | 59 => ⟨12, some ⟨scheme59, [0, 19, 6, 20, 3, 21, 4], addr59⟩⟩
  | 60 => ⟨12, some ⟨scheme60, [19, 6, 1, 20], addr60⟩⟩
  | 62 => ⟨12, some ⟨scheme62, [0, 20, 6, 22], addr62⟩⟩
  | 63 => ⟨12, some ⟨scheme63, [0, 23, 6, 24, 7, 8, 25, 1, 26], addr63⟩⟩
  | 64 => ⟨12, some ⟨scheme64, [3, 0, 2, 27, 20], addr64⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x470000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[1], [(7, 4), (6, 4), (5, 4), (2, 1), (1, 2), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot4_2022


namespace Levine.ChartWalshPrice.SignedPivot4_2022

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 2022 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_2022
