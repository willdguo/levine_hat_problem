import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_477Parts.Part014

namespace Levine.ChartWalshPrice.SignedPivot4_477

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => match j with
      | 1 => 8210
      | 3 => 8222
      | 6 => 8214
      | 9 => 8226
      | _ => 0

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => match j with
      | 1 => 12294
      | 7 => 8242
      | _ => 0

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => match j with
      | 11 => 8230
      | _ => 0

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

def addr4 : ℕ → ℕ := fun j => match j with
      | 5 => 8254
      | _ => 0

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

def addr5 : ℕ → ℕ := fun j => match j with
      | 3 => 8198
      | 9 => 12290
      | _ => 0

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => match j with
      | 13 => 16402
      | _ => 0

abbrev scheme7 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_73e5f17bd7aae0af

def addr7 : ℕ → ℕ := fun j => match j with
      | 1 => 8258
      | _ => 0

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => match j with
      | 1 => 12302
      | 5 => 16398
      | _ => 0

abbrev scheme9 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0abb1d4c1a504c20

abbrev addr9 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme10 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1041d7e6ae7d474a

def addr10 : ℕ → ℕ := fun j => match j with
      | 5 => 16394
      | _ => 0

abbrev scheme11 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_8405f811101fee93

def addr11 : ℕ → ℕ := fun j => match j with
      | 1 => 8202
      | 4 => 20482
      | 5 => 16390
      | 6 => 8262
      | _ => 0

abbrev scheme12 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_25b6b54486d09a97

def addr12 : ℕ → ℕ := fun j => match j with
      | 1 => 8206
      | 7 => 8234
      | _ => 0

abbrev scheme13 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_f136ed4dba154a55

def addr13 : ℕ → ℕ := fun j => match j with
      | 3 => 16386
      | 7 => 8250
      | _ => 0

abbrev scheme14 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_203625f9b8f1155a

def addr14 : ℕ → ℕ := fun j => match j with
      | 3 => 8246
      | 7 => 8218
      | 9 => 12298
      | _ => 0

abbrev scheme15 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_6ca3909b360bd5cb

def addr15 : ℕ → ℕ := fun j => match j with
      | 1 => 8238
      | 3 => 8194
      | _ => 0

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

def addr16 : ℕ → ℕ := fun j => match j with
      | 22 => 6
      | _ => 0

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

def addr22 : ℕ → ℕ := fun j => match j with
      | 86 => 4098
      | 214 => 18
      | _ => 0

abbrev scheme23 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_35e142cadf29a663

def addr23 : ℕ → ℕ := fun j => match j with
      | 86 => 4106
      | 214 => 2
      | _ => 0

abbrev scheme24 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a34a3bf8e3abf0bf

abbrev addr24 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme25 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f407f483a407cf4b

abbrev addr25 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme26 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_74ab85ec4769ea72

def addr26 : ℕ → ℕ := fun j => match j with
      | 219 => 10
      | _ => 0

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

def addr36 : ℕ → ℕ := fun j => match j with
      | 101 => 4102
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

def addr47 : ℕ → ℕ := fun j => match j with
      | 103 => 14
      | _ => 0

abbrev scheme48 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_d6b992f07b5a2046

abbrev addr48 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme49 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_59339bc3a06abb6f

abbrev addr49 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme50 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7d424a298d87e5aa

def addr50 : ℕ → ℕ := fun j => match j with
      | 118 => 22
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

