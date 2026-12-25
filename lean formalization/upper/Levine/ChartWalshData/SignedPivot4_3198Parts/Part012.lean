import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_3198Parts.Part011

namespace Levine.ChartWalshPrice.SignedPivot4_3198

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 3198) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_3198


namespace Levine.ChartWalshPrice.SignedPivot4_3198

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_3198


namespace Levine.ChartWalshPrice.SignedPivot4_3198

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 3198 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_3198


namespace Levine.ChartWalshPrice.SignedPivot4_3198

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => readGuide #[0x20460000001800000014000010320000200e] (j % 5)

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => readGuide #[0x1002000020060000001c0000203a00000000000010160000103a] (j % 8)

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => match j with
      | 1 => 32
      | 6 => 36
      | _ => 0

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

def addr4 : ℕ → ℕ := fun j => readGuide #[0x100e00002012000000000000205a00000028000020260000101a] (j % 8)

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

def addr5 : ℕ → ℕ := fun j => readGuide #[0x3400000030000010060000002c0000200a] (j % 5)

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => match j with
      | 1 => 56
      | 2 => 8214
      | 5 => 60
      | 9 => 8194
      | _ => 0

abbrev scheme7 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_73e5f17bd7aae0af

def addr7 : ℕ → ℕ := fun j => match j with
      | 1 => 4126
      | 4 => 64
      | 6 => 8218
      | 12 => 4106
      | _ => 0

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => readGuide #[0x102200002032000000440000201e000000000000104a00001012] (j % 8)

abbrev scheme9 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0abb1d4c1a504c20

def addr9 : ℕ → ℕ := fun j => readGuide #[0x204e0000004c000000000000000000000000000010260000004800003006] (j % 8)

abbrev scheme10 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1041d7e6ae7d474a

def addr10 : ℕ → ℕ := fun j => readGuide #[0x58000000000000102a00000050000000540000203e0000202a] (j % 7)

abbrev scheme11 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_8405f811101fee93

def addr11 : ℕ → ℕ := fun j => readGuide #[0x204a000000600000005c0000103e0000205e] (j % 5)

abbrev scheme12 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_25b6b54486d09a97

def addr12 : ℕ → ℕ := fun j => match j with
      | 1 => 100
      | 2 => 8226
      | 9 => 8278
      | _ => 0

abbrev scheme13 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_f136ed4dba154a55

def addr13 : ℕ → ℕ := fun j => readGuide #[0x20420000000000000000000020520000006c00000000000000000000102e0000104600000068] (j % 10)

abbrev scheme14 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_203625f9b8f1155a

def addr14 : ℕ → ℕ := fun j => readGuide #[0x1042000020620000000000002036000000700000206600001036] (j % 8)

abbrev scheme15 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_6ca3909b360bd5cb

def addr15 : ℕ → ℕ := fun j => readGuide #[0x202e00000074000000000000300200000000000000000000007c00000078] (j % 8)

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

def addr16 : ℕ → ℕ := fun j => match j with
      | 105 => 4
      | _ => 0

abbrev scheme17 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a39c90b5ae0b293c

abbrev addr17 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

def addr18 : ℕ → ℕ := fun j => match j with
      | 22 => 10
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
      | 35 => 14
      | 50 => 42
      | 103 => 18
      | 118 => 22
      | _ => 0

abbrev scheme25 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f407f483a407cf4b

def addr25 : ℕ → ℕ := fun j => match j with
      | 35 => 26
      | 118 => 30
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

def addr37 : ℕ → ℕ := fun j => match j with
      | 35 => 46
      | _ => 0

abbrev scheme38 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_ff904a991bca8209

def addr38 : ℕ → ℕ := fun j => match j with
      | 103 => 50
      | _ => 0

abbrev scheme39 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_dde25466afecee27

def addr39 : ℕ → ℕ := fun j => match j with
      | 35 => 62
      | _ => 0

abbrev scheme40 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_139f402765a2ec50

def addr40 : ℕ → ℕ := fun j => match j with
      | 26 => 54
      | 27 => 58
      | _ => 0

abbrev scheme41 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_eb14a9ed75c0252c

abbrev addr41 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme42 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e075e54caf3f06ad

