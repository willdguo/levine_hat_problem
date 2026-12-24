import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_1441Parts.Part012

namespace Levine.ChartWalshPrice.SignedPivot4_1441

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => match j with
      | 6 => 8202
      | 12 => 8
      | _ => 0

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => match j with
      | 6 => 12
      | 8 => 16
      | _ => 0

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

abbrev addr3 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

def addr4 : ℕ → ℕ := fun j => match j with
      | 4 => 20
      | 6 => 12290
      | 8 => 24
      | _ => 0

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

def addr5 : ℕ → ℕ := fun j => match j with
      | 4 => 28
      | _ => 0

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => match j with
      | 2 => 8198
      | 4 => 16386
      | 12 => 32
      | _ => 0

abbrev scheme7 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_73e5f17bd7aae0af

def addr7 : ℕ → ℕ := fun j => match j with
      | 6 => 36
      | 12 => 40
      | _ => 0

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

abbrev addr8 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme9 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0abb1d4c1a504c20

def addr9 : ℕ → ℕ := fun j => match j with
      | 6 => 44
      | 12 => 48
      | _ => 0

abbrev scheme10 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1041d7e6ae7d474a

def addr10 : ℕ → ℕ := fun j => match j with
      | 4 => 52
      | 6 => 12294
      | _ => 0

abbrev scheme11 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_8405f811101fee93

def addr11 : ℕ → ℕ := fun j => match j with
      | 2 => 56
      | 12 => 60
      | _ => 0

abbrev scheme12 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_25b6b54486d09a97

def addr12 : ℕ → ℕ := fun j => match j with
      | 6 => 64
      | _ => 0

abbrev scheme13 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_f136ed4dba154a55

def addr13 : ℕ → ℕ := fun j => match j with
      | 6 => 68
      | 12 => 72
      | _ => 0

abbrev scheme14 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_203625f9b8f1155a

def addr14 : ℕ → ℕ := fun j => match j with
      | 2 => 76
      | 4 => 80
      | 6 => 84
      | _ => 0

abbrev scheme15 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_6ca3909b360bd5cb

def addr15 : ℕ → ℕ := fun j => match j with
      | 6 => 8194
      | 12 => 88
      | _ => 0

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme17 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a39c90b5ae0b293c

def addr17 : ℕ → ℕ := fun j => match j with
      | 22 => 62
      | 97 => 22
      | 107 => 4102
      | _ => 0

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

def addr18 : ℕ → ℕ := fun j => match j with
      | 111 => 34
      | 244 => 66
      | _ => 0

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

def addr19 : ℕ → ℕ := fun j => match j with
      | 55 => 38
      | 253 => 2
      | _ => 0

abbrev scheme20 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e3c33c55f7329820

def addr20 : ℕ → ℕ := fun j => match j with
      | 109 => 4098
      | _ => 0

abbrev scheme21 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0e4c878e0170700a

abbrev addr21 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme22 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0ca117e94f8d8a5f

def addr22 : ℕ → ℕ := fun j => match j with
      | 77 => 10
      | 214 => 54
      | _ => 0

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

def addr29 : ℕ → ℕ := fun j => match j with
      | 150 => 18
      | 246 => 26
      | _ => 0

abbrev scheme30 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_398f3527509ffb0c

abbrev addr30 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme31 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_868b66ce4c3315e2

def addr31 : ℕ → ℕ := fun j => match j with
      | 82 => 50
      | 105 => 6
      | _ => 0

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
      | 244 => 58
      | _ => 0

abbrev scheme37 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b322b982bf2eeb1a

abbrev addr37 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme38 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_ff904a991bca8209

def addr38 : ℕ → ℕ := fun j => match j with
      | 178 => 30
      | _ => 0

abbrev scheme39 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_dde25466afecee27

abbrev addr39 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme40 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_139f402765a2ec50

def addr40 : ℕ → ℕ := fun j => match j with
      | 86 => 42
      | 246 => 74
      | _ => 0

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
      | 212 => 70
      | _ => 0

abbrev scheme46 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_d9cfe220d462cdf9

def addr46 : ℕ → ℕ := fun j => match j with
      | 83 => 14
      | 109 => 4106
      | _ => 0

abbrev scheme47 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_9953afa94d668d96

def addr47 : ℕ → ℕ := fun j => match j with
      | 244 => 4
      | 246 => 46
      | _ => 0

abbrev scheme48 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_d6b992f07b5a2046

abbrev addr48 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme49 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_59339bc3a06abb6f

abbrev addr49 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme50 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7d424a298d87e5aa

