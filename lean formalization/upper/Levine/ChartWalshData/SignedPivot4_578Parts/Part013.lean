import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_578Parts.Part012

namespace Levine.ChartWalshPrice.SignedPivot4_578

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => match j with
      | 4 => 8194
      | 6 => 12318
      | _ => 0

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => match j with
      | 6 => 8202
      | _ => 0

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

abbrev addr3 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

def addr4 : ℕ → ℕ := fun j => match j with
      | 2 => 12290
      | 4 => 4
      | 6 => 8
      | _ => 0

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

abbrev addr5 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => match j with
      | 2 => 12
      | 4 => 12314
      | 6 => 8198
      | _ => 0

abbrev scheme7 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_73e5f17bd7aae0af

def addr7 : ℕ → ℕ := fun j => match j with
      | 6 => 16
      | _ => 0

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => match j with
      | 2 => 12294
      | 4 => 20
      | 6 => 24
      | _ => 0

abbrev scheme9 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0abb1d4c1a504c20

def addr9 : ℕ → ℕ := fun j => match j with
      | 6 => 12310
      | _ => 0

abbrev scheme10 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1041d7e6ae7d474a

def addr10 : ℕ → ℕ := fun j => match j with
      | 2 => 28
      | 4 => 12306
      | _ => 0

abbrev scheme11 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_8405f811101fee93

def addr11 : ℕ → ℕ := fun j => match j with
      | 4 => 32
      | _ => 0

abbrev scheme12 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_25b6b54486d09a97

def addr12 : ℕ → ℕ := fun j => match j with
      | 2 => 36
      | 4 => 40
      | _ => 0

abbrev scheme13 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_f136ed4dba154a55

def addr13 : ℕ → ℕ := fun j => match j with
      | 6 => 12302
      | _ => 0

abbrev scheme14 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_203625f9b8f1155a

def addr14 : ℕ → ℕ := fun j => match j with
      | 4 => 12298
      | _ => 0

abbrev scheme15 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_6ca3909b360bd5cb

def addr15 : ℕ → ℕ := fun j => match j with
      | 2 => 8206
      | _ => 0

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

def addr16 : ℕ → ℕ := fun j => match j with
      | 116 => 2
      | _ => 0

abbrev scheme17 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a39c90b5ae0b293c

abbrev addr17 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

def addr18 : ℕ → ℕ := fun j => match j with
      | 43 => 102
      | 55 => 14
      | 115 => 18
      | _ => 0

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

def addr19 : ℕ → ℕ := fun j => match j with
      | 83 => 174
      | 115 => 178
      | _ => 0

abbrev scheme20 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e3c33c55f7329820

abbrev addr20 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme21 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0e4c878e0170700a

def addr21 : ℕ → ℕ := fun j => match j with
      | 86 => 126
      | _ => 0

abbrev scheme22 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0ca117e94f8d8a5f

def addr22 : ℕ → ℕ := fun j => match j with
      | 65 => 142
      | 71 => 106
      | 116 => 22
      | 150 => 26
      | _ => 0

abbrev scheme23 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_35e142cadf29a663

def addr23 : ℕ → ℕ := fun j => match j with
      | 39 => 6
      | 148 => 146
      | _ => 0

abbrev scheme24 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a34a3bf8e3abf0bf

abbrev addr24 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme25 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f407f483a407cf4b

abbrev addr25 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme26 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_74ab85ec4769ea72

abbrev addr26 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme27 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a128111b2dc637fd

def addr27 : ℕ → ℕ := fun j => match j with
      | 86 => 78
      | 87 => 30
      | _ => 0

abbrev scheme28 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f24af0217d1636eb

abbrev addr28 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme29 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e0dd8b5ee572a8c2

def addr29 : ℕ → ℕ := fun j => match j with
      | 39 => 34
      | _ => 0

abbrev scheme30 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_398f3527509ffb0c

abbrev addr30 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme31 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_868b66ce4c3315e2

abbrev addr31 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme32 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_31d0a63780a3ccca

abbrev addr32 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme33 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_883b64c796d9f3ec

def addr33 : ℕ → ℕ := fun j => match j with
      | 39 => 62
      | 159 => 150
      | _ => 0