def addr42 : ℕ → ℕ := fun j => match j with
      | 50 => 8
      | 118 => 34
      | 147 => 2
      | _ => 0

abbrev scheme43 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f55a2996f543bf1e

def addr43 : ℕ → ℕ := fun j => match j with
      | 26 => 12
      | 118 => 16
      | 159 => 66
      | _ => 0

abbrev scheme44 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_65c90a218861fe5f

abbrev addr44 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme45 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a7aa897fa89a2339

abbrev addr45 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme46 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_d9cfe220d462cdf9

def addr46 : ℕ → ℕ := fun j => match j with
      | 18 => 38
      | 30 => 6
      | _ => 0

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
  | 1 => ⟨4, some ⟨scheme1, [23, 2, 24], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [23, 1, 25, 26, 27], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [23, 0, 27], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [23, 1, 25, 28], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [23, 3, 27], addr5⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [23, 4, 27, 29], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [23, 8, 22, 30], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [23, 1, 25, 26, 27], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [23, 10, 27], addr9⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [23, 24, 1, 25], addr10⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [23, 9, 24], addr11⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [23, 15, 27, 30, 31], addr12⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [23, 16], addr13⟩⟩
  | 14 => ⟨4, some ⟨scheme14, [23, 1, 25, 28], addr14⟩⟩
  | 15 => ⟨4, some ⟨scheme15, [23, 20, 27], addr15⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [23, 0, 24, 1, 2], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [23, 0, 1, 24, 3, 25], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [23, 0, 24, 1, 4, 26, 5, 6, 7], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [23, 6, 0, 3, 24], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [23, 1, 24, 7, 8, 9], addr20⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [23, 0, 24, 1, 27, 28], addr21⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [23, 24, 2, 0, 8], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [23, 0, 24, 1, 2], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [23, 0, 24, 1], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [23, 0, 24, 10], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [23, 0, 24, 1, 11, 12, 29], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [23, 0, 24, 1, 11], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [23, 0, 24, 1], addr28⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [23, 12, 0, 24, 13, 7, 27, 1], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [23, 12, 6, 0, 14, 3], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [23, 0, 24, 28, 15, 1, 30], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [23, 0, 24, 1, 15, 11, 6, 28], addr32⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [23, 0, 24, 1, 27, 16, 28], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [23, 0, 24, 10, 9, 16, 7], addr34⟩⟩
  | 35 => ⟨8, some ⟨scheme35, [23, 0, 24, 1, 16, 8, 30], addr35⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [23, 0, 24, 1, 16, 30, 4, 31], addr36⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [23, 0, 24, 1, 2, 32, 16], addr37⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [23, 0, 6, 24, 27, 9, 28], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [23, 0, 24, 10, 17], addr39⟩⟩
  | 40 => ⟨8, some ⟨scheme40, [23, 0, 32, 12, 13, 18], addr40⟩⟩
  | 41 => ⟨8, some ⟨scheme41, [23, 0, 32, 12, 1, 3], addr41⟩⟩
  | 42 => ⟨8, some ⟨scheme42, [23, 1, 24, 0, 12, 18, 27], addr42⟩⟩
  | 43 => ⟨8, some ⟨scheme43, [23, 1, 24, 0, 19, 33], addr43⟩⟩
  | 44 => ⟨8, some ⟨scheme44, [23, 0, 24, 20, 8], addr44⟩⟩
  | 45 => ⟨8, some ⟨scheme45, [23, 12, 0, 34, 10, 24], addr45⟩⟩
  | 46 => ⟨8, some ⟨scheme46, [23, 0, 20, 24, 21], addr46⟩⟩
  | 47 => ⟨8, some ⟨scheme47, [23, 0, 24, 1, 20, 30], addr47⟩⟩
  | 48 => ⟨8, some ⟨scheme48, [23, 12, 21, 20], addr48⟩⟩
  | 49 => ⟨8, some ⟨scheme49, [23, 0, 1, 24, 16, 20, 30, 28], addr49⟩⟩
  | 50 => ⟨8, some ⟨scheme50, [23, 0, 20, 1, 24, 2], addr50⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x40030000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

end Levine.ChartWalshPrice.SignedPivot4_3198
