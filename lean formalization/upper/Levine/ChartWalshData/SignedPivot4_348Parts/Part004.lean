import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_348Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_348

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_348


namespace Levine.ChartWalshPrice.SignedPivot4_348

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 348 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_348


namespace Levine.ChartWalshPrice.SignedPivot4_348

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => readGuide #[0x1200000000000000110000000f0000000e00000010] (j % 6)

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => readGuide #[0x1600000000000000000000001500000000000000000000001400000000000000180000001300000017] (j % 12)

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => readGuide #[0x1a0000001d0000000000000000000000190000001c0000001b] (j % 9)

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

def addr4 : ℕ → ℕ := fun j => readGuide #[0x230000000000000000000000000000000000000000000000220000002100000020000000000000001f0000001e00000024] (j % 14)

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

def addr5 : ℕ → ℕ := fun j => match j with
      | 1 => 37
      | 9 => 38
      | 10 => 39
      | _ => 0

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => readGuide #[0x2b00000000000000000000002a0000002d00000029000000000000002c0000002800000000] (j % 10)

abbrev scheme7 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_73e5f17bd7aae0af

def addr7 : ℕ → ℕ := fun j => match j with
      | 1 => 46
      | 9 => 47
      | 10 => 48
      | _ => 0

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => readGuide #[0x35000000000000003300000032000000340000003100000036] (j % 7)

abbrev scheme9 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0abb1d4c1a504c20

def addr9 : ℕ → ℕ := fun j => readGuide #[0x390000003b00000038000000370000003a] (j % 6)

abbrev scheme10 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1041d7e6ae7d474a

def addr10 : ℕ → ℕ := fun j => readGuide #[0x400000003f000000000000003e00000000000000000000003d00000000000000420000003c00000041] (j % 12)

abbrev scheme11 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_8405f811101fee93

def addr11 : ℕ → ℕ := fun j => match j with
      | 4 => 67
      | 9 => 68
      | 10 => 69
      | 15 => 70
      | _ => 0

abbrev scheme12 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_25b6b54486d09a97

def addr12 : ℕ → ℕ := fun j => match j with
      | 6 => 71
      | _ => 0

abbrev scheme13 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_f136ed4dba154a55

def addr13 : ℕ → ℕ := fun j => readGuide #[0x4b0000004a0000000000000049000000000000004d0000000000000000000000480000004c] (j % 10)

abbrev scheme14 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_203625f9b8f1155a

def addr14 : ℕ → ℕ := fun j => readGuide #[0x520000000000000000000000510000000000000050000000000000004f0000004e00000053] (j % 10)

abbrev scheme15 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_6ca3909b360bd5cb

def addr15 : ℕ → ℕ := fun j => readGuide #[0x590000005500000058000000570000005400000056] (j % 7)

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme17 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a39c90b5ae0b293c

abbrev addr17 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

def addr18 : ℕ → ℕ := fun j => match j with
      | 26 => 1
      | 88 => 2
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
      | 65 => 3
      | _ => 0

abbrev scheme25 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f407f483a407cf4b

def addr25 : ℕ → ℕ := fun j => match j with
      | 27 => 4
      | _ => 0

abbrev scheme26 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_74ab85ec4769ea72

abbrev addr26 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme27 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a128111b2dc637fd

def addr27 : ℕ → ℕ := fun j => match j with
      | 26 => 5
      | _ => 0

abbrev scheme28 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f24af0217d1636eb

abbrev addr28 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme29 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e0dd8b5ee572a8c2

def addr29 : ℕ → ℕ := fun j => match j with
      | 141 => 6
      | 229 => 7
      | _ => 0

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

def addr35 : ℕ → ℕ := fun j => match j with
      | 161 => 8
      | _ => 0

abbrev scheme36 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b253186a028ec7ff

abbrev addr36 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme37 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b322b982bf2eeb1a

def addr37 : ℕ → ℕ := fun j => match j with
      | 93 => 9
      | _ => 0

abbrev scheme38 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_ff904a991bca8209

def addr38 : ℕ → ℕ := fun j => match j with
      | 213 => 10
      | _ => 0

abbrev scheme39 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_dde25466afecee27

abbrev addr39 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme40 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_139f402765a2ec50

abbrev addr40 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme41 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_eb14a9ed75c0252c

abbrev addr41 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme42 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e075e54caf3f06ad

abbrev addr42 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme43 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f55a2996f543bf1e

def addr43 : ℕ → ℕ := fun j => match j with
      | 25 => 11
      | 137 => 12
      | _ => 0

abbrev scheme44 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_65c90a218861fe5f

