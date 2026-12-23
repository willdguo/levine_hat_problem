import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_2256Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_2256

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_2256


namespace Levine.ChartWalshPrice.SignedPivot4_2256

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 2256 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_2256


namespace Levine.ChartWalshPrice.SignedPivot4_2256

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

abbrev addr1 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => match j with
      | 4 => 2
      | 14 => 4
      | _ => 0

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

abbrev addr3 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => match j with
      | 3 => 6
      | 13 => 7
      | _ => 0

abbrev scheme7 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_73e5f17bd7aae0af

def addr7 : ℕ → ℕ := fun j => match j with
      | 12 => 8
      | _ => 0

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

abbrev addr8 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme9 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0abb1d4c1a504c20

abbrev addr9 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme10 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1041d7e6ae7d474a

def addr10 : ℕ → ℕ := fun j => match j with
      | 11 => 10
      | _ => 0

abbrev scheme11 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_8405f811101fee93

def addr11 : ℕ → ℕ := fun j => match j with
      | 7 => 12
      | _ => 0

abbrev scheme14 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_203625f9b8f1155a

abbrev addr14 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme15 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_6ca3909b360bd5cb

def addr15 : ℕ → ℕ := fun j => match j with
      | 10 => 14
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
  | 1 => ⟨4, some ⟨scheme1, [13, 14, 15, 3, 16, 17, 18], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [13, 10, 16, 19, 20, 21], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [0, 13, 14, 8, 17], addr3⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [13, 0, 22, 23, 24], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [13, 0, 14, 16, 17], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [13, 5, 17, 16, 25, 26, 27], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [13, 11, 28, 22, 29, 30], addr9⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [13, 0, 17, 12, 31, 32, 33], addr10⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [13, 0, 34, 20, 31, 29, 24, 35], addr11⟩⟩
  | 14 => ⟨4, some ⟨scheme14, [13, 0, 9, 34, 25, 17, 31, 27, 36], addr14⟩⟩
  | 15 => ⟨4, some ⟨scheme15, [13, 0, 8, 22, 31, 29, 27, 37], addr15⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 13, 14, 15, 7, 16], addr16⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [0, 14, 17, 8, 18, 19], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0, 14, 13, 8, 20, 19], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [0, 17, 14, 19, 15], addr20⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [0, 14, 13, 5, 1, 21, 2], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [0, 14, 13, 9], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [0, 13, 8, 22, 14, 23], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [0, 13, 9, 15, 10, 14], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [0, 14, 13, 9, 24, 10], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [0, 13, 9, 5, 24, 18], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [0, 25, 2, 9, 26, 27, 22], addr28⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [0, 14, 5, 8, 26, 18, 20, 11], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [0, 25, 11, 14, 28, 5], addr32⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [0, 17, 5, 14, 21, 29, 30], addr36⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [0, 14, 25, 17, 31, 32, 33], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [0, 14, 19, 25, 23, 5, 15], addr39⟩⟩
  | 40 => ⟨8, some ⟨scheme40, [0, 14, 25, 5, 23, 12], addr40⟩⟩
  | 41 => ⟨8, some ⟨scheme41, [0, 27, 9, 5, 25, 31], addr41⟩⟩
  | 44 => ⟨8, some ⟨scheme44, [0, 14, 19, 10, 34, 12], addr44⟩⟩
  | 45 => ⟨8, some ⟨scheme45, [0, 14, 18, 8, 19, 31, 35], addr45⟩⟩
  | 46 => ⟨8, some ⟨scheme46, [0, 19, 9, 31, 5, 18, 25], addr46⟩⟩
  | 47 => ⟨8, some ⟨scheme47, [0, 13, 18, 9, 5, 30, 23], addr47⟩⟩
  | 50 => ⟨8, some ⟨scheme50, [0, 25, 9, 18, 2, 34], addr50⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0, 13, 1], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0, 2], addr52⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [0, 13, 3], addr54⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [0, 13, 4], addr55⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [5], addr56⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [5], addr58⟩⟩
  | 59 => ⟨12, some ⟨scheme59, [5], addr59⟩⟩
  | 60 => ⟨12, some ⟨scheme60, [5], addr60⟩⟩
  | 62 => ⟨12, some ⟨scheme62, [5], addr62⟩⟩
  | 63 => ⟨12, some ⟨scheme63, [0, 13, 6], addr63⟩⟩
  | 64 => ⟨12, some ⟨scheme64, [0, 2], addr64⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0xd]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[1], [(7, 4), (6, 4), (5, 4), (2, 1), (1, 2), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot4_2256


namespace Levine.ChartWalshPrice.SignedPivot4_2256

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 2256 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_2256
