import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_570Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot4_570

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => match j with
      | 4 => 6
      | _ => 0

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => match j with
      | 2 => 7
      | 6 => 8
      | _ => 0

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => match j with
      | 2 => 9
      | _ => 0

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

def addr4 : ℕ → ℕ := fun j => match j with
      | 2 => 10
      | 4 => 11
      | 6 => 12
      | _ => 0

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

def addr5 : ℕ → ℕ := fun j => match j with
      | 2 => 13
      | _ => 0

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => match j with
      | 2 => 14
      | 4 => 15
      | 6 => 16
      | _ => 0

abbrev scheme7 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_73e5f17bd7aae0af

def addr7 : ℕ → ℕ := fun j => match j with
      | 4 => 17
      | 6 => 18
      | _ => 0

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => match j with
      | 2 => 19
      | 4 => 20
      | 6 => 21
      | _ => 0

abbrev scheme9 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0abb1d4c1a504c20

def addr9 : ℕ → ℕ := fun j => match j with
      | 2 => 22
      | 6 => 23
      | _ => 0

abbrev scheme10 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1041d7e6ae7d474a

def addr10 : ℕ → ℕ := fun j => match j with
      | 2 => 24
      | 4 => 25
      | _ => 0

abbrev scheme11 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_8405f811101fee93

def addr11 : ℕ → ℕ := fun j => match j with
      | 2 => 26
      | 4 => 27
      | 6 => 28
      | _ => 0

abbrev scheme12 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_25b6b54486d09a97

def addr12 : ℕ → ℕ := fun j => match j with
      | 2 => 29
      | 4 => 30
      | 6 => 31
      | _ => 0

abbrev scheme13 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_f136ed4dba154a55

def addr13 : ℕ → ℕ := fun j => match j with
      | 6 => 32
      | _ => 0

abbrev scheme14 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_203625f9b8f1155a

def addr14 : ℕ → ℕ := fun j => match j with
      | 2 => 33
      | 4 => 34
      | 6 => 35
      | _ => 0

abbrev scheme15 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_6ca3909b360bd5cb

def addr15 : ℕ → ℕ := fun j => match j with
      | 2 => 36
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

def addr39 : ℕ → ℕ := fun j => match j with
      | 109 => 1
      | 159 => 2
      | _ => 0

abbrev scheme40 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_139f402765a2ec50

abbrev addr40 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme41 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_eb14a9ed75c0252c

def addr41 : ℕ → ℕ := fun j => match j with
      | 244 => 3
      | _ => 0

abbrev scheme42 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e075e54caf3f06ad

def addr42 : ℕ → ℕ := fun j => match j with
      | 244 => 4
      | _ => 0

abbrev scheme43 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f55a2996f543bf1e