def addr44 : ℕ → ℕ := fun j => match j with
      | 225 => 13
      | _ => 0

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
  | 1 => ⟨4, some ⟨scheme1, [16, 0, 2, 17, 18, 19, 20], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [16, 0, 12, 20], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [16, 0, 21, 22], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [21, 0, 16, 19, 20, 23], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [0, 16, 21, 19, 20, 24], addr5⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [16, 0, 25], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [16, 0, 21, 24, 19, 20], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [16, 6, 21, 24, 26], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [16, 1, 25, 19, 27, 28], addr9⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [16, 0, 29, 24], addr10⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [0, 16, 21, 29, 30], addr11⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [16, 0, 20, 31, 32, 33, 34], addr12⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [16, 3, 23, 20, 29, 28], addr13⟩⟩
  | 14 => ⟨4, some ⟨scheme14, [16, 12, 21, 29, 35], addr14⟩⟩
  | 15 => ⟨4, some ⟨scheme15, [16, 0, 20, 24, 29], addr15⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 16, 17, 18, 19, 20, 21, 5, 22, 23], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [0, 16, 19, 2, 17, 12, 23, 13], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [0, 16, 18, 11, 17, 24, 2, 19, 14], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0, 17, 18, 19], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [0, 16, 18, 12, 25], addr20⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [0, 16, 25, 17, 19, 24], addr21⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [0, 16, 25, 12, 26, 21], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [0, 16, 24, 12, 19, 27, 17, 21, 2, 6, 28], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [0, 16, 19, 25, 24, 29, 30, 31], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [0, 16, 25, 12, 27, 7, 32, 33, 34], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [0, 16, 25, 21, 18, 35, 27, 36], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [0, 16, 24, 11, 27, 30, 18, 35, 19, 37, 38], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [0, 16, 25, 29, 11, 27, 19, 23, 39, 40], addr28⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [0, 16, 25, 19, 11, 24, 41, 14], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [0, 16, 13, 19, 42, 43], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [0, 16, 25, 29, 21, 44, 45], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [0, 16, 25, 46, 29], addr32⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [0, 16, 29, 19, 6, 31, 11, 23, 45, 47, 48], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [0, 16, 12, 25, 19, 33, 49, 11, 6, 50, 51], addr34⟩⟩
  | 35 => ⟨8, some ⟨scheme35, [0, 16, 25, 19, 24, 31, 52, 4, 29, 37, 40, 45, 53], addr35⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [0, 16, 25, 24, 52, 14, 12, 42], addr36⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [0, 16, 19, 25, 14, 51, 54, 22], addr37⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [0, 24, 18, 16, 19, 6, 36, 9, 23, 31, 45], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [0, 16, 12, 25, 26, 24, 46, 6, 55], addr39⟩⟩
  | 40 => ⟨8, some ⟨scheme40, [0, 16, 18, 12, 24, 30, 39, 19, 56], addr40⟩⟩
  | 41 => ⟨8, some ⟨scheme41, [0, 16, 42, 18, 12, 6, 49, 38], addr41⟩⟩
  | 42 => ⟨8, some ⟨scheme42, [0, 16, 29, 42, 18, 19, 54, 56], addr42⟩⟩
  | 43 => ⟨8, some ⟨scheme43, [0, 16, 25, 51, 31, 18, 57, 46, 58], addr43⟩⟩
  | 44 => ⟨8, some ⟨scheme44, [0, 18, 16, 21, 29, 12, 42, 53, 15], addr44⟩⟩
  | 45 => ⟨8, some ⟨scheme45, [0, 16, 12, 18, 55, 59], addr45⟩⟩
  | 46 => ⟨8, some ⟨scheme46, [0, 16, 59, 18, 55, 15, 22, 29], addr46⟩⟩
  | 47 => ⟨8, some ⟨scheme47, [0, 16, 18, 13, 24, 12, 55], addr47⟩⟩
  | 48 => ⟨8, some ⟨scheme48, [0, 16, 18, 29, 12, 28, 25], addr48⟩⟩
  | 49 => ⟨8, some ⟨scheme49, [0, 16, 24, 18, 19, 37, 52, 60, 53, 58, 61], addr49⟩⟩
  | 50 => ⟨8, some ⟨scheme50, [0, 16, 18, 19, 14, 24, 28, 60, 62], addr50⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0, 16, 1, 17, 18, 2, 3, 4], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0, 17, 3, 19, 5], addr52⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [0, 6, 17, 20], addr53⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [0, 17, 7, 8, 20], addr54⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [0, 17, 9, 7, 21, 22, 20], addr55⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [0, 17, 1, 6, 8, 4], addr56⟩⟩
  | 57 => ⟨12, some ⟨scheme57, [0, 8, 17, 23], addr57⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [0, 17, 6, 22, 23, 10, 24], addr58⟩⟩
  | 59 => ⟨12, some ⟨scheme59, [0, 17, 2, 23, 11], addr59⟩⟩
  | 60 => ⟨12, some ⟨scheme60, [0, 23, 11, 17, 7], addr60⟩⟩
  | 61 => ⟨12, some ⟨scheme61, [0, 23, 17, 7, 21], addr61⟩⟩
  | 62 => ⟨12, some ⟨scheme62, [0, 10, 17, 23, 12], addr62⟩⟩
  | 63 => ⟨12, some ⟨scheme63, [0, 17, 12, 7, 6], addr63⟩⟩
  | 64 => ⟨12, some ⟨scheme64, [12, 23, 17, 7, 25], addr64⟩⟩
  | 65 => ⟨12, some ⟨scheme65, [0, 6, 17, 16, 8], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x5b0000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

end Levine.ChartWalshPrice.SignedPivot4_348


namespace Levine.ChartWalshPrice.SignedPivot4_348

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

end Levine.ChartWalshPrice.SignedPivot4_348
