import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_117Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_117

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_117


namespace Levine.ChartWalshPrice.SignedPivot4_117

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 117 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_117


namespace Levine.ChartWalshPrice.SignedPivot4_117

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => readGuide #[0x2c0000002b000000000000002a0000002900000000000000000000002800000000000000000000002700000026000000250000002d] (j % 15)

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => readGuide #[0x3300000000000000320000002f000000310000002e00000030] (j % 8)

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => readGuide #[0x3800000000000000000000000000000037000000000000003600000035000000340000003a00000039] (j % 12)

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

def addr4 : ℕ → ℕ := fun j => readGuide #[0x4100000040000000000000003f0000003e00000000000000000000000000000000000000000000003d0000003c0000003b00000042] (j % 15)

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

def addr5 : ℕ → ℕ := fun j => match j with
      | 1 => 67
      | 4 => 68
      | 9 => 69
      | 14 => 70
      | _ => 0

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => readGuide #[0x4c000000000000004b0000004a00000000000000000000000000000000000000000000004900000048000000470000004d] (j % 13)

abbrev scheme7 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_73e5f17bd7aae0af

def addr7 : ℕ → ℕ := fun j => readGuide #[0x53000000520000000000000000000000000000000000000051000000500000004f0000004e00000054] (j % 14)

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => readGuide #[0x5b0000005a000000000000005900000000000000000000000000000058000000570000000000000056000000550000005c] (j % 14)

abbrev scheme9 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0abb1d4c1a504c20

def addr9 : ℕ → ℕ := fun j => readGuide #[0x5f0000006100000000000000600000005e0000005d00000000] (j % 7)

abbrev scheme10 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1041d7e6ae7d474a

def addr10 : ℕ → ℕ := fun j => readGuide #[0x6600000000000000650000006400000000000000630000006200000067] (j % 9)

abbrev scheme11 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_8405f811101fee93

def addr11 : ℕ → ℕ := fun j => readGuide #[0x6c0000000000000000000000000000006b00000000000000000000006a00000069000000680000006d] (j % 12)

abbrev scheme12 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_25b6b54486d09a97

def addr12 : ℕ → ℕ := fun j => readGuide #[0x73000000720000000000000000000000710000000000000000000000700000006f0000006e00000074] (j % 12)

abbrev scheme13 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_f136ed4dba154a55

def addr13 : ℕ → ℕ := fun j => readGuide #[0x7b0000007a000000000000007900000000000000000000000000000078000000770000000000000076000000750000007c] (j % 14)

abbrev scheme14 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_203625f9b8f1155a

def addr14 : ℕ → ℕ := fun j => readGuide #[0x82000000000000008100000000000000000000000000000080000000000000007f000000000000007e0000007d00000083] (j % 13)

abbrev scheme15 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_6ca3909b360bd5cb

def addr15 : ℕ → ℕ := fun j => readGuide #[0x8b000000000000008a0000008900000000000000880000000000000087000000860000000000000085000000840000008c] (j % 14)

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

def addr16 : ℕ → ℕ := fun j => match j with
      | 206 => 1
      | 207 => 2
      | 228 => 3
      | 234 => 4
      | _ => 0

abbrev scheme17 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a39c90b5ae0b293c

abbrev addr17 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

def addr18 : ℕ → ℕ := fun j => readGuide #[0x8000000060000000000000000000000070000000b00000009000000000000000c0000000a00000005000000000000000000000000] (j % 19)

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme20 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e3c33c55f7329820

abbrev addr20 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme21 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0e4c878e0170700a

def addr21 : ℕ → ℕ := fun j => match j with
      | 28 => 13
      | 252 => 14
      | _ => 0

abbrev scheme22 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0ca117e94f8d8a5f

abbrev addr22 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme23 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_35e142cadf29a663

abbrev addr23 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme24 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a34a3bf8e3abf0bf

def addr24 : ℕ → ℕ := fun j => readGuide #[0x120000000f00000000000000100000001100000000000000130000000000000000] (j % 9)

abbrev scheme25 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f407f483a407cf4b

abbrev addr25 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme26 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_74ab85ec4769ea72

abbrev addr26 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme27 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a128111b2dc637fd

def addr27 : ℕ → ℕ := fun j => match j with
      | 44 => 20
      | 156 => 21
      | 172 => 22
      | _ => 0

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

def addr36 : ℕ → ℕ := fun j => match j with
      | 243 => 23
      | _ => 0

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

def addr42 : ℕ → ℕ := fun j => readGuide #[0x1a000000000000001d0000001e000000190000001c0000000000000018000000000000001b00000000] (j % 11)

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

