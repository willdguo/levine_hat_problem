import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_116Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_116

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_116


namespace Levine.ChartWalshPrice.SignedPivot4_116

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 116 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_116


namespace Levine.ChartWalshPrice.SignedPivot4_116

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => match j with
      | 12 => 144
      | _ => 0

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => match j with
      | 4 => 145
      | 8 => 146
      | 12 => 147
      | _ => 0

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => match j with
      | 12 => 148
      | _ => 0

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

def addr4 : ℕ → ℕ := fun j => match j with
      | 12 => 149
      | _ => 0

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

def addr5 : ℕ → ℕ := fun j => match j with
      | 4 => 150
      | 12 => 151
      | _ => 0

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => match j with
      | 0 => 152
      | 4 => 153
      | 12 => 154
      | _ => 0

abbrev scheme7 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_73e5f17bd7aae0af

def addr7 : ℕ → ℕ := fun j => match j with
      | 8 => 155
      | 12 => 156
      | _ => 0

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => match j with
      | 4 => 157
      | 8 => 158
      | 12 => 159
      | _ => 0

abbrev scheme9 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0abb1d4c1a504c20

def addr9 : ℕ → ℕ := fun j => match j with
      | 12 => 160
      | _ => 0

abbrev scheme10 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1041d7e6ae7d474a

def addr10 : ℕ → ℕ := fun j => match j with
      | 4 => 161
      | 8 => 162
      | 12 => 163
      | _ => 0

abbrev scheme11 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_8405f811101fee93

def addr11 : ℕ → ℕ := fun j => match j with
      | 0 => 164
      | 4 => 165
      | 12 => 166
      | _ => 0

abbrev scheme12 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_25b6b54486d09a97

def addr12 : ℕ → ℕ := fun j => match j with
      | 0 => 167
      | 4 => 168
      | 12 => 169
      | _ => 0

abbrev scheme13 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_f136ed4dba154a55

def addr13 : ℕ → ℕ := fun j => match j with
      | 4 => 170
      | 8 => 171
      | 12 => 172
      | _ => 0

abbrev scheme14 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_203625f9b8f1155a

def addr14 : ℕ → ℕ := fun j => match j with
      | 12 => 173
      | _ => 0

abbrev scheme15 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_6ca3909b360bd5cb

def addr15 : ℕ → ℕ := fun j => match j with
      | 4 => 174
      | 8 => 175
      | 12 => 176
      | _ => 0

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme17 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a39c90b5ae0b293c

abbrev addr17 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

def addr18 : ℕ → ℕ := fun j => readGuide #[0x4000000000000000500000002000000030000000600000000] (j % 7)

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

def addr19 : ℕ → ℕ := fun j => match j with
      | 115 => 7
      | _ => 0

abbrev scheme20 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e3c33c55f7329820

abbrev addr20 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme21 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0e4c878e0170700a

def addr21 : ℕ → ℕ := fun j => match j with
      | 88 => 8
      | _ => 0

abbrev scheme22 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0ca117e94f8d8a5f

def addr22 : ℕ → ℕ := fun j => match j with
      | 69 => 9
      | _ => 0

abbrev scheme23 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_35e142cadf29a663

def addr23 : ℕ → ℕ := fun j => match j with
      | 66 => 10
      | 134 => 11
      | _ => 0

abbrev scheme24 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a34a3bf8e3abf0bf

def addr24 : ℕ → ℕ := fun j => readGuide #[0x10000000000000000f0000000000000000000000000000000c000000000000000e00000012000000000000000d00000014000000000000000000000000000000000000000000000013000000000000001100000015] (j % 23)

abbrev scheme25 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f407f483a407cf4b

def addr25 : ℕ → ℕ := fun j => match j with
      | 59 => 22
      | 247 => 23
      | _ => 0

abbrev scheme26 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_74ab85ec4769ea72

def addr26 : ℕ → ℕ := fun j => readGuide #[0x1b00000000000000190000001c000000180000001a00000000] (j % 7)

