import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_907Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot4_907

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 907) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_907


namespace Levine.ChartWalshPrice.SignedPivot4_907

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_907


namespace Levine.ChartWalshPrice.SignedPivot4_907

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 907 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_907


namespace Levine.ChartWalshPrice.SignedPivot4_907

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => readGuide #[0x240000000000000020000000000000001c000000180000001400000010000000280000000c00000000] (j % 12)

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => readGuide #[0x38000000000000000000000034000000000000000000000040000000300000002c0000003c] (j % 11)

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => match j with
      | 2 => 68
      | 7 => 72
      | 10 => 76
      | 12 => 80
      | _ => 0

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

def addr4 : ℕ → ℕ := fun j => readGuide #[0x640000000000000000000000600000005c0000000000000058000000000000005400000068] (j % 10)

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

def addr5 : ℕ → ℕ := fun j => match j with
      | 4 => 108
      | 5 => 112
      | 10 => 116
      | _ => 0

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => readGuide #[0x90000000000000000000000000000000000000008c00000000000000000000008800000084000000800000007c00000078] (j % 13)

abbrev scheme7 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_73e5f17bd7aae0af

def addr7 : ℕ → ℕ := fun j => readGuide #[0x98000000a8000000a4000000a000000000000000940000009c] (j % 9)

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => readGuide #[0xb800000000000000b400000000000000b0000000c4000000ac000000c0000000bc] (j % 9)

abbrev scheme9 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0abb1d4c1a504c20

def addr9 : ℕ → ℕ := fun j => readGuide #[0xd800000000000000d4000000d000000000000000e0000000cc00000000000000c8000000dc] (j % 10)

abbrev scheme10 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1041d7e6ae7d474a

def addr10 : ℕ → ℕ := fun j => readGuide #[0xec000000fc000000f8000000f4000000e8000000e4000000f0] (j % 9)

abbrev scheme11 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_8405f811101fee93

def addr11 : ℕ → ℕ := fun j => readGuide #[0x11c0000000000000118000000000000011400000000000000000000011000000000000000000000010c00000000000001080000010400000100] (j % 15)

abbrev scheme12 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_25b6b54486d09a97

def addr12 : ℕ → ℕ := fun j => readGuide #[0x12400000134000001300000012c0000012000000128] (j % 6)

abbrev scheme13 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_f136ed4dba154a55

def addr13 : ℕ → ℕ := fun j => readGuide #[0x1500000014c0000014800000000000001440000000000000140000000000000013c0000013800000154] (j % 12)

abbrev scheme14 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_203625f9b8f1155a

def addr14 : ℕ → ℕ := fun j => match j with
      | 1 => 344
      | 2 => 348
      | 10 => 352
      | 12 => 356
      | _ => 0

abbrev scheme15 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_6ca3909b360bd5cb

def addr15 : ℕ → ℕ := fun j => match j with
      | 1 => 360
      | 11 => 364
      | 14 => 368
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

def addr33 : ℕ → ℕ := fun j => match j with
      | 142 => 4
      | _ => 0

abbrev scheme34 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_637570acdb055283

abbrev addr34 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme35 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_881dbb44acb94192

def addr35 : ℕ → ℕ := fun j => match j with
      | 84 => 6
      | _ => 0

abbrev scheme36 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b253186a028ec7ff

abbrev addr36 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme37 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b322b982bf2eeb1a

def addr37 : ℕ → ℕ := fun j => match j with
      | 199 => 4098
      | _ => 0

abbrev scheme38 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_ff904a991bca8209

def addr38 : ℕ → ℕ := fun j => match j with
      | 199 => 8
      | _ => 0

abbrev scheme39 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_dde25466afecee27

abbrev addr39 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme40 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_139f402765a2ec50

abbrev addr40 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme41 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_eb14a9ed75c0252c

abbrev addr41 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme42 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e075e54caf3f06ad

def addr42 : ℕ → ℕ := fun j => match j with
      | 199 => 2
      | _ => 0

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

def addr48 : ℕ → ℕ := fun j => match j with
      | 199 => 4102
      | _ => 0

abbrev scheme49 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_59339bc3a06abb6f

abbrev addr49 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme50 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7d424a298d87e5aa

abbrev addr50 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme51 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_57010ab5a912f4fe

abbrev addr51 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme52 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_9e7e15cce42696a9

abbrev addr52 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme53 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e2857df161637798

abbrev addr53 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme54 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_beae82de70841666

abbrev addr54 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme55 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_b22d269109495c83

abbrev addr55 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme56 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e5dc0571836b89b2

abbrev addr56 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme57 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_c8f2169fc2d0ad55

abbrev addr57 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme58 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_bc707a7627ca46a9

abbrev addr58 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme59 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_ea831c778923dd1d

abbrev addr59 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme60 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_92a0b87bc05db073

abbrev addr60 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme61 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_204ce0ffcee97d57

