import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_624Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_624

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_624


namespace Levine.ChartWalshPrice.SignedPivot4_624

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 624 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_624


namespace Levine.ChartWalshPrice.SignedPivot4_624

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => readGuide #[0x800000000000000070000000600000005000000000000000a0000000400000009] (j % 10)

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => readGuide #[0x11000000100000000f0000000e000000000000000d000000130000000c0000000b00000012] (j % 10)

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => match j with
      | 5 => 20
      | 6 => 21
      | 10 => 22
      | 12 => 23
      | _ => 0

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

def addr4 : ℕ → ℕ := fun j => readGuide #[0x1f0000001e0000001d000000000000001c000000000000001b0000001a000000190000001800000020] (j % 13)

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

def addr5 : ℕ → ℕ := fun j => readGuide #[0x25000000240000002300000022000000270000002100000026] (j % 10)

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => readGuide #[0x2d000000000000002c0000000000000000000000000000002b00000000000000000000002a00000029000000280000002e] (j % 13)

abbrev scheme7 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_73e5f17bd7aae0af

def addr7 : ℕ → ℕ := fun j => match j with
      | 6 => 47
      | 10 => 48
      | 12 => 49
      | _ => 0

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => readGuide #[0x35000000000000003400000033000000370000003200000036] (j % 10)

abbrev scheme9 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0abb1d4c1a504c20

def addr9 : ℕ → ℕ := fun j => readGuide #[0x39000000000000003d000000380000003c0000003b0000003a] (j % 8)

abbrev scheme10 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1041d7e6ae7d474a

def addr10 : ℕ → ℕ := fun j => readGuide #[0x45000000440000004300000000000000000000004200000041000000400000003f000000000000003e00000046] (j % 12)

abbrev scheme11 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_8405f811101fee93

def addr11 : ℕ → ℕ := fun j => readGuide #[0x480000004b000000470000004a0000000000000049] (j % 6)

abbrev scheme12 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_25b6b54486d09a97

def addr12 : ℕ → ℕ := fun j => readGuide #[0x5000000000000000000000004f0000004e0000004d00000000000000520000004c00000051] (j % 10)

abbrev scheme13 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_f136ed4dba154a55

def addr13 : ℕ → ℕ := fun j => readGuide #[0x5900000058000000000000005700000000000000560000005500000054000000530000005a] (j % 10)

abbrev scheme14 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_203625f9b8f1155a

def addr14 : ℕ → ℕ := fun j => readGuide #[0x60000000000000005f000000000000005e000000000000005d000000000000005c0000005b00000061] (j % 12)

abbrev scheme15 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_6ca3909b360bd5cb

def addr15 : ℕ → ℕ := fun j => readGuide #[0x690000006800000000000000670000006600000000000000650000006400000063000000620000006a] (j % 12)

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

def addr45 : ℕ → ℕ := fun j => match j with
      | 234 => 1
      | _ => 0

abbrev scheme46 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_d9cfe220d462cdf9

abbrev addr46 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme47 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_9953afa94d668d96

def addr47 : ℕ → ℕ := fun j => match j with
      | 234 => 2
      | _ => 0

abbrev scheme48 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_d6b992f07b5a2046

abbrev addr48 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme49 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_59339bc3a06abb6f