def addr43 : ℕ → ℕ := fun j => match j with
      | 83 => 5
      | _ => 0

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
  | 1 => ⟨4, some ⟨scheme1, [31, 22, 32], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [31, 12], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [31, 11, 33, 34], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [31, 11], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [31, 13], addr5⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [31, 11], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [31, 11], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [31, 11], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [31, 11], addr9⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [31, 1], addr10⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [31, 11], addr11⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [31, 11], addr12⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [31, 2, 35], addr13⟩⟩
  | 14 => ⟨4, some ⟨scheme14, [31, 11], addr14⟩⟩
  | 15 => ⟨4, some ⟨scheme15, [31, 11, 36, 37], addr15⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 31, 32, 33, 12, 34, 35, 1, 36], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [1, 31, 32, 33, 13, 37, 14], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [0, 31, 32, 33, 1, 13, 37, 11, 35, 15, 38], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [1, 31, 32, 33, 11, 37], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [1, 31, 32, 33, 11, 39], addr20⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [1, 31, 32, 0, 40, 41, 42, 43, 44], addr21⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [0, 31, 33, 32, 45, 12, 37], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [0, 31, 32, 33, 13, 46, 16, 47], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [1, 31, 32, 33, 0, 7, 48, 16, 49], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [1, 31, 32, 33, 16, 50, 41], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [0, 31, 32, 33, 37, 17, 51, 50, 52, 53], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [0, 31, 32, 46, 9, 54, 51, 12, 55, 56], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [0, 31, 33, 32, 9, 52, 54, 49], addr28⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [1, 31, 32, 33, 13, 57, 14, 0, 51], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [1, 31, 32, 46, 13, 45, 51], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [1, 31, 32, 33, 0, 13], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [1, 31, 32, 9, 40, 51, 58, 4, 18, 19, 59], addr32⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [0, 31, 32, 33, 1, 37, 20], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [0, 31, 32, 33, 1, 50, 51, 6, 21], addr34⟩⟩
  | 35 => ⟨8, some ⟨scheme35, [1, 31, 33, 9, 60, 6], addr35⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [0, 31, 32, 33, 1, 22, 51, 37, 56, 23, 24], addr36⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [0, 31, 33, 32, 1, 6, 13, 61], addr37⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [1, 31, 32, 33, 62, 7, 16, 57, 38, 25, 63, 64, 65], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [1, 31, 32, 62, 45, 50, 9, 5, 36, 44, 26, 66, 67], addr39⟩⟩
  | 40 => ⟨8, some ⟨scheme40, [0, 31, 32, 33, 7, 37, 10, 8, 9, 5, 48, 64, 38, 62, 68], addr40⟩⟩
  | 41 => ⟨8, some ⟨scheme41, [1, 31, 32, 62, 0, 15, 42, 69, 12, 5, 7, 25, 41, 55, 27, 70, 71], addr41⟩⟩
  | 42 => ⟨8, some ⟨scheme42, [0, 31, 32, 1, 62, 28, 55, 35, 72, 9, 29, 73, 74, 75], addr42⟩⟩
  | 43 => ⟨8, some ⟨scheme43, [0, 31, 32, 33, 5, 62, 1, 48, 55, 64, 49], addr43⟩⟩
  | 44 => ⟨8, some ⟨scheme44, [1, 31, 32, 33, 20, 30, 41, 76], addr44⟩⟩
  | 45 => ⟨8, some ⟨scheme45, [0, 31, 32, 33, 46, 1, 16, 51, 9, 76], addr45⟩⟩
  | 46 => ⟨8, some ⟨scheme46, [0, 31, 32, 33, 7, 37, 13, 42, 77], addr46⟩⟩
  | 47 => ⟨8, some ⟨scheme47, [1, 31, 32, 37, 0, 23, 78, 9, 15, 51], addr47⟩⟩
  | 48 => ⟨8, some ⟨scheme48, [0, 31, 32, 33, 1, 57, 51, 49, 59], addr48⟩⟩
  | 49 => ⟨8, some ⟨scheme49, [0, 31, 32, 33, 37, 11, 79, 1, 15, 80], addr49⟩⟩
  | 50 => ⟨8, some ⟨scheme50, [0, 31, 32, 33, 1, 62, 20, 5, 45, 36, 64, 57, 49, 65], addr50⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0, 31, 32, 1, 2], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [1, 32, 0, 2, 33, 34], addr52⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [1, 32, 2, 3, 35], addr53⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [0, 32, 4, 1, 33, 36, 2], addr54⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [1, 32, 5, 6, 7, 8], addr55⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [1, 32, 36, 4, 37, 38, 39], addr56⟩⟩
  | 57 => ⟨12, some ⟨scheme57, [1, 32, 2, 40, 7], addr57⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [1, 32, 7, 36, 41], addr58⟩⟩
  | 59 => ⟨12, some ⟨scheme59, [1, 42, 32, 2], addr59⟩⟩
  | 60 => ⟨12, some ⟨scheme60, [1, 32, 2, 36, 9], addr60⟩⟩
  | 61 => ⟨12, some ⟨scheme61, [1, 32, 2, 38], addr61⟩⟩
  | 62 => ⟨12, some ⟨scheme62, [1, 36, 9, 32, 43, 44, 45], addr62⟩⟩
  | 63 => ⟨12, some ⟨scheme63, [7, 32, 1, 43, 46, 10, 47], addr63⟩⟩
  | 64 => ⟨12, some ⟨scheme64, [0, 48, 36, 32, 1, 40, 45, 3, 8, 11, 49], addr64⟩⟩
  | 65 => ⟨12, some ⟨scheme65, [1, 32, 11, 6], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x260000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

end Levine.ChartWalshPrice.SignedPivot4_570
