import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_2571Parts.Part010

namespace Levine.ChartWalshPrice.SignedPivot4_2571

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 2571) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_2571


namespace Levine.ChartWalshPrice.SignedPivot4_2571

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_2571


namespace Levine.ChartWalshPrice.SignedPivot4_2571

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 2571 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_2571


namespace Levine.ChartWalshPrice.SignedPivot4_2571

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => match j with
      | 1 => 8194
      | 4 => 4
      | 10 => 12310
      | _ => 0

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => match j with
      | 3 => 8
      | 5 => 12290
      | 14 => 8202
      | _ => 0

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => match j with
      | 2 => 8226
      | 9 => 12322
      | _ => 0

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

def addr4 : ℕ → ℕ := fun j => readGuide #[0x14000000100000203a0000301a00000000000000000000000c] (j % 8)

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

def addr5 : ℕ → ℕ := fun j => match j with
      | 7 => 12294
      | 10 => 24
      | _ => 0

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => match j with
      | 3 => 8230
      | 4 => 28
      | 13 => 32
      | _ => 0

abbrev scheme7 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_73e5f17bd7aae0af

def addr7 : ℕ → ℕ := fun j => match j with
      | 4 => 8206
      | 9 => 36
      | 15 => 8246
      | _ => 0

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => match j with
      | 4 => 40
      | 6 => 12298
      | 13 => 8234
      | _ => 0

abbrev scheme9 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0abb1d4c1a504c20

def addr9 : ℕ → ℕ := fun j => match j with
      | 1 => 8210
      | 4 => 44
      | 7 => 48
      | 10 => 12326
      | _ => 0

abbrev scheme10 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1041d7e6ae7d474a

def addr10 : ℕ → ℕ := fun j => match j with
      | 3 => 8238
      | 4 => 52
      | 5 => 12330
      | 14 => 8198
      | _ => 0

abbrev scheme11 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_8405f811101fee93

def addr11 : ℕ → ℕ := fun j => match j with
      | 9 => 12302
      | _ => 0

abbrev scheme12 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_25b6b54486d09a97

def addr12 : ℕ → ℕ := fun j => match j with
      | 11 => 12306
      | 13 => 8254
      | _ => 0

abbrev scheme13 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_f136ed4dba154a55

def addr13 : ℕ → ℕ := fun j => match j with
      | 7 => 12318
      | 10 => 56
      | _ => 0

abbrev scheme14 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_203625f9b8f1155a

def addr14 : ℕ → ℕ := fun j => match j with
      | 3 => 8214
      | 14 => 8218
      | _ => 0

abbrev scheme15 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_6ca3909b360bd5cb

def addr15 : ℕ → ℕ := fun j => match j with
      | 4 => 8222
      | 9 => 60
      | 15 => 8242
      | _ => 0

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme17 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a39c90b5ae0b293c

def addr17 : ℕ → ℕ := fun j => match j with
      | 37 => 34
      | 70 => 4098
      | 79 => 4106
      | _ => 0

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

def addr18 : ℕ → ℕ := fun j => match j with
      | 73 => 4102
      | _ => 0

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

def addr19 : ℕ → ℕ := fun j => match j with
      | 118 => 38
      | _ => 0

abbrev scheme20 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e3c33c55f7329820

def addr20 : ℕ → ℕ := fun j => match j with
      | 41 => 10
      | 69 => 4110
      | _ => 0

abbrev scheme21 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0e4c878e0170700a

abbrev addr21 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme22 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0ca117e94f8d8a5f

def addr22 : ℕ → ℕ := fun j => match j with
      | 26 => 42
      | _ => 0

abbrev scheme23 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_35e142cadf29a663

def addr23 : ℕ → ℕ := fun j => match j with
      | 245 => 2
      | _ => 0

abbrev scheme24 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a34a3bf8e3abf0bf

def addr24 : ℕ → ℕ := fun j => match j with
      | 245 => 26
      | _ => 0

abbrev scheme25 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f407f483a407cf4b

abbrev addr25 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme26 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_74ab85ec4769ea72

def addr26 : ℕ → ℕ := fun j => match j with
      | 246 => 78
      | _ => 0

abbrev scheme27 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a128111b2dc637fd

abbrev addr27 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme28 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f24af0217d1636eb

abbrev addr28 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme29 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e0dd8b5ee572a8c2

def addr29 : ℕ → ℕ := fun j => match j with
      | 146 => 14
      | 155 => 58
      | 212 => 4114
      | _ => 0

abbrev scheme30 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_398f3527509ffb0c

abbrev addr30 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme31 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_868b66ce4c3315e2

def addr31 : ℕ → ℕ := fun j => match j with
      | 161 => 46
      | _ => 0

abbrev scheme32 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_31d0a63780a3ccca

def addr32 : ℕ → ℕ := fun j => match j with
      | 155 => 50
      | _ => 0

abbrev scheme33 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_883b64c796d9f3ec

abbrev addr33 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme34 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_637570acdb055283

abbrev addr34 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme35 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_881dbb44acb94192

abbrev addr35 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme36 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b253186a028ec7ff