def addr49 : ℕ → ℕ := fun j => match j with
      | 228 => 3
      | _ => 0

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
  | 1 => ⟨4, some ⟨scheme1, [10, 0, 11, 12, 13], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [10, 1, 14, 15], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [3, 15, 16, 11, 17], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [10, 1, 14, 15], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [15, 8, 11, 18], addr5⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [8, 19, 15, 20, 21], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [10, 3, 6, 11, 12, 22, 23, 24], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [10, 0, 15, 25], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [0, 20, 19, 15, 26], addr9⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [0, 15, 20], addr10⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [10, 0, 21, 13, 27], addr11⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [3, 15, 28, 19], addr12⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [10, 1, 21, 27, 29], addr13⟩⟩
  | 14 => ⟨4, some ⟨scheme14, [10, 15, 1, 30, 31], addr14⟩⟩
  | 15 => ⟨4, some ⟨scheme15, [27, 1, 0, 21, 24], addr15⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [3, 10, 11, 12, 0, 13, 14], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [0, 10, 11, 15, 13, 16, 17, 18], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [0, 11, 19, 10, 12], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [3, 10, 0, 11, 15, 13], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [3, 10, 0, 15, 11, 12, 7], addr20⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [3, 10, 11, 12, 0, 13], addr21⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [0, 10, 13, 11, 8, 3, 18], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [10, 15, 11, 8, 13], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [10, 11, 0, 15], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [3, 10, 0, 11, 20], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [3, 10, 11, 19, 0, 21], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [11, 0, 12, 19, 10, 8], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [0, 10, 15, 11, 8, 21, 16], addr28⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [0, 10, 11, 15, 22], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [10, 11, 20, 0, 19, 15, 23], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [8, 10, 11, 20, 0], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [0, 10, 11, 15, 24, 8], addr32⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [0, 10, 20, 11, 25], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [0, 11, 24, 21, 10, 26], addr34⟩⟩
  | 35 => ⟨8, some ⟨scheme35, [0, 10, 20, 11, 8], addr35⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [0, 11, 21, 13, 10], addr36⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [0, 10, 11, 21, 8, 27, 14], addr37⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [0, 10, 11, 15, 3], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [0, 10, 24, 11, 3, 13], addr39⟩⟩
  | 40 => ⟨8, some ⟨scheme40, [0, 10, 11, 15, 3], addr40⟩⟩
  | 41 => ⟨8, some ⟨scheme41, [0, 10, 11, 19, 24, 16, 28], addr41⟩⟩
  | 42 => ⟨8, some ⟨scheme42, [0, 10, 11, 20, 29, 3], addr42⟩⟩
  | 43 => ⟨8, some ⟨scheme43, [3, 10, 11, 0, 21, 28], addr43⟩⟩
  | 44 => ⟨8, some ⟨scheme44, [3, 10, 11, 24, 8, 20, 13, 30], addr44⟩⟩
  | 45 => ⟨8, some ⟨scheme45, [3, 11, 0, 10, 30, 31], addr45⟩⟩
  | 46 => ⟨8, some ⟨scheme46, [3, 10, 11, 0, 19, 9, 30, 32], addr46⟩⟩
  | 47 => ⟨8, some ⟨scheme47, [3, 11, 0, 10, 30], addr47⟩⟩
  | 48 => ⟨8, some ⟨scheme48, [3, 10, 11, 0, 21, 33], addr48⟩⟩
  | 49 => ⟨8, some ⟨scheme49, [11, 3, 0, 10, 20, 21], addr49⟩⟩
  | 50 => ⟨8, some ⟨scheme50, [0, 10, 3, 11, 20, 15, 30, 6], addr50⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0], addr52⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [0], addr53⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [0], addr54⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [0], addr55⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [0], addr56⟩⟩
  | 57 => ⟨12, some ⟨scheme57, [0], addr57⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [0], addr58⟩⟩
  | 59 => ⟨12, some ⟨scheme59, [0, 10, 1, 11, 12, 13, 14], addr59⟩⟩
  | 60 => ⟨12, some ⟨scheme60, [0, 10, 12, 2, 11, 15], addr60⟩⟩
  | 61 => ⟨12, some ⟨scheme61, [0, 3, 12, 16], addr61⟩⟩
  | 62 => ⟨12, some ⟨scheme62, [3, 16, 0], addr62⟩⟩
  | 63 => ⟨12, some ⟨scheme63, [3, 16, 17, 0, 18, 4], addr63⟩⟩
  | 64 => ⟨12, some ⟨scheme64, [3, 16, 0, 4, 17, 19], addr64⟩⟩
  | 65 => ⟨12, some ⟨scheme65, [3, 16, 0, 17, 20, 5, 6], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x6c0000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

end Levine.ChartWalshPrice.SignedPivot4_624


namespace Levine.ChartWalshPrice.SignedPivot4_624

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidImage0 : Star.test grid4.rotate plan pool guard hints bank ⟨0, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage1 : Star.test grid4.rotate plan pool guard hints bank ⟨1, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage2 : Star.test grid4.rotate plan pool guard hints bank ⟨2, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage3 : Star.test grid4.rotate plan pool guard hints bank ⟨3, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage4 : Star.test grid4.rotate plan pool guard hints bank ⟨4, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage5 : Star.test grid4.rotate plan pool guard hints bank ⟨5, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage6 : Star.test grid4.rotate plan pool guard hints bank ⟨6, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage7 : Star.test grid4.rotate plan pool guard hints bank ⟨7, by decide⟩ = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_624