def addr49 : ℕ → ℕ := fun j => readGuide #[0x2200000000000000240000002300000020000000000000001f0000002100000000] (j % 11)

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
  | 1 => ⟨4, some ⟨scheme1, [0, 15, 16], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [0, 15, 17, 2, 16], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [2, 18, 16, 19], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [0, 15, 16, 18], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [1, 16, 18, 15, 20, 21, 22], addr5⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [18, 0, 16, 17], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [18, 3, 21, 23], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [15, 0, 16, 18, 24], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [18, 12, 23, 21, 25, 26], addr9⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [0, 15, 27, 24, 19], addr10⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [5, 16, 18, 21, 22, 28], addr11⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [0, 15, 28, 29, 30], addr12⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [0, 16, 31, 28, 32], addr13⟩⟩
  | 14 => ⟨4, some ⟨scheme14, [18, 0, 33, 16, 15], addr14⟩⟩
  | 15 => ⟨4, some ⟨scheme15, [15, 0, 34], addr15⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 15, 2, 16, 6, 17, 18, 19, 20, 21, 22, 23, 24], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [0, 17, 15, 1, 25], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [0, 25, 1, 21, 16, 26, 6, 27, 28, 29, 30, 31], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0, 15, 17, 16, 1], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [0, 15, 17, 16, 25], addr20⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [0, 17, 1, 15, 3, 32, 23, 33, 34, 35], addr21⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [0, 15, 17, 16, 25], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [0, 15, 17, 32, 26, 25], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [0, 25, 1, 27, 23, 26, 13, 21, 36, 19, 14, 37, 38, 39], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [0, 15, 17, 37, 25], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [0, 15, 17, 37], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [0, 25, 5, 40, 21, 12, 19, 41, 6, 14, 26, 36, 34, 35, 42, 43], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [0, 15, 17, 37, 25, 44], addr28⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [0, 15, 17, 32, 14, 37], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [0, 17, 15, 1, 25], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [0, 15, 17, 32, 14, 37, 39], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [0, 15, 17, 44, 25], addr32⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [0, 25, 37, 15, 6, 18], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [0, 15, 17, 45, 25], addr34⟩⟩
  | 35 => ⟨8, some ⟨scheme35, [0, 17, 25, 37, 39, 46], addr35⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [0, 15, 17, 44, 5, 37], addr36⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [0, 15, 25, 40, 47], addr37⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [0, 25, 27, 37, 21, 36], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [0, 15, 17, 25, 44], addr39⟩⟩
  | 40 => ⟨8, some ⟨scheme40, [0, 15, 17, 32, 14, 44], addr40⟩⟩
  | 41 => ⟨8, some ⟨scheme41, [0, 25, 40, 44, 1], addr41⟩⟩
  | 42 => ⟨8, some ⟨scheme42, [0, 15, 2, 17, 27, 21, 18, 23, 6, 37, 14, 41, 30, 20, 16, 48, 49], addr42⟩⟩
  | 43 => ⟨8, some ⟨scheme43, [0, 15, 37, 17, 44, 45], addr43⟩⟩
  | 44 => ⟨8, some ⟨scheme44, [0, 25, 17, 37, 15], addr44⟩⟩
  | 45 => ⟨8, some ⟨scheme45, [0, 25, 37, 21], addr45⟩⟩
  | 46 => ⟨8, some ⟨scheme46, [0, 17, 15, 37, 1, 25], addr46⟩⟩
  | 47 => ⟨8, some ⟨scheme47, [0, 25, 40, 37, 50, 21], addr47⟩⟩
  | 48 => ⟨8, some ⟨scheme48, [0, 15, 37, 25, 49], addr48⟩⟩
  | 49 => ⟨8, some ⟨scheme49, [0, 2, 21, 17, 23, 51, 37, 14, 26, 15, 43, 38, 45, 35, 52, 53], addr49⟩⟩
  | 50 => ⟨8, some ⟨scheme50, [0, 15, 25, 27, 38, 37], addr50⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0, 1, 15, 2, 16, 3], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0, 15, 2, 16, 4, 17, 5], addr52⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [0], addr53⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [0], addr54⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [15, 0, 18, 6, 19, 7, 8, 9, 10, 11, 20], addr55⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [10, 15, 0, 5, 18, 12, 3], addr56⟩⟩
  | 57 => ⟨12, some ⟨scheme57, [0], addr57⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [0], addr58⟩⟩
  | 59 => ⟨12, some ⟨scheme59, [0], addr59⟩⟩
  | 60 => ⟨12, some ⟨scheme60, [0], addr60⟩⟩
  | 61 => ⟨12, some ⟨scheme61, [6, 15, 10, 21, 0, 17, 1], addr61⟩⟩
  | 62 => ⟨12, some ⟨scheme62, [15, 5, 0, 16, 22, 12, 23], addr62⟩⟩
  | 63 => ⟨12, some ⟨scheme63, [0], addr63⟩⟩
  | 64 => ⟨12, some ⟨scheme64, [0], addr64⟩⟩
  | 65 => ⟨12, some ⟨scheme65, [15, 2, 0, 17, 18], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x8e0000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

end Levine.ChartWalshPrice.SignedPivot4_117


namespace Levine.ChartWalshPrice.SignedPivot4_117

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

end Levine.ChartWalshPrice.SignedPivot4_117
