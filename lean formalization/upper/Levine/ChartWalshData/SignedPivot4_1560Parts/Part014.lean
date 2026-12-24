import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_1560Parts.Part013

namespace Levine.ChartWalshPrice.SignedPivot4_1560

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

abbrev addr1 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => match j with
      | 2 => 12294
      | _ => 0

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

abbrev addr3 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

def addr4 : ℕ → ℕ := fun j => match j with
      | 2 => 4
      | 8 => 8
      | 10 => 12
      | _ => 0

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

def addr5 : ℕ → ℕ := fun j => match j with
      | 2 => 16
      | _ => 0

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => match j with
      | 2 => 20
      | 8 => 16386
      | 10 => 24
      | _ => 0

abbrev scheme7 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_73e5f17bd7aae0af

def addr7 : ℕ → ℕ := fun j => match j with
      | 10 => 28
      | _ => 0

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => match j with
      | 2 => 32
      | 8 => 36
      | 10 => 20482
      | _ => 0

abbrev scheme9 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0abb1d4c1a504c20

def addr9 : ℕ → ℕ := fun j => match j with
      | 2 => 40
      | 10 => 44
      | _ => 0

abbrev scheme10 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1041d7e6ae7d474a

def addr10 : ℕ → ℕ := fun j => match j with
      | 2 => 12290
      | 10 => 48
      | _ => 0

abbrev scheme11 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_8405f811101fee93

def addr11 : ℕ → ℕ := fun j => match j with
      | 0 => 16390
      | 2 => 52
      | 10 => 56
      | _ => 0

abbrev scheme12 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_25b6b54486d09a97

def addr12 : ℕ → ℕ := fun j => match j with
      | 2 => 60
      | _ => 0

abbrev scheme13 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_f136ed4dba154a55

def addr13 : ℕ → ℕ := fun j => match j with
      | 2 => 64
      | _ => 0

abbrev scheme14 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_203625f9b8f1155a

def addr14 : ℕ → ℕ := fun j => match j with
      | 2 => 12298
      | _ => 0

abbrev scheme15 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_6ca3909b360bd5cb

def addr15 : ℕ → ℕ := fun j => match j with
      | 2 => 24578
      | 10 => 68
      | _ => 0

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme17 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a39c90b5ae0b293c

abbrev addr17 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

def addr18 : ℕ → ℕ := fun j => match j with
      | 242 => 58
      | _ => 0

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme20 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e3c33c55f7329820

abbrev addr20 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme21 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0e4c878e0170700a

abbrev addr21 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme22 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0ca117e94f8d8a5f

def addr22 : ℕ → ℕ := fun j => match j with
      | 133 => 14
      | _ => 0

abbrev scheme23 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_35e142cadf29a663

abbrev addr23 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme24 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a34a3bf8e3abf0bf

def addr24 : ℕ → ℕ := fun j => match j with
      | 175 => 2
      | _ => 0

abbrev scheme25 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f407f483a407cf4b

def addr25 : ℕ → ℕ := fun j => match j with
      | 119 => 22
      | _ => 0

abbrev scheme26 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_74ab85ec4769ea72

abbrev addr26 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme27 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a128111b2dc637fd

def addr27 : ℕ → ℕ := fun j => match j with
      | 114 => 6
      | _ => 0

abbrev scheme28 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f24af0217d1636eb

def addr28 : ℕ → ℕ := fun j => match j with
      | 39 => 38
      | _ => 0

abbrev scheme29 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e0dd8b5ee572a8c2

abbrev addr29 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme30 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_398f3527509ffb0c

def addr30 : ℕ → ℕ := fun j => match j with
      | 119 => 50
      | _ => 0

abbrev scheme31 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_868b66ce4c3315e2

def addr31 : ℕ → ℕ := fun j => match j with
      | 39 => 4102
      | 120 => 30
      | 184 => 18
      | 248 => 34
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
      | 88 => 8194
      | _ => 0

abbrev scheme37 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b322b982bf2eeb1a