abbrev scheme27 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a128111b2dc637fd

def addr27 : ℕ → ℕ := fun j => match j with
      | 51 => 29
      | 102 => 30
      | 216 => 31
      | _ => 0

abbrev scheme28 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f24af0217d1636eb

def addr28 : ℕ → ℕ := fun j => match j with
      | 85 => 32
      | 135 => 33
      | 139 => 34
      | 141 => 35
      | _ => 0

abbrev scheme29 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e0dd8b5ee572a8c2

def addr29 : ℕ → ℕ := fun j => match j with
      | 70 => 36
      | 102 => 37
      | 157 => 38
      | 221 => 39
      | _ => 0

abbrev scheme30 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_398f3527509ffb0c

def addr30 : ℕ → ℕ := fun j => match j with
      | 255 => 40
      | _ => 0

abbrev scheme31 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_868b66ce4c3315e2

def addr31 : ℕ → ℕ := fun j => readGuide #[0x35000000000000000000000000000000000000002b000000000000002a00000030000000000000000000000000000000000000000000000034000000330000000000000032000000000000000000000000000000000000000000000000000000000000002f0000002e00000000000000000000002d0000002c00000000000000000000003100000029] (j % 38)

abbrev scheme32 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_31d0a63780a3ccca

def addr32 : ℕ → ℕ := fun j => match j with
      | 51 => 54
      | 119 => 55
      | _ => 0

abbrev scheme33 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_883b64c796d9f3ec

def addr33 : ℕ → ℕ := fun j => readGuide #[0x390000003a000000000000000000000000000000000000003b0000000000000000000000380000003c00000000] (j % 12)

abbrev scheme34 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_637570acdb055283

def addr34 : ℕ → ℕ := fun j => match j with
      | 38 => 61
      | 98 => 62
      | _ => 0

abbrev scheme35 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_881dbb44acb94192

def addr35 : ℕ → ℕ := fun j => readGuide #[0x4300000042000000450000003f0000004400000040000000000000000000000041000000000000000000000000] (j % 15)

abbrev scheme36 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b253186a028ec7ff

def addr36 : ℕ → ℕ := fun j => readGuide #[0x49000000000000004e0000004800000000000000000000004c0000004a0000004b0000004d0000004700000000000000000000004600000000000000000000004f] (j % 18)

abbrev scheme37 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b322b982bf2eeb1a

def addr37 : ℕ → ℕ := fun j => match j with
      | 15 => 80
      | 21 => 81
      | 38 => 82
      | 110 => 83
      | _ => 0

abbrev scheme38 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_ff904a991bca8209

def addr38 : ℕ → ℕ := fun j => readGuide #[0x5600000000000000000000005500000054000000580000005b000000000000005c0000005900000000000000000000005a00000000000000570000000000000000] (j % 18)

abbrev scheme39 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_dde25466afecee27

def addr39 : ℕ → ℕ := fun j => match j with
      | 51 => 93
      | 102 => 94
      | 187 => 95
      | 221 => 96
      | _ => 0

abbrev scheme40 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_139f402765a2ec50

def addr40 : ℕ → ℕ := fun j => readGuide #[0x610000006500000064000000620000006300000000] (j % 6)

abbrev scheme41 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_eb14a9ed75c0252c

def addr41 : ℕ → ℕ := fun j => match j with
      | 3 => 102
      | _ => 0

abbrev scheme42 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e075e54caf3f06ad

def addr42 : ℕ → ℕ := fun j => match j with
      | 3 => 103
      | 13 => 104
      | 88 => 105
      | 255 => 106
      | _ => 0

abbrev scheme43 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f55a2996f543bf1e

def addr43 : ℕ → ℕ := fun j => match j with
      | 67 => 107
      | 70 => 108
      | 78 => 109
      | 255 => 110
      | _ => 0

abbrev scheme44 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_65c90a218861fe5f

