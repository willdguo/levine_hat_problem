import Levine.ChartWalshData.SignedPivot4_720Parts.Cache
import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_720Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot4_720

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => match j with
      | 6 => 20
      | 12 => 24
      | _ => 0

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => readGuide #[0x2800000000000000240000001c000000200000002c] (j % 7)

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => match j with
      | 6 => 48
      | _ => 0

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

def addr4 : ℕ → ℕ := fun j => match j with
      | 6 => 52
      | 10 => 56
      | 12 => 60
      | _ => 0

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

def addr5 : ℕ → ℕ := fun j => match j with
      | 2 => 64
      | 12 => 68
      | _ => 0

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => match j with
      | 6 => 72
      | 12 => 76
      | _ => 0

abbrev scheme7 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_73e5f17bd7aae0af

def addr7 : ℕ → ℕ := fun j => match j with
      | 12 => 80
      | _ => 0

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => readGuide #[0x58000000640000000000000060000000540000005c00000000] (j % 7)

abbrev scheme9 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0abb1d4c1a504c20

def addr9 : ℕ → ℕ := fun j => match j with
      | 6 => 104
      | 10 => 108
      | 12 => 112
      | _ => 0

abbrev scheme10 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1041d7e6ae7d474a

def addr10 : ℕ → ℕ := fun j => readGuide #[0x80000000000000007c000000740000007800000084] (j % 7)

abbrev scheme11 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_8405f811101fee93

def addr11 : ℕ → ℕ := fun j => match j with
      | 6 => 136
      | 12 => 140
      | _ => 0

abbrev scheme12 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_25b6b54486d09a97

def addr12 : ℕ → ℕ := fun j => match j with
      | 6 => 144
      | 12 => 148
      | _ => 0

abbrev scheme13 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_f136ed4dba154a55

def addr13 : ℕ → ℕ := fun j => readGuide #[0x9c000000a4000000000000000000000098000000a0000000a8] (j % 7)

abbrev scheme14 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_203625f9b8f1155a

def addr14 : ℕ → ℕ := fun j => match j with
      | 4 => 172
      | 6 => 176
      | 8 => 4098
      | _ => 0

abbrev scheme15 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_6ca3909b360bd5cb

def addr15 : ℕ → ℕ := fun j => match j with
      | 2 => 180
      | 8 => 184
      | 14 => 188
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

def addr21 : ℕ → ℕ := fun j => match j with
      | 220 => 4
      | _ => 0

abbrev scheme22 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0ca117e94f8d8a5f

abbrev addr22 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme23 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_35e142cadf29a663

abbrev addr23 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme24 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a34a3bf8e3abf0bf

def addr24 : ℕ → ℕ := fun j => match j with
      | 28 => 8
      | _ => 0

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

def addr35 : ℕ → ℕ := fun j => match j with
      | 205 => 12
      | _ => 0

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

def addr41 : ℕ → ℕ := fun j => match j with
      | 93 => 2
      | _ => 0

abbrev scheme42 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e075e54caf3f06ad

abbrev addr42 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme43 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f55a2996f543bf1e

abbrev addr43 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme44 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_65c90a218861fe5f

