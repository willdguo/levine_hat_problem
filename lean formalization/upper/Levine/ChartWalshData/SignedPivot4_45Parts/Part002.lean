import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_45Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_45

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 45) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_45


namespace Levine.ChartWalshPrice.SignedPivot4_45

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_45


namespace Levine.ChartWalshPrice.SignedPivot4_45

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 45 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_45


namespace Levine.ChartWalshPrice.SignedPivot4_45

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => match j with
      | 2 => 1
      | 6 => 2
      | 7 => 4
      | _ => 0

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => match j with
      | 5 => 6
      | 9 => 8
      | _ => 0

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

abbrev addr3 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => readGuide #[0xb0000000a0000000e000000000000000d0000000c00000000] (j % 8)

abbrev scheme7 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_73e5f17bd7aae0af

def addr7 : ℕ → ℕ := fun j => match j with
      | 9 => 16
      | 10 => 17
      | 12 => 18
      | _ => 0

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => match j with
      | 6 => 20
      | 10 => 22
      | _ => 0

abbrev scheme9 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0abb1d4c1a504c20

def addr9 : ℕ → ℕ := fun j => match j with
      | 1 => 24
      | 6 => 26
      | 12 => 28
      | _ => 0

abbrev scheme10 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1041d7e6ae7d474a

def addr10 : ℕ → ℕ := fun j => match j with
      | 1 => 30
      | 6 => 32
      | 10 => 34
      | _ => 0

abbrev scheme11 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_8405f811101fee93

def addr11 : ℕ → ℕ := fun j => match j with
      | 1 => 36
      | _ => 0

abbrev scheme14 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_203625f9b8f1155a

def addr14 : ℕ → ℕ := fun j => match j with
      | 2 => 38
      | 5 => 40
      | _ => 0

abbrev scheme15 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_6ca3909b360bd5cb

def addr15 : ℕ → ℕ := fun j => match j with
      | 5 => 42
      | 9 => 44
      | 10 => 45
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

abbrev addr50 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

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
  | 1 => ⟨4, some ⟨scheme1, [1, 9, 10], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [1, 9, 3, 11, 12], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [7, 9, 11, 13, 14], addr3⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [1, 9, 11], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [1, 9, 15, 10, 16], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [15, 11, 9, 8, 17], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [1, 9, 17, 15, 18], addr9⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [1, 9, 15], addr10⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [1, 9, 19, 7, 18, 17], addr11⟩⟩
  | 14 => ⟨4, some ⟨scheme14, [1, 9, 17, 12, 18], addr14⟩⟩
  | 15 => ⟨4, some ⟨scheme15, [1, 9, 18, 17, 20], addr15⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [1, 9, 3], addr16⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [1, 9, 10, 11], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [1, 10, 12], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [1, 10], addr20⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [1, 10, 11, 13], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [1, 10, 9, 6], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [1, 10, 14], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [1, 10, 14], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [1, 10, 14, 0], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [1, 10], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [1, 9, 11], addr28⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [1, 10, 14, 15], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [1, 10, 14], addr32⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [1, 10, 14, 0], addr36⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [1, 10, 14, 9], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [1, 10, 9, 14], addr39⟩⟩
  | 40 => ⟨8, some ⟨scheme40, [1, 10, 16, 7], addr40⟩⟩
  | 41 => ⟨8, some ⟨scheme41, [7, 9, 12], addr41⟩⟩
  | 44 => ⟨8, some ⟨scheme44, [7, 10, 1, 12], addr44⟩⟩
  | 45 => ⟨8, some ⟨scheme45, [1, 10, 17, 4], addr45⟩⟩
  | 46 => ⟨8, some ⟨scheme46, [1, 10, 12, 4], addr46⟩⟩
  | 47 => ⟨8, some ⟨scheme47, [7, 10, 1], addr47⟩⟩
  | 50 => ⟨8, some ⟨scheme50, [1, 9], addr50⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0], addr52⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [0], addr54⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [0], addr55⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [0], addr56⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [0], addr58⟩⟩
  | 59 => ⟨12, some ⟨scheme59, [1, 9, 10], addr59⟩⟩
  | 60 => ⟨12, some ⟨scheme60, [1, 2, 10, 9, 0, 3], addr60⟩⟩
  | 62 => ⟨12, some ⟨scheme62, [1, 10, 4], addr62⟩⟩
  | 63 => ⟨12, some ⟨scheme63, [1, 11], addr63⟩⟩
  | 64 => ⟨12, some ⟨scheme64, [1, 10, 5], addr64⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x2f0000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[1], [(5, 4), (4, 5), (5, 4), (2, 1), (1, 2), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot4_45
