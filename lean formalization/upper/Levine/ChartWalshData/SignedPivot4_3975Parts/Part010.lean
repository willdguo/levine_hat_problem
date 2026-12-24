import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_3975Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot4_3975

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 3975) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_3975


namespace Levine.ChartWalshPrice.SignedPivot4_3975

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_3975


namespace Levine.ChartWalshPrice.SignedPivot4_3975

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 3975 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_3975


namespace Levine.ChartWalshPrice.SignedPivot4_3975

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => match j with
      | 3 => 30
      | 11 => 2
      | _ => 0

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => match j with
      | 9 => 4106
      | _ => 0

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => match j with
      | 1 => 4118
      | _ => 0

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

def addr4 : ℕ → ℕ := fun j => match j with
      | 3 => 4110
      | 8 => 4
      | _ => 0

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

def addr5 : ℕ → ℕ := fun j => match j with
      | 8 => 8
      | 10 => 14
      | 11 => 4126
      | _ => 0

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => match j with
      | 1 => 26
      | 12 => 12
      | _ => 0

abbrev scheme7 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_73e5f17bd7aae0af

def addr7 : ℕ → ℕ := fun j => match j with
      | 9 => 22
      | 15 => 16
      | _ => 0

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => match j with
      | 3 => 4098
      | 8 => 20
      | 12 => 10
      | _ => 0

abbrev scheme9 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0abb1d4c1a504c20

def addr9 : ℕ → ℕ := fun j => match j with
      | 8 => 24
      | 10 => 28
      | _ => 0

abbrev scheme10 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1041d7e6ae7d474a

abbrev addr10 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme11 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_8405f811101fee93

def addr11 : ℕ → ℕ := fun j => match j with
      | 15 => 6
      | _ => 0

abbrev scheme12 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_25b6b54486d09a97

def addr12 : ℕ → ℕ := fun j => match j with
      | 3 => 18
      | 4 => 32
      | 10 => 4122
      | _ => 0

abbrev scheme13 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_f136ed4dba154a55

def addr13 : ℕ → ℕ := fun j => match j with
      | 1 => 36
      | 15 => 40
      | _ => 0

abbrev scheme14 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_203625f9b8f1155a

def addr14 : ℕ → ℕ := fun j => match j with
      | 9 => 4114
      | 10 => 44
      | _ => 0

abbrev scheme15 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_6ca3909b360bd5cb

def addr15 : ℕ → ℕ := fun j => match j with
      | 1 => 4102
      | 12 => 48
      | _ => 0

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme17 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a39c90b5ae0b293c

abbrev addr17 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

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

abbrev addr24 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme25 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f407f483a407cf4b

abbrev addr25 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme26 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_74ab85ec4769ea72

abbrev addr26 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme27 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a128111b2dc637fd

abbrev addr27 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme28 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f24af0217d1636eb

abbrev addr28 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme29 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e0dd8b5ee572a8c2

abbrev addr29 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme30 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_398f3527509ffb0c

abbrev addr30 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme31 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_868b66ce4c3315e2

abbrev addr31 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme32 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_31d0a63780a3ccca

abbrev addr32 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme33 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_883b64c796d9f3ec

abbrev addr33 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme34 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_637570acdb055283

abbrev addr34 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme35 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_881dbb44acb94192

abbrev addr35 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme36 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b253186a028ec7ff

abbrev addr36 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme37 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b322b982bf2eeb1a

abbrev addr37 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme38 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_ff904a991bca8209

abbrev addr38 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme39 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_dde25466afecee27

abbrev addr39 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme40 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_139f402765a2ec50

abbrev addr40 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme41 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_eb14a9ed75c0252c

abbrev addr41 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme42 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e075e54caf3f06ad

abbrev addr42 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme43 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f55a2996f543bf1e

abbrev addr43 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme44 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_65c90a218861fe5f

abbrev addr44 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme45 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a7aa897fa89a2339

abbrev addr45 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme46 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_d9cfe220d462cdf9

abbrev addr46 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme47 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_9953afa94d668d96

abbrev addr47 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme48 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_d6b992f07b5a2046

abbrev addr48 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme49 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_59339bc3a06abb6f

abbrev addr49 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme50 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7d424a298d87e5aa

abbrev addr50 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [0, 12, 5, 13, 14, 15, 16], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [0, 12, 16, 3, 10, 17], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [0, 12, 18], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [0, 12, 5, 19, 17], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [0, 12, 18], addr5⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [10, 18, 12, 20], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [5, 12, 16, 21], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [0, 12, 11, 22], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [5, 18, 12, 17], addr9⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [0, 12, 18, 10, 20, 13], addr10⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [0, 12, 20, 23], addr11⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [24, 5, 13, 18, 25], addr12⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [0, 12, 2, 20], addr13⟩⟩
  | 14 => ⟨4, some ⟨scheme14, [0, 5, 12, 26], addr14⟩⟩
  | 15 => ⟨4, some ⟨scheme15, [0, 18, 12, 27], addr15⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 12, 1], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [0, 12, 2], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [0, 12, 13, 14], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0, 12, 13], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [0, 12, 13, 3, 15], addr20⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [0, 12, 13, 4], addr21⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [0, 13, 12, 16], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [0, 13, 2, 12], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [0, 12, 13, 17], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [0, 12, 13], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [0, 12, 13, 18, 5], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [0, 12, 14], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [0, 12, 2], addr28⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [5, 12, 0, 16, 19, 6, 2], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [5, 13, 20, 12, 21, 0, 7, 22, 23], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [5, 12, 0, 6, 17, 13, 22], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [5, 12, 0, 13, 19, 8, 16, 24], addr32⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [0, 13, 17, 2], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [0, 12, 13, 2], addr34⟩⟩
  | 35 => ⟨8, some ⟨scheme35, [0, 12, 14, 19], addr35⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [0, 12, 3, 14, 19], addr36⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [5, 12, 20, 24, 9, 25], addr37⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [0, 13, 17, 12], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [0, 12, 13, 19], addr39⟩⟩
  | 40 => ⟨8, some ⟨scheme40, [0, 12, 13, 14], addr40⟩⟩
  | 41 => ⟨8, some ⟨scheme41, [0, 13, 20], addr41⟩⟩
  | 42 => ⟨8, some ⟨scheme42, [5, 12, 0, 14, 26, 27], addr42⟩⟩
  | 43 => ⟨8, some ⟨scheme43, [0, 12, 13, 2], addr43⟩⟩
  | 44 => ⟨8, some ⟨scheme44, [0, 13, 20, 10], addr44⟩⟩
  | 45 => ⟨8, some ⟨scheme45, [0, 13, 12, 20], addr45⟩⟩
  | 46 => ⟨8, some ⟨scheme46, [0, 12, 13], addr46⟩⟩
  | 47 => ⟨8, some ⟨scheme47, [0, 12, 19], addr47⟩⟩
  | 48 => ⟨8, some ⟨scheme48, [5, 20, 13, 0, 17], addr48⟩⟩
  | 49 => ⟨8, some ⟨scheme49, [0, 12, 13], addr49⟩⟩
  | 50 => ⟨8, some ⟨scheme50, [0, 13, 12], addr50⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x20030000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

end Levine.ChartWalshPrice.SignedPivot4_3975
