import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_2285Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot4_2285

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 2285) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_2285


namespace Levine.ChartWalshPrice.SignedPivot4_2285

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_2285


namespace Levine.ChartWalshPrice.SignedPivot4_2285

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 2285 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_2285


namespace Levine.ChartWalshPrice.SignedPivot4_2285

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => match j with
      | 4 => 16
      | 11 => 24
      | 13 => 25
      | _ => 0

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => match j with
      | 4 => 32
      | 9 => 40
      | _ => 0

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => match j with
      | 4 => 48
      | 14 => 56
      | _ => 0

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => match j with
      | 1 => 64
      | 9 => 72
      | _ => 0

abbrev scheme7 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_73e5f17bd7aae0af

def addr7 : ℕ → ℕ := fun j => match j with
      | 4 => 80
      | 11 => 88
      | _ => 0

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => match j with
      | 12 => 96
      | _ => 0

abbrev scheme9 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0abb1d4c1a504c20

abbrev addr9 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme10 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1041d7e6ae7d474a

def addr10 : ℕ → ℕ := fun j => match j with
      | 3 => 104
      | 9 => 112
      | 12 => 120
      | _ => 0

abbrev scheme11 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_8405f811101fee93

def addr11 : ℕ → ℕ := fun j => match j with
      | 7 => 128
      | 12 => 136
      | _ => 0

abbrev scheme14 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_203625f9b8f1155a

def addr14 : ℕ → ℕ := fun j => match j with
      | 6 => 144
      | 12 => 152
      | _ => 0

abbrev scheme15 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_6ca3909b360bd5cb

def addr15 : ℕ → ℕ := fun j => match j with
      | 2 => 160
      | 12 => 168
      | _ => 0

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

abbrev addr47 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme50 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7d424a298d87e5aa

def addr50 : ℕ → ℕ := fun j => match j with
      | 1 => 4
      | 7 => 5
      | 248 => 8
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
  | 1 => ⟨4, some ⟨scheme1, [12, 0, 13, 4, 14, 15, 16], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [14, 0, 13, 4, 12, 17, 18, 19], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [12, 11, 16, 20, 21], addr3⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [5, 12, 13, 19, 22], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [5, 12, 16, 20, 13], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [12, 7, 23, 14, 13, 18, 24], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [1, 14, 13, 22, 25, 12], addr9⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [12, 0, 26, 5, 23], addr10⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [14, 0, 12, 24, 25, 13, 22, 27, 28], addr11⟩⟩
  | 14 => ⟨4, some ⟨scheme14, [12, 0, 23, 1, 14, 24, 16, 13], addr14⟩⟩
  | 15 => ⟨4, some ⟨scheme15, [0, 12, 25, 4, 23, 21], addr15⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [1, 12, 13, 0, 14, 15], addr16⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [1, 12, 15, 5, 16, 0, 17], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [1, 12, 18, 16], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [1, 12, 19, 0, 4], addr20⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [1, 12, 14, 0, 15, 19, 4, 6], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [1, 12, 13, 14, 0, 7, 16], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [1, 12, 0, 16, 20], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [1, 12, 20, 0, 16, 18], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [1, 12, 20, 0, 21, 19, 22], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [1, 12, 20, 7, 23, 0, 24, 25], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [1, 20, 0, 14, 12, 19, 8, 21, 9, 26], addr28⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [1, 12, 20, 0, 7, 27, 28, 14], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [1, 12, 4, 20, 0, 26, 29, 10, 30, 31], addr32⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [1, 12, 19, 0, 30, 32, 28, 11], addr36⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [1, 12, 14, 33, 0, 28, 34], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [1, 12, 20, 35, 0], addr39⟩⟩
  | 40 => ⟨8, some ⟨scheme40, [1, 20, 12, 7, 23, 0], addr40⟩⟩
  | 41 => ⟨8, some ⟨scheme41, [1, 12, 14, 0, 20, 36], addr41⟩⟩
  | 44 => ⟨8, some ⟨scheme44, [1, 12, 14, 23], addr44⟩⟩
  | 45 => ⟨8, some ⟨scheme45, [1, 12, 14, 37, 0], addr45⟩⟩
  | 46 => ⟨8, some ⟨scheme46, [1, 12, 20, 0, 38, 25], addr46⟩⟩
  | 47 => ⟨8, some ⟨scheme47, [1, 20, 19, 12, 13, 35, 32], addr47⟩⟩
  | 50 => ⟨8, some ⟨scheme50, [1, 20, 0, 14, 36, 39, 34, 40], addr50⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0], addr52⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [0], addr54⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [0], addr55⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [0], addr56⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [0], addr58⟩⟩
  | 59 => ⟨12, some ⟨scheme59, [0, 1, 12], addr59⟩⟩
  | 60 => ⟨12, some ⟨scheme60, [1, 0, 12, 2, 3], addr60⟩⟩
  | 62 => ⟨12, some ⟨scheme62, [1, 0, 13], addr62⟩⟩
  | 63 => ⟨12, some ⟨scheme63, [1, 12, 14], addr63⟩⟩
  | 64 => ⟨12, some ⟨scheme64, [1, 15, 4], addr64⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0xb10000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[1], [(6, 4), (5, 4), (2, 1), (1, 2), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot4_2285