def addr44 : ℕ → ℕ := fun j => readGuide #[0x7400000072000000760000000000000071000000000000007000000000000000000000000000000075000000000000006f0000000000000000000000000000000000000000000000730000000000000000000000000000000000000000] (j % 24)

abbrev scheme45 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a7aa897fa89a2339

def addr45 : ℕ → ℕ := fun j => readGuide #[0x7b0000000000000000000000770000000000000000000000000000007a000000790000007800000000] (j % 11)

abbrev scheme46 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_d9cfe220d462cdf9

def addr46 : ℕ → ℕ := fun j => match j with
      | 38 => 124
      | 70 => 125
      | 93 => 126
      | 143 => 127
      | _ => 0

abbrev scheme47 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_9953afa94d668d96

def addr47 : ℕ → ℕ := fun j => match j with
      | 7 => 128
      | 13 => 129
      | 93 => 130
      | _ => 0

abbrev scheme48 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_d6b992f07b5a2046

def addr48 : ℕ → ℕ := fun j => readGuide #[0x8300000085000000000000000000000086000000870000000000000084] (j % 9)

abbrev scheme49 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_59339bc3a06abb6f

def addr49 : ℕ → ℕ := fun j => readGuide #[0x890000000000000000000000000000008d000000880000008b00000000000000000000008a0000008c] (j % 11)

abbrev scheme50 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7d424a298d87e5aa

def addr50 : ℕ → ℕ := fun j => match j with
      | 3 => 142
      | 247 => 143
      | _ => 0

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