abbrev addr61 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme62 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e665ce405d1e3da5

abbrev addr62 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme63 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e21cc90f1cb3b15c

abbrev addr63 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme64 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_dbde4308a1e176d1

abbrev addr64 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme65 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_ccf3541d7555bf6b

abbrev addr65 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [12, 5, 13], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [12, 0, 14, 15, 16], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [5, 12, 13, 17], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [16, 6, 15, 18, 19], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [5, 16, 12, 20, 21], addr5⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [12, 5, 18, 22], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [12, 0, 20], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [12, 8, 18, 16, 23], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [16, 10, 15, 12], addr9⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [12, 9, 18], addr10⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [16, 8, 14, 22, 24], addr11⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [12, 0, 16, 11, 25], addr12⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [12, 8, 16, 25], addr13⟩⟩
  | 14 => ⟨4, some ⟨scheme14, [16, 5, 12, 6, 24, 22], addr14⟩⟩
  | 15 => ⟨4, some ⟨scheme15, [6, 16, 14, 15, 26, 27, 28], addr15⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [5, 12, 13, 0, 14, 15, 16], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [5, 12, 15, 0, 17, 6], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [5, 15, 12, 0, 18, 19], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [5, 15, 18, 20, 0, 8], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [5, 15, 12, 6, 21], addr20⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [5, 12, 0, 15, 22, 6], addr21⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [5, 15, 18, 20, 8, 17, 23], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [5, 12, 15, 14, 24, 25], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [5, 12, 15, 0, 26], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [5, 12, 15, 6], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [5, 15, 18, 12, 27, 8], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [5, 15, 12, 0, 18], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [5, 20, 15, 4, 18], addr28⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [5, 15, 12, 0, 27, 28], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [5, 12, 15, 0, 27, 29], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [5, 15, 12, 6, 18, 30], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [15, 12, 27, 0, 18, 13], addr32⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [5, 20, 18, 15, 6, 12, 17, 31], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [5, 12, 15, 18, 3, 21], addr34⟩⟩
  | 35 => ⟨8, some ⟨scheme35, [5, 15, 12, 18, 0], addr35⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [5, 15, 12, 18, 8], addr36⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [5, 15, 12, 0, 20, 27], addr37⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [5, 15, 18, 20, 3, 12, 26], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [5, 15, 12, 21, 32], addr39⟩⟩
  | 40 => ⟨8, some ⟨scheme40, [5, 15, 12, 20, 1], addr40⟩⟩
  | 41 => ⟨8, some ⟨scheme41, [5, 15, 0, 12, 18, 17], addr41⟩⟩
  | 42 => ⟨8, some ⟨scheme42, [5, 15, 12, 0, 27], addr42⟩⟩
  | 43 => ⟨8, some ⟨scheme43, [5, 15, 12, 18, 3], addr43⟩⟩
  | 44 => ⟨8, some ⟨scheme44, [5, 6, 15, 12, 27, 26, 14], addr44⟩⟩
  | 45 => ⟨8, some ⟨scheme45, [6, 12, 15, 18, 5, 23], addr45⟩⟩
  | 46 => ⟨8, some ⟨scheme46, [5, 12, 6, 9, 18], addr46⟩⟩
  | 47 => ⟨8, some ⟨scheme47, [5, 12, 15, 33, 7, 2], addr47⟩⟩
  | 48 => ⟨8, some ⟨scheme48, [5, 12, 15, 27, 10, 0], addr48⟩⟩
  | 49 => ⟨8, some ⟨scheme49, [5, 12, 15, 10, 0, 23], addr49⟩⟩
  | 50 => ⟨8, some ⟨scheme50, [5, 20, 6, 15, 12, 10], addr50⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [12, 0, 1, 13, 2], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0, 12, 1, 3, 13], addr52⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [0, 12, 1, 4], addr53⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [0, 5, 4], addr54⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [5, 3], addr55⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [0, 13, 3], addr56⟩⟩
  | 57 => ⟨12, some ⟨scheme57, [5, 13, 12, 4, 6], addr57⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [0, 12, 1], addr58⟩⟩
  | 59 => ⟨12, some ⟨scheme59, [0, 12, 4, 14], addr59⟩⟩
  | 60 => ⟨12, some ⟨scheme60, [5, 12, 0, 6, 15], addr60⟩⟩
  | 61 => ⟨12, some ⟨scheme61, [0, 12, 7, 4], addr61⟩⟩
  | 62 => ⟨12, some ⟨scheme62, [0, 5, 7], addr62⟩⟩
  | 63 => ⟨12, some ⟨scheme63, [5, 4, 7], addr63⟩⟩
  | 64 => ⟨12, some ⟨scheme64, [12, 3, 1], addr64⟩⟩
  | 65 => ⟨12, some ⟨scheme65, [5, 6, 12, 4, 16], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x1750000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

end Levine.ChartWalshPrice.SignedPivot4_907