abbrev scheme34 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_637570acdb055283

abbrev addr34 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme35 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_881dbb44acb94192

abbrev addr35 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme36 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b253186a028ec7ff

def addr36 : ℕ → ℕ := fun j => match j with
      | 20 => 110
      | 54 => 130
      | 244 => 4114
      | _ => 0

abbrev scheme37 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b322b982bf2eeb1a

def addr37 : ℕ → ℕ := fun j => match j with
      | 244 => 114
      | _ => 0

abbrev scheme38 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_ff904a991bca8209

def addr38 : ℕ → ℕ := fun j => readGuide #[0x5200000000000000ba00000000000000000000002e000000000000009a00000076000000000000005a00000000000000000000002a00000000000000000000000000000000000000260000005600000000] (j % 21)

abbrev scheme39 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_dde25466afecee27

def addr39 : ℕ → ℕ := fun j => match j with
      | 111 => 50
      | _ => 0

abbrev scheme40 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_139f402765a2ec50

def addr40 : ℕ → ℕ := fun j => match j with
      | 114 => 10
      | 115 => 122
      | _ => 0

abbrev scheme41 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_eb14a9ed75c0252c

def addr41 : ℕ → ℕ := fun j => match j with
      | 43 => 66
      | 55 => 134
      | _ => 0

abbrev scheme42 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e075e54caf3f06ad

def addr42 : ℕ → ℕ := fun j => match j with
      | 54 => 70
      | 55 => 138
      | 246 => 158
      | _ => 0

abbrev scheme43 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f55a2996f543bf1e

def addr43 : ℕ → ℕ := fun j => readGuide #[0x5e000000000000101a000000000000000000000000000000000000000000000000000000620000000000000000000000b6000010020000004a0000100600000000] (j % 19)

abbrev scheme44 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_65c90a218861fe5f

abbrev addr44 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme45 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a7aa897fa89a2339

def addr45 : ℕ → ℕ := fun j => match j with
      | 87 => 162
      | 180 => 4118
      | _ => 0

abbrev scheme46 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_d9cfe220d462cdf9

abbrev addr46 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme47 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_9953afa94d668d96

abbrev addr47 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme48 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_d6b992f07b5a2046

def addr48 : ℕ → ℕ := fun j => match j with
      | 253 => 54
      | _ => 0

abbrev scheme49 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_59339bc3a06abb6f

def addr49 : ℕ → ℕ := fun j => match j with
      | 87 => 166
      | 182 => 58
      | _ => 0

abbrev scheme50 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7d424a298d87e5aa