def addr44 : ℕ → ℕ := fun j => match j with
      | 70 => 16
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
  | 1 => ⟨4, some ⟨scheme1, [10, 6, 11, 12], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [10, 1, 13], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [10, 5, 12, 14, 15], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [10, 8, 14, 12], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [10, 5, 16], addr5⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [10, 5, 14, 11], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [10, 5, 16], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [10, 1, 17], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [10, 0, 11, 12], addr9⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [10, 4, 13, 18], addr10⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [10, 5, 12], addr11⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [10, 5, 15, 12], addr12⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [10, 1, 13], addr13⟩⟩
  | 14 => ⟨4, some ⟨scheme14, [10, 1, 11, 12, 9], addr14⟩⟩
  | 15 => ⟨4, some ⟨scheme15, [10, 0, 4, 14, 13], addr15⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [5, 10, 11, 0, 12, 13, 14, 15, 16], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [5, 10, 0, 12, 3, 17], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [5, 10, 3, 12, 18, 19, 20], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [5, 10, 12, 6, 21], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [5, 10, 3, 22, 1, 23], addr20⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [5, 10, 12, 18, 24, 25, 26, 27, 28, 29], addr21⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [5, 10, 18, 0, 26], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [5, 10, 0, 30, 12], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [5, 10, 12, 31, 0, 13, 32, 33, 34], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [5, 10, 0, 30, 25, 35], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [5, 10, 31, 12, 0], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [5, 10, 24, 0, 12, 29], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [5, 10, 0, 31, 12, 25], addr28⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [5, 10, 1, 36, 3, 13, 37], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [5, 10, 0, 31, 3, 38], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [5, 10, 31, 39, 0, 25], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [5, 10, 26, 1], addr32⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [5, 10, 12, 31, 0, 40, 26, 41], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [5, 10, 3, 30, 12, 37], addr34⟩⟩
  | 35 => ⟨8, some ⟨scheme35, [5, 10, 12, 37, 0, 34, 1, 18], addr35⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [10, 12, 0, 30, 6], addr36⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [5, 10, 0, 12, 31, 13], addr37⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [5, 10, 31, 12, 0, 42], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [5, 31, 10, 0, 26, 12, 30], addr39⟩⟩
  | 40 => ⟨8, some ⟨scheme40, [5, 10, 6, 31, 0, 42], addr40⟩⟩
  | 41 => ⟨8, some ⟨scheme41, [5, 10, 31, 0, 43, 17, 18], addr41⟩⟩
  | 42 => ⟨8, some ⟨scheme42, [5, 10, 24, 0, 12, 34, 28, 18, 14, 43, 44], addr42⟩⟩
  | 43 => ⟨8, some ⟨scheme43, [5, 10, 12, 11, 0, 34], addr43⟩⟩
  | 44 => ⟨8, some ⟨scheme44, [5, 26, 31, 12, 7], addr44⟩⟩
  | 45 => ⟨8, some ⟨scheme45, [5, 10, 30, 1, 24, 6], addr45⟩⟩
  | 46 => ⟨8, some ⟨scheme46, [5, 26, 31, 12, 0, 1, 8, 13, 21, 37], addr46⟩⟩
  | 47 => ⟨8, some ⟨scheme47, [5, 10, 12, 3, 37], addr47⟩⟩
  | 48 => ⟨8, some ⟨scheme48, [5, 26, 30, 45], addr48⟩⟩
  | 49 => ⟨8, some ⟨scheme49, [5, 10, 37, 12, 46, 47], addr49⟩⟩
  | 50 => ⟨8, some ⟨scheme50, [5, 10, 31, 12, 6], addr50⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0], addr52⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [0], addr53⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [0], addr54⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [0], addr55⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [0], addr56⟩⟩
  | 57 => ⟨12, some ⟨scheme57, [0], addr57⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [0], addr58⟩⟩
  | 59 => ⟨12, some ⟨scheme59, [0, 1, 10, 11], addr59⟩⟩
  | 60 => ⟨12, some ⟨scheme60, [11, 2, 3, 4], addr60⟩⟩
  | 61 => ⟨12, some ⟨scheme61, [3, 11, 1], addr61⟩⟩
  | 62 => ⟨12, some ⟨scheme62, [1, 11, 0], addr62⟩⟩
  | 63 => ⟨12, some ⟨scheme63, [2, 11, 5], addr63⟩⟩
  | 64 => ⟨12, some ⟨scheme64, [5, 3, 11, 0], addr64⟩⟩
  | 65 => ⟨12, some ⟨scheme65, [5, 0], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0xc10000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

end Levine.ChartWalshPrice.SignedPivot4_720


namespace Levine.ChartWalshPrice.SignedPivot4_720

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidImage0 : Star.test grid4.rotate plan pool guard hints bank ⟨0, by decide⟩ = true :=
  RotatedCache.checkedAt cachedBase_ok cachedExtra_ok (by kernel_check_true)

theorem paidImage1 : Star.test grid4.rotate plan pool guard hints bank ⟨1, by decide⟩ = true :=
  RotatedCache.checkedAt cachedBase_ok cachedExtra_ok (by kernel_check_true)

theorem paidImage2 : Star.test grid4.rotate plan pool guard hints bank ⟨2, by decide⟩ = true :=
  RotatedCache.checkedAt cachedBase_ok cachedExtra_ok (by kernel_check_true)

theorem paidImage3 : Star.test grid4.rotate plan pool guard hints bank ⟨3, by decide⟩ = true :=
  RotatedCache.checkedAt cachedBase_ok cachedExtra_ok (by kernel_check_true)

theorem paidImage4 : Star.test grid4.rotate plan pool guard hints bank ⟨4, by decide⟩ = true :=
  RotatedCache.checkedAt cachedBase_ok cachedExtra_ok (by kernel_check_true)

