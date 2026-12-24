import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_4312Parts.Part016

namespace Levine.ChartWalshPrice.SignedPivot4_4312

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => match j with
      | 10 => 24590
      | _ => 0

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

abbrev addr2 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => match j with
      | 3 => 28678
      | 6 => 24610
      | _ => 0

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

def addr4 : ℕ → ℕ := fun j => match j with
      | 4 => 32770
      | 8 => 36866
      | 14 => 24606
      | _ => 0

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

def addr5 : ℕ → ℕ := fun j => match j with
      | 7 => 28694
      | _ => 0

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => match j with
      | 11 => 28674
      | _ => 0

abbrev scheme7 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_73e5f17bd7aae0af

def addr7 : ℕ → ℕ := fun j => match j with
      | 2 => 40962
      | _ => 0

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => match j with
      | 1 => 24582
      | 4 => 4
      | 7 => 28690
      | 14 => 24614
      | _ => 0

abbrev scheme9 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0abb1d4c1a504c20

def addr9 : ℕ → ℕ := fun j => match j with
      | 14 => 40966
      | _ => 0

abbrev scheme10 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1041d7e6ae7d474a

def addr10 : ℕ → ℕ := fun j => match j with
      | 1 => 24578
      | 2 => 24594
      | 4 => 45058
      | _ => 0

abbrev scheme11 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_8405f811101fee93

def addr11 : ℕ → ℕ := fun j => match j with
      | 11 => 49154
      | _ => 0

abbrev scheme12 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_25b6b54486d09a97

def addr12 : ℕ → ℕ := fun j => match j with
      | 5 => 53250
      | 10 => 24598
      | 12 => 57346
      | _ => 0

abbrev scheme13 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_f136ed4dba154a55

def addr13 : ℕ → ℕ := fun j => match j with
      | 6 => 45062
      | 9 => 8
      | 10 => 24586
      | 15 => 28686
      | _ => 0

abbrev scheme14 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_203625f9b8f1155a

def addr14 : ℕ → ℕ := fun j => match j with
      | 3 => 28682
      | 6 => 24618
      | 10 => 24602
      | _ => 0

abbrev scheme15 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_6ca3909b360bd5cb

def addr15 : ℕ → ℕ := fun j => match j with
      | 6 => 40970
      | 10 => 12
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

def addr20 : ℕ → ℕ := fun j => match j with
      | 79 => 2
      | _ => 0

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

def addr29 : ℕ → ℕ := fun j => match j with
      | 114 => 4110
      | 139 => 8194
      | 235 => 4102
      | _ => 0

abbrev scheme30 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_398f3527509ffb0c

def addr30 : ℕ → ℕ := fun j => match j with
      | 114 => 4098
      | _ => 0

abbrev scheme31 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_868b66ce4c3315e2

def addr31 : ℕ → ℕ := fun j => match j with
      | 52 => 12290
      | _ => 0

abbrev scheme32 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_31d0a63780a3ccca

def addr32 : ℕ → ℕ := fun j => match j with
      | 235 => 16386
      | 250 => 20482
      | _ => 0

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

abbrev addr45 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme46 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_d9cfe220d462cdf9

abbrev addr46 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme47 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_9953afa94d668d96

abbrev addr47 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme48 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_d6b992f07b5a2046