def addr50 : ℕ → ℕ := fun j => readGuide #[0xaa00000000000000be0000100e0000100a000000000000101e] (j % 9)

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
  | 1 => ⟨4, some ⟨scheme1, [59, 1, 60], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [59, 7], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [59, 22, 61, 62], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [59, 1], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [59, 0], addr5⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [59, 1], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [59, 56], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [59, 1], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [59, 0], addr9⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [59, 58], addr10⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [59, 27, 61], addr11⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [59, 1, 63], addr12⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [59, 21, 64], addr13⟩⟩
  | 14 => ⟨4, some ⟨scheme14, [59, 0, 23], addr14⟩⟩
  | 15 => ⟨4, some ⟨scheme15, [59, 1, 65, 66], addr15⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 59, 60, 61, 62, 63, 18, 19, 20, 64, 65], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [0, 59, 60, 65, 19, 63], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [0, 59, 60, 65, 66, 67, 20, 21, 22, 68], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [22, 59, 60, 61, 7, 69, 23], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [22, 59, 60, 68, 70, 64], addr20⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [0, 59, 60, 66, 71, 69, 72], addr21⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [0, 59, 60, 64, 63, 73, 74, 1, 24], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [0, 59, 60, 25, 75, 22, 26], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [0, 59, 60, 15, 61, 66], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [0, 59, 4, 61, 7, 64, 60], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [25, 59, 60, 68, 63, 73, 22, 27, 28, 76, 77], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [0, 59, 27, 60, 66, 62, 68, 78, 79], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [0, 59, 22, 60, 63, 68, 80, 27, 25, 81], addr28⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [25, 59, 60, 62, 68, 73, 82, 29, 83], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [0, 59, 60, 62, 19, 79, 84, 85], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [0, 59, 60, 2, 61, 86, 21, 68, 83, 30, 31, 32, 87], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [22, 59, 60, 84, 27, 83, 63, 85, 33, 88], addr32⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [0, 59, 60, 21, 89, 34, 90], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [0, 59, 60, 68, 35, 63, 36], addr34⟩⟩
  | 35 => ⟨8, some ⟨scheme35, [0, 59, 15, 35, 67, 68, 37, 19, 70], addr35⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [0, 59, 60, 27, 7, 62, 21, 73, 23, 81, 63, 38, 39, 40, 41], addr36⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [0, 59, 60, 21, 84, 63, 91], addr37⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [25, 59, 60, 0, 92, 73, 42, 43], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [22, 59, 60, 84, 0, 67, 72, 73, 44, 93], addr39⟩⟩
  | 40 => ⟨8, some ⟨scheme40, [25, 59, 60, 37, 92, 45, 94, 11, 91, 46, 47], addr40⟩⟩
  | 41 => ⟨8, some ⟨scheme41, [0, 59, 60, 27, 83, 48, 95, 79, 92, 49, 50, 51], addr41⟩⟩
  | 42 => ⟨8, some ⟨scheme42, [25, 60, 59, 66, 21, 94, 83, 45, 88, 79, 91, 96, 97], addr42⟩⟩
  | 43 => ⟨8, some ⟨scheme43, [25, 59, 60, 0, 63, 21, 35, 84, 98], addr43⟩⟩
  | 44 => ⟨8, some ⟨scheme44, [0, 59, 60, 63, 73, 84, 94, 52], addr44⟩⟩
  | 45 => ⟨8, some ⟨scheme45, [0, 59, 60, 36, 61, 23, 90, 25, 15, 72, 53, 54], addr45⟩⟩
  | 46 => ⟨8, some ⟨scheme46, [22, 59, 60, 61, 0, 83, 99, 55], addr46⟩⟩
  | 47 => ⟨8, some ⟨scheme47, [22, 59, 60, 79, 0, 27, 39, 90, 68, 80, 56, 100, 101], addr47⟩⟩
  | 48 => ⟨8, some ⟨scheme48, [22, 59, 60, 84, 83, 91], addr48⟩⟩
  | 49 => ⟨8, some ⟨scheme49, [0, 59, 21, 62, 79, 60, 19, 66], addr49⟩⟩
  | 50 => ⟨8, some ⟨scheme50, [0, 59, 60, 63, 61, 102, 56, 57], addr50⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0, 59, 1, 2, 3], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0, 4, 1, 5, 60], addr52⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [0, 59, 1, 61, 3, 6], addr53⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [4, 7, 62, 60], addr54⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [0, 4, 5, 60], addr55⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [0, 59, 1, 63, 5, 8, 64, 3, 9, 65, 66], addr56⟩⟩
  | 57 => ⟨12, some ⟨scheme57, [0, 65, 4, 63, 67], addr57⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [0, 3, 68, 69, 59, 1, 10, 4, 11], addr58⟩⟩
  | 59 => ⟨12, some ⟨scheme59, [0, 63, 1, 59, 3], addr59⟩⟩
  | 60 => ⟨12, some ⟨scheme60, [0, 1, 4, 3], addr60⟩⟩
  | 61 => ⟨12, some ⟨scheme61, [0, 59, 8, 70], addr61⟩⟩
  | 62 => ⟨12, some ⟨scheme62, [0, 4, 1, 5, 60, 12, 13], addr62⟩⟩
  | 63 => ⟨12, some ⟨scheme63, [0, 1, 59, 68, 3, 65, 71, 14, 72], addr63⟩⟩
  | 64 => ⟨12, some ⟨scheme64, [0, 13, 59, 1, 11, 73, 15, 12, 64, 16, 17], addr64⟩⟩
  | 65 => ⟨12, some ⟨scheme65, [0, 4, 13], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x3b]

end Levine.ChartWalshPrice.SignedPivot4_578