theorem paidImage5 : Star.test grid4.rotate plan pool guard hints bank ⟨5, by decide⟩ = true :=
  RotatedCache.checkedAt cachedBase_ok cachedExtra_ok (by kernel_check_true)

theorem paidImage6 : Star.test grid4.rotate plan pool guard hints bank ⟨6, by decide⟩ = true :=
  RotatedCache.checkedAt cachedBase_ok cachedExtra_ok (by kernel_check_true)

theorem paidImage7 : Star.test grid4.rotate plan pool guard hints bank ⟨7, by decide⟩ = true :=
  RotatedCache.checkedAt cachedBase_ok cachedExtra_ok (by kernel_check_true)

end Levine.ChartWalshPrice.SignedPivot4_720


namespace Levine.ChartWalshPrice.SignedPivot4_720

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidImage8 : Star.test grid4.rotate plan pool guard hints bank ⟨8, by decide⟩ = true :=
  RotatedCache.checkedAt cachedBase_ok cachedExtra_ok (by kernel_check_true)

theorem paidImage9 : Star.test grid4.rotate plan pool guard hints bank ⟨9, by decide⟩ = true :=
  RotatedCache.checkedAt cachedBase_ok cachedExtra_ok (by kernel_check_true)

theorem paidImage10 : Star.test grid4.rotate plan pool guard hints bank ⟨10, by decide⟩ = true :=
  RotatedCache.checkedAt cachedBase_ok cachedExtra_ok (by kernel_check_true)

theorem paidImage11 : Star.test grid4.rotate plan pool guard hints bank ⟨11, by decide⟩ = true :=
  RotatedCache.checkedAt cachedBase_ok cachedExtra_ok (by kernel_check_true)

theorem paidImage12 : Star.test grid4.rotate plan pool guard hints bank ⟨12, by decide⟩ = true :=
  RotatedCache.checkedAt cachedBase_ok cachedExtra_ok (by kernel_check_true)

theorem paidImage13 : Star.test grid4.rotate plan pool guard hints bank ⟨13, by decide⟩ = true :=
  RotatedCache.checkedAt cachedBase_ok cachedExtra_ok (by kernel_check_true)

theorem paidImage14 : Star.test grid4.rotate plan pool guard hints bank ⟨14, by decide⟩ = true :=
  RotatedCache.checkedAt cachedBase_ok cachedExtra_ok (by kernel_check_true)

theorem paidImage15 : Star.test grid4.rotate plan pool guard hints bank ⟨15, by decide⟩ = true :=
  RotatedCache.checkedAt cachedBase_ok cachedExtra_ok (by kernel_check_true)

end Levine.ChartWalshPrice.SignedPivot4_720


namespace Levine.ChartWalshPrice.SignedPivot4_720

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidImage16 : Star.test grid4.rotate plan pool guard hints bank ⟨16, by decide⟩ = true :=
  RotatedCache.checkedAt cachedBase_ok cachedExtra_ok (by kernel_check_true)

theorem paidImage17 : Star.test grid4.rotate plan pool guard hints bank ⟨17, by decide⟩ = true :=
  RotatedCache.checkedAt cachedBase_ok cachedExtra_ok (by kernel_check_true)

theorem paidImage18 : Star.test grid4.rotate plan pool guard hints bank ⟨18, by decide⟩ = true :=
  RotatedCache.checkedAt cachedBase_ok cachedExtra_ok (by kernel_check_true)

theorem paidImage19 : Star.test grid4.rotate plan pool guard hints bank ⟨19, by decide⟩ = true :=
  RotatedCache.checkedAt cachedBase_ok cachedExtra_ok (by kernel_check_true)

theorem paidImage20 : Star.test grid4.rotate plan pool guard hints bank ⟨20, by decide⟩ = true :=
  RotatedCache.checkedAt cachedBase_ok cachedExtra_ok (by kernel_check_true)

theorem paidImage21 : Star.test grid4.rotate plan pool guard hints bank ⟨21, by decide⟩ = true :=
  RotatedCache.checkedAt cachedBase_ok cachedExtra_ok (by kernel_check_true)

theorem paidImage22 : Star.test grid4.rotate plan pool guard hints bank ⟨22, by decide⟩ = true :=
  RotatedCache.checkedAt cachedBase_ok cachedExtra_ok (by kernel_check_true)

theorem paidImage23 : Star.test grid4.rotate plan pool guard hints bank ⟨23, by decide⟩ = true :=
  RotatedCache.checkedAt cachedBase_ok cachedExtra_ok (by kernel_check_true)

end Levine.ChartWalshPrice.SignedPivot4_720
