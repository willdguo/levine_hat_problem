import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_2593Parts.Part011

namespace Levine.ChartWalshPrice.SignedPivot4_2593

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 2593) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_2593


namespace Levine.ChartWalshPrice.SignedPivot4_2593

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_2593


namespace Levine.ChartWalshPrice.SignedPivot4_2593

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 2593 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_2593


namespace Levine.ChartWalshPrice.SignedPivot4_2593

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => match j with
      | 1 => 8202
      | _ => 0

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => match j with
      | 3 => 4
      | 6 => 12298
      | 13 => 8226
      | _ => 0

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

abbrev addr3 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

def addr4 : ℕ → ℕ := fun j => match j with
      | 11 => 8194
      | _ => 0

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

abbrev addr5 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => match j with
      | 3 => 12290
      | _ => 0

abbrev scheme7 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_73e5f17bd7aae0af

def addr7 : ℕ → ℕ := fun j => match j with
      | 7 => 12306
      | 9 => 8
      | _ => 0

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => match j with
      | 3 => 8206
      | 6 => 12294
      | 13 => 8210
      | _ => 0

abbrev scheme9 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0abb1d4c1a504c20

def addr9 : ℕ → ℕ := fun j => match j with
      | 2 => 12314
      | _ => 0

abbrev scheme10 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1041d7e6ae7d474a

def addr10 : ℕ → ℕ := fun j => match j with
      | 5 => 12318
      | 14 => 8198
      | _ => 0

abbrev scheme11 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_8405f811101fee93

def addr11 : ℕ → ℕ := fun j => match j with
      | 15 => 12
      | _ => 0

abbrev scheme12 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_25b6b54486d09a97

def addr12 : ℕ → ℕ := fun j => match j with
      | 3 => 12310
      | 6 => 8214
      | _ => 0

abbrev scheme13 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_f136ed4dba154a55

def addr13 : ℕ → ℕ := fun j => match j with
      | 2 => 16386
      | 7 => 12302
      | 9 => 16
      | _ => 0

abbrev scheme14 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_203625f9b8f1155a

def addr14 : ℕ → ℕ := fun j => match j with
      | 5 => 8218
      | 11 => 8222
      | _ => 0

abbrev scheme15 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_6ca3909b360bd5cb

def addr15 : ℕ → ℕ := fun j => match j with
      | 1 => 8230
      | 10 => 20
      | 15 => 16390
      | _ => 0

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme17 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a39c90b5ae0b293c

abbrev addr17 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

def addr18 : ℕ → ℕ := fun j => match j with
      | 178 => 2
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

def addr24 : ℕ → ℕ := fun j => match j with
      | 39 => 4098
      | 50 => 6
      | 103 => 4102
      | _ => 0

abbrev scheme25 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f407f483a407cf4b

def addr25 : ℕ → ℕ := fun j => match j with
      | 38 => 18
      | _ => 0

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

def addr31 : ℕ → ℕ := fun j => match j with
      | 18 => 4106
      | 82 => 4110
      | 233 => 10
      | _ => 0

abbrev scheme32 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_31d0a63780a3ccca

abbrev addr32 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme33 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_883b64c796d9f3ec

abbrev addr33 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme34 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_637570acdb055283

def addr34 : ℕ → ℕ := fun j => match j with
      | 35 => 14
      | _ => 0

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

def addr45 : ℕ → ℕ := fun j => match j with
      | 39 => 4118
      | _ => 0

abbrev scheme46 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_d9cfe220d462cdf9

abbrev addr46 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme47 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_9953afa94d668d96

abbrev addr47 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme48 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_d6b992f07b5a2046

abbrev addr48 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme49 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_59339bc3a06abb6f

def addr49 : ℕ → ℕ := fun j => match j with
      | 114 => 4114
      | _ => 0

abbrev scheme50 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7d424a298d87e5aa

abbrev addr50 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [5, 14, 15], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [16, 0, 17], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [16, 6, 14, 8], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [16, 0, 18, 14], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [6, 16, 18, 19], addr5⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [16, 0, 18, 14], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [17, 0, 16], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [16, 0, 15, 20], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [16, 0, 18, 7], addr9⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [15, 0, 14, 21], addr10⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [18, 0, 16, 13], addr11⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [17, 0, 22], addr12⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [16, 0, 15, 14], addr13⟩⟩
  | 14 => ⟨4, some ⟨scheme14, [17, 0, 23], addr14⟩⟩
  | 15 => ⟨4, some ⟨scheme15, [22, 0, 18, 15], addr15⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 14, 1, 15, 2], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [0, 14, 2], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [0, 14, 15, 16], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0, 14, 3, 17], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [0, 14, 16, 15], addr20⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [0, 14, 18], addr21⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [0, 14, 15, 2], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [14, 4, 15, 5, 19, 16], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [0, 14, 15, 20, 6], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [6, 15, 21, 1, 16], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [0, 14, 5, 15, 4], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [6, 21, 7, 15, 16], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [0, 14, 4], addr28⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [0, 14, 6, 5, 16], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [6, 21, 15, 5, 17], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [0, 14, 17, 4, 20], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [0, 14, 4, 6], addr32⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [0, 14, 18], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [21, 15, 8, 16, 9], addr34⟩⟩
  | 35 => ⟨8, some ⟨scheme35, [0, 14, 16, 8, 20], addr35⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [0, 14, 16, 8, 15], addr36⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [0, 14, 16, 15], addr37⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [0, 14, 15, 6, 8, 17], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [8, 21, 5, 15, 10], addr39⟩⟩
  | 40 => ⟨8, some ⟨scheme40, [14, 5, 6, 16], addr40⟩⟩
  | 41 => ⟨8, some ⟨scheme41, [0, 14, 10], addr41⟩⟩
  | 42 => ⟨8, some ⟨scheme42, [0, 14, 15, 22, 23], addr42⟩⟩
  | 43 => ⟨8, some ⟨scheme43, [0, 14, 1, 24], addr43⟩⟩
  | 44 => ⟨8, some ⟨scheme44, [0, 14, 25, 8, 15], addr44⟩⟩
  | 45 => ⟨8, some ⟨scheme45, [21, 3, 5, 4], addr45⟩⟩
  | 46 => ⟨8, some ⟨scheme46, [0, 14, 3, 11], addr46⟩⟩
  | 47 => ⟨8, some ⟨scheme47, [0, 14, 12], addr47⟩⟩
  | 48 => ⟨8, some ⟨scheme48, [21, 12, 4], addr48⟩⟩
  | 49 => ⟨8, some ⟨scheme49, [0, 14, 16, 8], addr49⟩⟩
  | 50 => ⟨8, some ⟨scheme50, [0, 14, 12], addr50⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x190000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

end Levine.ChartWalshPrice.SignedPivot4_2593