abbrev addr65 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [2, 33, 0, 34, 35, 36], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [33, 1, 14, 35, 37, 38, 39, 40], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [7, 41, 42, 43, 37, 29, 44], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [7, 43, 45, 2, 37, 46, 47, 48, 49], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [7, 33, 50, 47, 39, 51], addr5⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [7, 41, 50, 33, 52, 53], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [2, 43, 41, 37, 34, 50, 30, 54], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [17, 33, 42, 47, 34, 51, 55], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [2, 41, 37, 47, 34, 51, 35, 56, 57, 58], addr9⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [2, 56, 37, 47, 52, 51, 35, 45, 59, 60, 61], addr10⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [1, 43, 59, 38, 62, 63, 64, 65], addr11⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [7, 33, 66, 37, 43, 67], addr12⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [2, 59, 68, 1, 50, 31], addr13⟩⟩
  | 14 => ⟨4, some ⟨scheme14, [1, 59, 50, 69, 70], addr14⟩⟩
  | 15 => ⟨4, some ⟨scheme15, [7, 33, 67, 37, 57, 32], addr15⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [1, 33, 0, 34, 35, 36, 37, 12], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [7, 33, 0, 38, 4, 39, 40, 12, 2, 13, 41], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [7, 33, 38, 42, 14, 43], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [2, 33, 34, 1, 44], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [2, 33, 38, 0, 45, 15, 46], addr20⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [2, 33, 38, 14, 42, 47, 7, 16, 48], addr21⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [2, 33, 38, 0, 4, 40, 49, 42, 50, 51], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [2, 38, 0, 45, 34, 52, 12, 47, 42, 36], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [2, 38, 0, 53, 7, 34, 52, 54, 16, 17], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [2, 52, 42, 54, 34, 55], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [7, 38, 45, 33, 51, 0, 16, 56, 52, 18, 19, 20], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [7, 38, 53, 52, 0, 34, 16, 57, 19, 33, 21, 58], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [2, 0, 34, 5, 53, 52, 36, 7, 22, 59, 9, 4, 45, 23, 60], addr28⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [7, 38, 45, 42, 2, 8, 33, 52], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [7, 38, 53, 16, 61, 58, 62, 8, 63, 64], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [2, 38, 8, 60, 0, 54, 7, 64, 34, 65], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [7, 45, 38, 0, 58, 21, 33, 64, 66, 51, 67], addr32⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [2, 38, 7, 42, 16, 68, 1, 40], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [2, 38, 60, 7, 51, 69, 50, 42], addr34⟩⟩
  | 35 => ⟨8, some ⟨scheme35, [2, 38, 45, 51, 7, 47, 1], addr35⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [1, 38, 45, 0, 2, 70, 20, 23, 66, 71], addr36⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [2, 45, 0, 51, 38, 72, 7, 12, 34, 73, 24], addr37⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [1, 38, 42, 2, 45, 74, 17], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [2, 53, 38, 50, 47, 75, 76, 0], addr39⟩⟩
  | 40 => ⟨8, some ⟨scheme40, [2, 60, 38, 7, 54, 0, 1, 36], addr40⟩⟩
  | 41 => ⟨8, some ⟨scheme41, [1, 45, 38, 0, 70, 25, 33, 52, 21, 58, 51, 26], addr41⟩⟩
  | 42 => ⟨8, some ⟨scheme42, [1, 38, 45, 8, 14, 33, 76, 51], addr42⟩⟩
  | 43 => ⟨8, some ⟨scheme43, [2, 38, 51, 1, 53, 33, 21], addr43⟩⟩
  | 44 => ⟨8, some ⟨scheme44, [2, 38, 45, 7, 42, 33, 50], addr44⟩⟩
  | 45 => ⟨8, some ⟨scheme45, [7, 38, 50, 33, 2, 54, 69, 65], addr45⟩⟩
  | 46 => ⟨8, some ⟨scheme46, [2, 38, 45, 77, 7, 78, 0, 50], addr46⟩⟩
  | 47 => ⟨8, some ⟨scheme47, [7, 45, 38, 0, 25, 71, 33, 64, 63, 46], addr47⟩⟩
  | 48 => ⟨8, some ⟨scheme48, [2, 61, 51, 7, 50, 52, 64, 63], addr48⟩⟩
  | 49 => ⟨8, some ⟨scheme49, [1, 38, 45, 51, 78, 7, 55, 66], addr49⟩⟩
  | 50 => ⟨8, some ⟨scheme50, [2, 53, 0, 38, 51, 4, 72, 42, 55, 27, 28, 79], addr50⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0, 1, 33, 2, 34, 3], addr52⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [0], addr53⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [1, 0, 35, 4, 36, 5, 6], addr54⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [1, 2, 7], addr55⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [0], addr56⟩⟩
  | 57 => ⟨12, some ⟨scheme57, [7], addr57⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [0], addr58⟩⟩
  | 59 => ⟨12, some ⟨scheme59, [1, 35, 37, 8], addr59⟩⟩
  | 60 => ⟨12, some ⟨scheme60, [0], addr60⟩⟩
  | 61 => ⟨12, some ⟨scheme61, [7], addr61⟩⟩
  | 62 => ⟨12, some ⟨scheme62, [0], addr62⟩⟩
  | 63 => ⟨12, some ⟨scheme63, [0], addr63⟩⟩
  | 64 => ⟨12, some ⟨scheme64, [2, 0, 35, 33, 5, 9, 10, 11], addr64⟩⟩
  | 65 => ⟨12, some ⟨scheme65, [0], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x60030000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

end Levine.ChartWalshPrice.SignedPivot4_477
