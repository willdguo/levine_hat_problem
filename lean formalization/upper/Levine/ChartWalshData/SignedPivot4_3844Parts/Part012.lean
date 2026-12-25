import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_3844Parts.Part011

namespace Levine.ChartWalshPrice.SignedPivot4_3844

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 3844) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_3844


namespace Levine.ChartWalshPrice.SignedPivot4_3844

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_3844


namespace Levine.ChartWalshPrice.SignedPivot4_3844

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 3844 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_3844


namespace Levine.ChartWalshPrice.SignedPivot4_3844

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => match j with
      | 7 => 4106
      | 12 => 4098
      | 15 => 8210
      | _ => 0

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

abbrev addr2 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => match j with
      | 7 => 8198
      | _ => 0

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

def addr4 : ℕ → ℕ := fun j => match j with
      | 13 => 8254
      | _ => 0

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

abbrev addr5 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => match j with
      | 5 => 8218
      | _ => 0

abbrev scheme7 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_73e5f17bd7aae0af

abbrev addr7 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => readGuide #[0x100e0000000000003002000010160000000400001012] (j % 6)

abbrev scheme9 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0abb1d4c1a504c20

def addr9 : ℕ → ℕ := fun j => match j with
      | 6 => 8194
      | 15 => 8242
      | _ => 0

abbrev scheme10 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1041d7e6ae7d474a

def addr10 : ℕ → ℕ := fun j => match j with
      | 3 => 8222
      | 9 => 8206
      | _ => 0

abbrev scheme11 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_8405f811101fee93

def addr11 : ℕ → ℕ := fun j => match j with
      | 7 => 8202
      | _ => 0

abbrev scheme12 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_25b6b54486d09a97

def addr12 : ℕ → ℕ := fun j => readGuide #[0x203a00000000000020220000400200002026000000000000000000000008] (j % 10)

abbrev scheme13 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_f136ed4dba154a55

def addr13 : ℕ → ℕ := fun j => match j with
      | 2 => 8238
      | 9 => 4102
      | _ => 0

abbrev scheme14 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_203625f9b8f1155a

def addr14 : ℕ → ℕ := fun j => match j with
      | 13 => 8234
      | _ => 0

abbrev scheme15 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_6ca3909b360bd5cb

def addr15 : ℕ → ℕ := fun j => match j with
      | 1 => 8246
      | 10 => 8214
      | _ => 0

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme17 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a39c90b5ae0b293c

def addr17 : ℕ → ℕ := fun j => match j with
      | 71 => 2
      | _ => 0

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
  | 1 => ⟨4, some ⟨scheme1, [12, 3, 2, 13, 14], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [12, 1, 13, 15, 16], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [12, 6], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [12, 11, 13, 17], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [0, 13, 6], addr5⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [11, 13, 6, 15], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [12, 2, 13, 18], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [13, 4, 17, 19, 20], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [6, 12, 0, 21], addr9⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [13, 6, 17, 12, 22], addr10⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [6, 13, 2, 12, 23], addr11⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [13, 8, 12, 17], addr12⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [13, 4, 12, 0, 19], addr13⟩⟩
  | 14 => ⟨4, some ⟨scheme14, [13, 6, 8, 12, 17, 24, 25], addr14⟩⟩
  | 15 => ⟨4, some ⟨scheme15, [13, 6, 26, 12, 27], addr15⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [12, 0, 1, 2, 3, 13], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [2, 12, 3, 14, 15, 4, 5, 16], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [4, 12, 0, 3], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [4, 12, 14, 6], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [6, 12, 0, 17, 3, 18], addr20⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [6, 12, 17, 7, 13], addr21⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [6, 12, 0, 2], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [6, 12, 0, 14, 19], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [6, 0, 12, 15], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [12, 4, 17, 20, 3], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [0, 12, 17, 3], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [4, 12, 17, 0], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [6, 12, 0, 19, 3], addr28⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [0, 6, 8, 4], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [6, 12, 8, 4, 21, 14], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [4, 12, 0, 14], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [0, 12, 8, 17, 22], addr32⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [12, 14, 8, 9, 2], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [6, 4, 12, 7], addr34⟩⟩
  | 35 => ⟨8, some ⟨scheme35, [6, 12, 0, 23], addr35⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [6, 12, 0], addr36⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [6, 8, 0, 10], addr37⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [6, 12, 0, 14], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [6, 12, 17, 0, 4], addr39⟩⟩
  | 40 => ⟨8, some ⟨scheme40, [4, 12, 6], addr40⟩⟩
  | 41 => ⟨8, some ⟨scheme41, [6, 12, 14, 0, 23], addr41⟩⟩
  | 42 => ⟨8, some ⟨scheme42, [4, 17, 0, 15], addr42⟩⟩
  | 43 => ⟨8, some ⟨scheme43, [6, 12, 0, 24, 8], addr43⟩⟩
  | 44 => ⟨8, some ⟨scheme44, [6, 12, 14, 25, 7], addr44⟩⟩
  | 45 => ⟨8, some ⟨scheme45, [6, 12, 4, 8], addr45⟩⟩
  | 46 => ⟨8, some ⟨scheme46, [6, 12, 14, 7], addr46⟩⟩
  | 47 => ⟨8, some ⟨scheme47, [6, 14, 0, 7], addr47⟩⟩
  | 48 => ⟨8, some ⟨scheme48, [0, 12, 8, 18], addr48⟩⟩
  | 49 => ⟨8, some ⟨scheme49, [6, 12, 0, 2], addr49⟩⟩
  | 50 => ⟨8, some ⟨scheme50, [6, 12, 0], addr50⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x50030000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

end Levine.ChartWalshPrice.SignedPivot4_3844