def addr50 : ℕ → ℕ := fun j => match j with
      | 150 => 78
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
  | 1 => ⟨4, some ⟨scheme1, [56, 57, 34, 58, 59, 60], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [56, 2, 57, 61, 62, 63], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [56, 50, 60, 64], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [56, 30, 61, 64, 65], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [56, 5, 60, 55, 66], addr5⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [56, 4, 59, 67, 68], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [56, 16, 60, 26], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [56, 0, 69, 57, 67, 70], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [56, 39, 69], addr9⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [56, 69, 34, 57, 66, 71], addr10⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [56, 0, 69], addr11⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [56, 7, 69, 61, 72], addr12⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [56, 38, 69], addr13⟩⟩
  | 14 => ⟨4, some ⟨scheme14, [56, 69, 34, 67, 66], addr14⟩⟩
  | 15 => ⟨4, some ⟨scheme15, [56, 0, 69, 57], addr15⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [7, 56, 57, 2, 58, 20, 59, 21, 60, 61], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [20, 56, 57, 0, 62, 63, 64, 65, 66, 67, 68, 69], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [20, 56, 57, 16, 60, 21, 62, 22, 70, 2, 0, 23, 24], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [7, 56, 63, 16, 71, 4, 72, 73, 21, 25, 74, 75], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [7, 56, 57, 63, 60, 58, 26, 16, 21, 67, 74, 68, 76], addr20⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [7, 74, 56, 57, 16, 2, 60, 62, 73, 63, 27], addr21⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [7, 56, 57, 16, 65, 74, 72, 77, 78, 20, 15, 79, 28, 80], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [7, 56, 57, 58, 69, 29, 25, 63, 30, 31], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [7, 56, 57, 20, 21, 60, 72, 12, 29, 74, 81], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [7, 80, 74, 20, 57, 60, 79, 10, 30, 69, 72, 82], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [7, 74, 57, 56, 0, 72, 32, 20], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [7, 74, 79, 71, 2, 56, 32], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [7, 56, 57, 62, 20, 60, 63, 83, 84, 33, 85], addr28⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [7, 56, 57, 79, 0, 77, 86, 21, 60, 87], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [7, 74, 80, 69, 34, 60, 63], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [20, 56, 57, 16, 60, 6, 79, 19, 8, 58, 35, 36, 88], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [7, 74, 56, 57, 71, 19, 32, 77], addr32⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [7, 74, 56, 57, 16, 36, 72, 35, 37], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [7, 56, 57, 38, 79, 0, 29, 39, 16, 60, 74, 69, 58, 40], addr34⟩⟩
  | 35 => ⟨8, some ⟨scheme35, [7, 56, 57, 39, 79, 41, 58, 89, 3, 20, 80, 90, 91], addr35⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [7, 56, 57, 16, 15, 62, 19, 73, 0, 83], addr36⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [7, 56, 57, 62, 63, 39, 77, 31, 83], addr37⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [7, 56, 74, 37, 57, 35, 80, 92, 42, 43, 15, 24, 86, 44, 93], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [7, 74, 79, 57, 69, 60, 16, 90, 62, 58, 94], addr39⟩⟩
  | 40 => ⟨8, some ⟨scheme40, [7, 56, 57, 79, 39, 20, 60, 92, 11, 74, 45, 35, 46, 47, 48, 95], addr40⟩⟩
  | 41 => ⟨8, some ⟨scheme41, [7, 74, 80, 92, 32, 93, 39, 24, 49], addr41⟩⟩
  | 42 => ⟨8, some ⟨scheme42, [7, 56, 57, 74, 80, 30, 92, 96, 39, 81], addr42⟩⟩
  | 43 => ⟨8, some ⟨scheme43, [7, 57, 56, 39, 58, 0, 92, 4, 97, 98], addr43⟩⟩
  | 44 => ⟨8, some ⟨scheme44, [7, 56, 57, 74, 62, 50], addr44⟩⟩
  | 45 => ⟨8, some ⟨scheme45, [7, 56, 74, 42, 57, 69, 16, 72, 6, 23, 22, 51, 52, 99], addr45⟩⟩
  | 46 => ⟨8, some ⟨scheme46, [7, 74, 56, 57, 20, 60, 71, 10, 16, 83, 100], addr46⟩⟩
  | 47 => ⟨8, some ⟨scheme47, [7, 74, 80, 58, 63, 56, 68, 53, 50, 62, 101], addr47⟩⟩
  | 48 => ⟨8, some ⟨scheme48, [7, 56, 57, 63, 62], addr48⟩⟩
  | 49 => ⟨8, some ⟨scheme49, [7, 56, 57, 58, 2, 39, 20, 60, 62, 82, 54, 102], addr49⟩⟩
  | 50 => ⟨8, some ⟨scheme50, [7, 56, 57, 62, 20, 83, 93, 77, 39, 53, 101], addr50⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0, 56, 1, 57, 58, 2, 3], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0, 56, 1, 4, 59, 60, 58], addr52⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [0, 56, 61, 57, 3, 5, 58, 1], addr53⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [0, 56, 1, 4, 6, 5, 61], addr54⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [6, 0, 1, 7, 56, 8, 9, 10, 11, 12], addr55⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [7, 56, 9, 60, 57, 62, 13], addr56⟩⟩
  | 57 => ⟨12, some ⟨scheme57, [7, 56, 5, 9, 61, 62, 63], addr57⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [0, 56, 9, 6, 60, 14], addr58⟩⟩
  | 59 => ⟨12, some ⟨scheme59, [7, 56, 9, 6, 64, 1], addr59⟩⟩
  | 60 => ⟨12, some ⟨scheme60, [7, 56, 60, 63, 15], addr60⟩⟩
  | 61 => ⟨12, some ⟨scheme61, [7, 56, 10, 9, 57, 16], addr61⟩⟩
  | 62 => ⟨12, some ⟨scheme62, [0, 57, 65, 56, 58, 2, 5, 17], addr62⟩⟩
  | 63 => ⟨12, some ⟨scheme63, [6, 56, 1, 7, 9, 64, 58, 0, 18], addr63⟩⟩
  | 64 => ⟨12, some ⟨scheme64, [16, 56, 19, 7, 6, 66, 67, 5, 14], addr64⟩⟩
  | 65 => ⟨12, some ⟨scheme65, [7, 56, 9, 64, 58], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x5d0000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

end Levine.ChartWalshPrice.SignedPivot4_1441