abbrev addr36 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme37 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b322b982bf2eeb1a

def addr37 : ℕ → ℕ := fun j => match j with
      | 37 => 66
      | _ => 0

abbrev scheme38 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_ff904a991bca8209

def addr38 : ℕ → ℕ := fun j => match j with
      | 97 => 70
      | _ => 0

abbrev scheme39 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_dde25466afecee27

def addr39 : ℕ → ℕ := fun j => match j with
      | 171 => 18
      | _ => 0

abbrev scheme40 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_139f402765a2ec50

def addr40 : ℕ → ℕ := fun j => readGuide #[0x10160000000000000000000000000000101a00000000000000360000003e0000101e0000000000000000000000000000000000000000000010220000004a00000000] (j % 18)

abbrev scheme41 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_eb14a9ed75c0252c

abbrev addr41 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme42 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e075e54caf3f06ad

def addr42 : ℕ → ℕ := fun j => match j with
      | 37 => 30
      | 181 => 6
      | _ => 0

abbrev scheme43 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f55a2996f543bf1e

def addr43 : ℕ → ℕ := fun j => match j with
      | 118 => 22
      | _ => 0

abbrev scheme44 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_65c90a218861fe5f

abbrev addr44 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme45 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a7aa897fa89a2339

abbrev addr45 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme46 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_d9cfe220d462cdf9

abbrev addr46 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme47 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_9953afa94d668d96

def addr47 : ℕ → ℕ := fun j => match j with
      | 180 => 4134
      | _ => 0

abbrev scheme48 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_d6b992f07b5a2046

abbrev addr48 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme49 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_59339bc3a06abb6f

abbrev addr49 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme50 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7d424a298d87e5aa

abbrev addr50 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [7, 0, 8, 9, 10], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [7, 0, 10, 11, 12, 13], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [0, 7, 8, 10, 14], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [7, 0, 4, 10, 15], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [0, 7, 12, 10, 16], addr5⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [7, 0, 15, 12, 6], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [7, 0, 16, 12, 14], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [7, 0, 9, 15, 10, 17], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [7, 0, 18, 19], addr9⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [7, 0, 11, 9, 13], addr10⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [2, 7, 18, 0, 19], addr11⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [7, 0, 15, 19, 13, 20], addr12⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [0, 7, 12, 21, 22], addr13⟩⟩
  | 14 => ⟨4, some ⟨scheme14, [7, 0, 15, 13, 20], addr14⟩⟩
  | 15 => ⟨4, some ⟨scheme15, [7, 0, 21, 22, 9], addr15⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 7, 8, 9, 10], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [0, 7, 1, 11, 12, 13, 14, 2, 15], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [0, 1, 7, 13, 16, 17, 18], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0, 11, 7, 19, 17], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [0, 1, 11, 7, 9, 16, 13, 20], addr20⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [0, 11, 7, 21], addr21⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [0, 11, 7, 22, 19], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [0, 7, 20], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [0, 11, 7, 22, 8, 1], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [0, 11, 12, 8, 23], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [0, 11, 8, 7, 22], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [0, 18, 7, 16], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [0, 7, 24, 25], addr28⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [0, 1, 7, 22, 26, 27, 28, 29, 30], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [0, 11, 19, 7], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [0, 11, 22, 19, 24, 27], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [0, 11, 22, 23, 28], addr32⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [0, 11, 7, 12], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [0, 1, 7, 11, 31, 10, 32, 33, 3], addr34⟩⟩
  | 35 => ⟨8, some ⟨scheme35, [0, 11, 12, 28, 9], addr35⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [0, 18, 7], addr36⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [0, 7, 22, 18], addr37⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [0, 7, 22, 9], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [0, 11, 22, 28], addr39⟩⟩
  | 40 => ⟨8, some ⟨scheme40, [0, 1, 7, 4, 20, 26, 34, 18, 14, 22, 5, 35, 36], addr40⟩⟩
  | 41 => ⟨8, some ⟨scheme41, [0, 7, 22, 23, 28], addr41⟩⟩
  | 42 => ⟨8, some ⟨scheme42, [0, 11, 7, 22, 27], addr42⟩⟩
  | 43 => ⟨8, some ⟨scheme43, [0, 7, 22, 23, 9], addr43⟩⟩
  | 44 => ⟨8, some ⟨scheme44, [0, 11, 18, 37, 38], addr44⟩⟩
  | 45 => ⟨8, some ⟨scheme45, [0, 7, 22], addr45⟩⟩
  | 46 => ⟨8, some ⟨scheme46, [0, 7, 18, 9, 12, 25], addr46⟩⟩
  | 47 => ⟨8, some ⟨scheme47, [0, 1, 7, 21, 2, 39, 18, 31, 33], addr47⟩⟩
  | 48 => ⟨8, some ⟨scheme48, [0, 11, 23, 22], addr48⟩⟩
  | 49 => ⟨8, some ⟨scheme49, [0, 7, 27], addr49⟩⟩
  | 50 => ⟨8, some ⟨scheme50, [0, 7, 22, 18], addr50⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x410000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

end Levine.ChartWalshPrice.SignedPivot4_2571