def addr65 : ℕ → ℕ := fun j => match j with
      | 111 => 1
      | _ => 0

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [13, 0], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [13, 12], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [13, 0, 2], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [13, 0], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [13, 0], addr5⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [13, 12], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [13, 11], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [13, 12], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [13, 0], addr9⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [13, 12], addr10⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [13, 12], addr11⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [13, 12], addr12⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [13, 12], addr13⟩⟩
  | 14 => ⟨4, some ⟨scheme14, [13, 0], addr14⟩⟩
  | 15 => ⟨4, some ⟨scheme15, [13, 12], addr15⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 13, 14, 2, 15, 16, 17, 18, 19, 8, 10, 20, 21, 22], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [0, 13, 15, 2, 23, 16], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [0, 13, 16, 15, 18, 24, 8, 25, 26, 27], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0, 13, 16, 23, 8, 24, 28, 29, 14, 30, 31], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [0, 13, 14, 32, 2, 15, 33, 34], addr20⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [0, 13, 16, 2, 33, 35, 8, 18, 17, 27, 28, 22, 36], addr21⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [0, 13, 16, 15, 29, 17, 8, 27, 37, 25, 38], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [0, 13, 38, 34, 2, 37, 28, 39, 22, 40, 41, 42, 43], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [0, 13, 24, 8, 2, 40, 26, 32, 44, 45, 46], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [0, 14, 13, 2, 32, 47, 48, 24, 34, 49, 50, 51], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [0, 13, 34, 16, 8, 39, 22, 52, 37, 2, 44, 40, 28, 26, 53], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [0, 13, 14, 2, 16, 40, 37, 15, 19, 54, 22, 26, 55, 56], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [0, 13, 15, 16, 47, 8, 37, 40, 3, 49, 17, 29], addr28⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [0, 13, 14, 34, 24, 15, 8, 16, 57, 58, 59, 52], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [0, 14, 13, 2, 47, 16, 58, 5, 8, 42], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [0, 13, 24, 26, 25, 34, 3, 8, 49, 39, 15, 60, 61, 62, 63], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [0, 13, 16, 47, 2, 8, 29, 3, 37, 41, 15, 11], addr32⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [0, 13, 34, 2, 40, 56, 39, 64, 28, 8, 44, 16, 65, 66], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [0, 13, 14, 16, 12, 32, 15, 42, 34, 19, 38, 67], addr34⟩⟩
  | 35 => ⟨8, some ⟨scheme35, [0, 13, 16, 14, 2, 47, 8, 40, 33, 20, 28, 15, 24, 68, 69, 70], addr35⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [0, 13, 16, 15, 2, 25, 5, 9, 23, 38, 24, 52, 71, 72, 73], addr36⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [0, 13, 16, 47, 34, 2, 15, 32, 39, 26], addr37⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [0, 13, 38, 62, 25, 74, 15, 52, 5, 2, 40, 75, 76], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [0, 13, 38, 33, 8, 41, 32, 28, 16], addr39⟩⟩
  | 40 => ⟨8, some ⟨scheme40, [0, 13, 15, 40, 49, 77, 12, 5, 30, 76, 78], addr40⟩⟩
  | 41 => ⟨8, some ⟨scheme41, [0, 13, 15, 23, 37, 2, 16, 17, 53], addr41⟩⟩
  | 42 => ⟨8, some ⟨scheme42, [0, 13, 2, 24, 74, 26, 79, 11, 25, 15], addr42⟩⟩
  | 43 => ⟨8, some ⟨scheme43, [0, 13, 15, 2, 76, 16, 8, 19, 52, 32, 61, 23], addr43⟩⟩
  | 44 => ⟨8, some ⟨scheme44, [0, 13, 16, 37, 2, 28, 8, 33, 15, 64, 68, 69, 80, 81], addr44⟩⟩
  | 45 => ⟨8, some ⟨scheme45, [0, 13, 38, 48, 8, 29, 37, 41, 15, 16, 2, 80, 55, 42, 34, 82], addr45⟩⟩
  | 46 => ⟨8, some ⟨scheme46, [0, 13, 15, 40, 47, 83, 48, 84, 2, 85, 86], addr46⟩⟩
  | 47 => ⟨8, some ⟨scheme47, [0, 13, 15, 23, 47, 2, 25, 29, 19, 77, 87], addr47⟩⟩
  | 48 => ⟨8, some ⟨scheme48, [0, 13, 47, 16, 40, 2, 39, 58, 8, 49, 19, 88, 89], addr48⟩⟩
  | 49 => ⟨8, some ⟨scheme49, [0, 13, 16, 2, 48, 15, 58, 90, 19, 27, 26, 68, 91, 92], addr49⟩⟩
  | 50 => ⟨8, some ⟨scheme50, [0, 13, 15, 28, 49, 25, 17, 8, 81, 68, 69, 93], addr50⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0, 13, 14, 15, 1, 16], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0, 14, 17, 2, 18, 13, 3, 15, 4], addr52⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [0, 14, 19, 2, 13, 20, 21], addr53⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [0, 14, 22, 20, 2, 17], addr54⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [2, 0, 14, 5, 3, 6, 20], addr55⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [0, 14, 20, 23, 2, 7], addr56⟩⟩
  | 57 => ⟨12, some ⟨scheme57, [0, 14, 18, 8, 24], addr57⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [0, 14, 8, 25, 9], addr58⟩⟩
  | 59 => ⟨12, some ⟨scheme59, [0, 14, 22, 18, 20, 3, 8, 7, 26], addr59⟩⟩
  | 60 => ⟨12, some ⟨scheme60, [0, 2, 14, 18, 27, 28, 22], addr60⟩⟩
  | 61 => ⟨12, some ⟨scheme61, [0, 14, 17, 8, 26, 29, 27], addr61⟩⟩
  | 62 => ⟨12, some ⟨scheme62, [2, 0, 14, 23, 20, 30, 29], addr62⟩⟩
  | 63 => ⟨12, some ⟨scheme63, [2, 14, 0, 20, 30, 18], addr63⟩⟩
  | 64 => ⟨12, some ⟨scheme64, [0, 14, 17, 20, 5, 18], addr64⟩⟩
  | 65 => ⟨12, some ⟨scheme65, [2, 0, 14, 8, 23, 20, 18, 29], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0xb20000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

end Levine.ChartWalshPrice.SignedPivot4_116


namespace Levine.ChartWalshPrice.SignedPivot4_116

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

end Levine.ChartWalshPrice.SignedPivot4_116