abbrev addr37 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme38 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_ff904a991bca8209

def addr38 : ℕ → ℕ := fun j => match j with
      | 120 => 42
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

abbrev addr43 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme44 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_65c90a218861fe5f

abbrev addr44 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme45 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a7aa897fa89a2339

def addr45 : ℕ → ℕ := fun j => match j with
      | 253 => 46
      | _ => 0

abbrev scheme46 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_d9cfe220d462cdf9

def addr46 : ℕ → ℕ := fun j => match j with
      | 7 => 54
      | 87 => 4106
      | _ => 0

abbrev scheme47 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_9953afa94d668d96

def addr47 : ℕ → ℕ := fun j => match j with
      | 87 => 26
      | _ => 0

abbrev scheme48 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_d6b992f07b5a2046

def addr48 : ℕ → ℕ := fun j => match j with
      | 87 => 4098
      | _ => 0

abbrev scheme49 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_59339bc3a06abb6f

def addr49 : ℕ → ℕ := fun j => match j with
      | 87 => 10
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
  | 1 => ⟨4, some ⟨scheme1, [79, 7, 1, 80], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [79, 12, 80], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [79, 78, 80, 22], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [79, 80, 78], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [79, 1, 80], addr5⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [79, 80, 21], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [79, 7, 80], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [79, 80, 78], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [79, 39, 80], addr9⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [79, 53, 80], addr10⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [79, 80, 78], addr11⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [79, 43, 16, 80], addr12⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [79, 39, 80], addr13⟩⟩
  | 14 => ⟨4, some ⟨scheme14, [79, 44, 80, 61], addr14⟩⟩
  | 15 => ⟨4, some ⟨scheme15, [79, 73, 80], addr15⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [11, 79, 2, 7, 4, 80, 81, 22, 82, 83, 23, 84, 85], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [7, 79, 11, 2, 81, 86, 87, 88, 89, 90, 91], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [7, 79, 83, 87, 13, 86, 85, 1, 24, 92, 93, 94, 12, 11, 25, 26, 27], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [1, 79, 2, 86, 87, 22, 83, 28, 95, 29, 30, 96, 97, 98], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [23, 79, 4, 83, 89, 2, 80, 88, 99, 100, 7, 31], addr20⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [7, 79, 83, 23, 4, 86, 87, 2, 84, 81, 88, 101], addr21⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [7, 79, 1, 86, 83, 81, 102, 98, 32, 82, 84, 103], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [11, 79, 7, 83, 2, 81, 104, 88, 105, 106, 32, 86, 87, 93, 107], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [2, 79, 83, 11, 81, 33, 82, 34, 108, 109, 12, 32, 97, 93, 104, 35, 36, 37], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [2, 79, 11, 87, 4, 106, 80, 81, 7, 33, 0, 86, 108, 110], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [2, 79, 22, 83, 7, 87, 86, 106, 38, 82, 104, 80, 39, 40, 111], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [79, 2, 86, 87, 39, 82, 83, 104, 105, 81, 112], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [11, 79, 2, 87, 90, 95, 7, 88, 86, 41, 113, 32, 42], addr28⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [2, 79, 81, 83, 86, 25, 43, 44, 80, 90, 96, 45, 114, 16, 93, 88, 46, 115], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [11, 79, 87, 43, 88, 7, 80, 81, 116, 1, 90, 117, 118], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [2, 79, 1, 87, 3, 86, 8, 47, 33, 85, 81, 119, 16, 43, 38, 80, 83, 48, 49, 120], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [23, 79, 2, 83, 115, 43, 112, 41, 86, 50, 121, 82, 90, 51, 52, 122], addr32⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [3, 83, 86, 2, 39, 104, 108, 106, 105], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [2, 79, 86, 81, 104, 11, 118, 83, 123, 14, 82, 102], addr34⟩⟩
  | 35 => ⟨8, some ⟨scheme35, [23, 79, 2, 83, 86, 3, 106, 105, 81, 53, 35, 48, 99, 54, 55], addr35⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [2, 79, 39, 104, 86, 7, 87, 124, 9, 83, 11, 26, 112, 56, 57, 58], addr36⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [7, 79, 2, 95, 104, 3, 81, 121, 1, 22, 87, 122, 101, 59], addr37⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [2, 79, 1, 86, 83, 24, 98, 104, 4, 82, 60, 61, 125, 126, 38, 87, 62, 63], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [23, 79, 2, 83, 61, 86, 103, 11, 117, 87, 105, 90], addr39⟩⟩
  | 40 => ⟨8, some ⟨scheme40, [2, 79, 81, 38, 86, 127, 53, 64, 82, 90, 128, 129, 130, 60, 91, 108, 85, 131], addr40⟩⟩
  | 41 => ⟨8, some ⟨scheme41, [7, 79, 2, 81, 86, 80, 87, 39, 90, 114, 132, 65, 66, 67, 133, 134], addr41⟩⟩
  | 42 => ⟨8, some ⟨scheme42, [2, 79, 44, 81, 83, 127, 59, 23, 104, 135, 50, 24, 82, 16, 67], addr42⟩⟩
  | 43 => ⟨8, some ⟨scheme43, [2, 79, 22, 81, 39, 80, 82, 7, 105, 68, 136, 137], addr43⟩⟩
  | 44 => ⟨8, some ⟨scheme44, [7, 83, 86, 2, 99, 87, 104, 38, 108, 105, 1, 133, 136, 138, 139], addr44⟩⟩
  | 45 => ⟨8, some ⟨scheme45, [2, 79, 1, 104, 86, 82, 7, 12, 98, 140, 141, 35, 116, 69, 70, 142], addr45⟩⟩
  | 46 => ⟨8, some ⟨scheme46, [7, 79, 2, 87, 81, 80, 4, 12, 1, 108, 105, 71, 72], addr46⟩⟩
  | 47 => ⟨8, some ⟨scheme47, [2, 79, 86, 112, 90, 87, 123, 128, 1, 85], addr47⟩⟩
  | 48 => ⟨8, some ⟨scheme48, [2, 79, 22, 87, 135, 7, 80, 81, 99, 73, 31, 134, 97, 74], addr48⟩⟩
  | 49 => ⟨8, some ⟨scheme49, [2, 79, 83, 70, 104, 127, 75, 82, 9, 76, 77], addr49⟩⟩
  | 50 => ⟨8, some ⟨scheme50, [11, 79, 7, 73, 97, 2, 95, 92, 133, 90, 61, 82, 84], addr50⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0, 1, 2, 3, 79, 80, 81, 4, 82, 83, 5, 84, 85, 6], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [2], addr52⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [2], addr53⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [0, 7, 4, 81, 1, 79, 86, 3, 87, 8, 9, 10, 88], addr54⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [3, 11, 1, 2, 86, 12, 13, 14, 15], addr55⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [2], addr56⟩⟩
  | 57 => ⟨12, some ⟨scheme57, [2], addr57⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [11, 83, 3, 79, 2, 9, 80, 81, 89, 87], addr58⟩⟩
  | 59 => ⟨12, some ⟨scheme59, [11, 83, 3, 88, 2, 1, 87, 80, 16], addr59⟩⟩
  | 60 => ⟨12, some ⟨scheme60, [2], addr60⟩⟩
  | 61 => ⟨12, some ⟨scheme61, [2], addr61⟩⟩
  | 62 => ⟨12, some ⟨scheme62, [3, 7, 4, 81, 1, 2, 86, 90, 13, 17, 18], addr62⟩⟩
  | 63 => ⟨12, some ⟨scheme63, [7, 4, 81, 87, 1, 3, 91, 19, 92, 2, 20, 93, 10, 21], addr63⟩⟩
  | 64 => ⟨12, some ⟨scheme64, [2], addr64⟩⟩
  | 65 => ⟨12, some ⟨scheme65, [2], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x490000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

end Levine.ChartWalshPrice.SignedPivot4_1560