def addr48 : ℕ → ℕ := fun j => match j with
      | 95 => 4106
      | _ => 0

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
  | 1 => ⟨4, some ⟨scheme1, [55, 10, 56, 12, 57, 58], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [55, 12, 59, 57, 60], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [23, 55, 60, 59, 61], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [55, 33, 59, 61, 60, 57], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [55, 2, 38, 60, 56, 59, 62, 63], addr5⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [55, 59, 23, 16, 57, 64, 65], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [26, 55, 18, 61, 57], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [55, 59, 17, 57], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [55, 26, 60, 59, 52], addr9⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [55, 59, 8, 62, 57, 66], addr10⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [2, 55, 63, 59, 67], addr11⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [55, 58, 8, 67, 56, 59, 68], addr12⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [55, 2, 63, 59, 69], addr13⟩⟩
  | 14 => ⟨4, some ⟨scheme14, [55, 10, 70, 53, 71], addr14⟩⟩
  | 15 => ⟨4, some ⟨scheme15, [55, 60, 58, 54, 62, 59], addr15⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [2, 55, 10, 56, 12], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [12, 55, 2, 57, 58, 59], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [2, 55, 56, 60, 61, 13, 57, 14, 62], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [12, 55, 57, 10, 63, 64], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [12, 55, 56, 10, 15, 65, 60, 57, 58], addr20⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [2, 55, 10, 57, 12, 64, 66], addr21⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [12, 55, 10, 56, 67, 16, 68], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [2, 55, 56, 10, 17, 58, 57, 69], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [2, 55, 17, 56, 57, 67, 0, 66, 18, 70], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [2, 55, 56, 71, 72], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [2, 55, 17, 73, 63, 0, 10, 74, 6, 70], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [2, 55, 73, 56, 75, 10], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [2, 55, 10, 56, 76, 12, 19, 77], addr28⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [2, 55, 9, 78, 13, 67, 20, 21, 79, 6, 80, 1, 14, 60, 58, 22, 23, 24, 25, 81, 82], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [2, 55, 23, 78, 67, 5, 26, 83, 10, 25, 72, 57, 27, 28, 84], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [23, 55, 74, 2, 67, 78, 77, 72, 85, 86, 29, 10, 62, 30, 31, 32, 87], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [23, 55, 19, 56, 77, 78, 88, 75, 89, 33, 90], addr32⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [2, 55, 63, 17, 56, 58, 91, 0, 92, 93], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [2, 55, 56, 61, 34, 0, 66, 60, 68, 35, 36], addr34⟩⟩
  | 35 => ⟨8, some ⟨scheme35, [2, 55, 56, 77, 10, 94, 95, 96, 80, 85, 37, 97], addr35⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [2, 55, 73, 57, 72, 38, 75, 86, 0, 68, 56, 97, 58], addr36⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [23, 55, 2, 78, 77, 10, 75, 98, 74, 85, 99, 29, 20, 19, 89, 39, 40, 41, 42, 43, 100, 101], addr37⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [2, 55, 17, 63, 75, 102, 58], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [2, 55, 56, 91, 103, 10], addr39⟩⟩
  | 40 => ⟨8, some ⟨scheme40, [2, 55, 56, 13, 61, 86, 72, 57, 73, 104], addr40⟩⟩
  | 41 => ⟨8, some ⟨scheme41, [2, 55, 10, 89, 105], addr41⟩⟩
  | 42 => ⟨8, some ⟨scheme42, [23, 55, 10, 56, 38, 75, 44, 26, 104, 61, 29, 39, 27, 62, 87, 45, 46], addr42⟩⟩
  | 43 => ⟨8, some ⟨scheme43, [12, 55, 56, 57, 10, 38, 63, 80, 47], addr43⟩⟩
  | 44 => ⟨8, some ⟨scheme44, [12, 55, 67, 78, 48, 106, 10, 23, 57], addr44⟩⟩
  | 45 => ⟨8, some ⟨scheme45, [2, 55, 67, 23, 97, 14, 38, 57], addr45⟩⟩
  | 46 => ⟨8, some ⟨scheme46, [2, 55, 23, 57, 0, 76, 107], addr46⟩⟩
  | 47 => ⟨8, some ⟨scheme47, [2, 55, 23, 57, 26, 107, 0, 82, 34, 78, 49], addr47⟩⟩
  | 48 => ⟨8, some ⟨scheme48, [2, 55, 23, 75, 76, 74, 50, 72, 67, 108, 10, 73, 91, 51], addr48⟩⟩
  | 49 => ⟨8, some ⟨scheme49, [2, 55, 56, 23, 66, 67, 37, 57, 73], addr49⟩⟩
  | 50 => ⟨8, some ⟨scheme50, [2, 55, 23, 10, 73, 51], addr50⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0], addr52⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [0, 1, 2, 3, 4], addr53⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [2, 5, 55, 56, 0, 57], addr54⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [2, 5, 6, 0], addr55⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [2, 55, 7, 5, 58, 8], addr56⟩⟩
  | 57 => ⟨12, some ⟨scheme57, [0], addr57⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [0], addr58⟩⟩
  | 59 => ⟨12, some ⟨scheme59, [2, 3, 56, 9, 57, 58], addr59⟩⟩
  | 60 => ⟨12, some ⟨scheme60, [5, 2, 58, 55, 0, 59, 3, 10, 60], addr60⟩⟩
  | 61 => ⟨12, some ⟨scheme61, [0], addr61⟩⟩
  | 62 => ⟨12, some ⟨scheme62, [0], addr62⟩⟩
  | 63 => ⟨12, some ⟨scheme63, [0], addr63⟩⟩
  | 64 => ⟨12, some ⟨scheme64, [0], addr64⟩⟩
  | 65 => ⟨12, some ⟨scheme65, [2, 8, 10, 55, 11], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x37]

end Levine.ChartWalshPrice.SignedPivot4_4312
