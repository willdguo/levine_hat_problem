import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_3582Parts.Part013

namespace Levine.ChartWalshPrice.SignedPivot4_3582

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => match j with
      | 2 => 16388
      | _ => 0

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => match j with
      | 4 => 24596
      | 6 => 24628
      | 10 => 24588
      | _ => 0

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => match j with
      | 4 => 24580
      | 6 => 24636
      | 10 => 32772
      | _ => 0

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => match j with
      | 12 => 8
      | _ => 0

abbrev scheme7 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_73e5f17bd7aae0af

abbrev addr7 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => match j with
      | 6 => 24604
      | 10 => 16
      | _ => 0

abbrev scheme9 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0abb1d4c1a504c20

def addr9 : ℕ → ℕ := fun j => match j with
      | 8 => 24
      | _ => 0

abbrev scheme10 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1041d7e6ae7d474a

def addr10 : ℕ → ℕ := fun j => match j with
      | 2 => 24612
      | 12 => 24620
      | 14 => 40964
      | _ => 0

abbrev scheme11 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_8405f811101fee93

def addr11 : ℕ → ℕ := fun j => match j with
      | 2 => 49156
      | 12 => 32780
      | 14 => 40972
      | _ => 0

abbrev scheme14 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_203625f9b8f1155a

def addr14 : ℕ → ℕ := fun j => match j with
      | 4 => 32
      | 10 => 40
      | _ => 0

abbrev scheme15 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_6ca3909b360bd5cb

def addr15 : ℕ → ℕ := fun j => match j with
      | 10 => 48
      | _ => 0

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

def addr16 : ℕ → ℕ := fun j => match j with
      | 146 => 12
      | 178 => 4
      | _ => 0

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

def addr18 : ℕ → ℕ := fun j => match j with
      | 73 => 8196
      | 116 => 8197
      | _ => 0

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme20 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e3c33c55f7329820

abbrev addr20 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme22 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0ca117e94f8d8a5f

abbrev addr22 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme23 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_35e142cadf29a663

def addr23 : ℕ → ℕ := fun j => match j with
      | 18 => 8204
      | 101 => 8252
      | 107 => 8253
      | 242 => 8205
      | _ => 0

abbrev scheme24 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a34a3bf8e3abf0bf

def addr24 : ℕ → ℕ := fun j => match j with
      | 185 => 8236
      | 253 => 8212
      | _ => 0

abbrev scheme25 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f407f483a407cf4b

abbrev addr25 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme26 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_74ab85ec4769ea72

abbrev addr26 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme27 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a128111b2dc637fd

abbrev addr27 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme28 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f24af0217d1636eb

def addr28 : ℕ → ℕ := fun j => match j with
      | 47 => 8284
      | 63 => 8268
      | 207 => 8220
      | 242 => 8228
      | _ => 0

abbrev scheme31 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_868b66ce4c3315e2

def addr31 : ℕ → ℕ := fun j => match j with
      | 205 => 8244
      | 243 => 8245
      | _ => 0

abbrev scheme32 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_31d0a63780a3ccca

abbrev addr32 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme36 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b253186a028ec7ff

abbrev addr36 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme38 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_ff904a991bca8209

abbrev addr38 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme39 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_dde25466afecee27

abbrev addr39 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme40 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_139f402765a2ec50

def addr40 : ℕ → ℕ := fun j => match j with
      | 39 => 8260
      | _ => 0

abbrev scheme41 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_eb14a9ed75c0252c

abbrev addr41 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme44 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_65c90a218861fe5f

def addr44 : ℕ → ℕ := fun j => match j with
      | 101 => 8276
      | 107 => 8277
      | _ => 0

abbrev scheme45 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a7aa897fa89a2339

abbrev addr45 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme46 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_d9cfe220d462cdf9

abbrev addr46 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme47 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_9953afa94d668d96

abbrev addr47 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme50 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7d424a298d87e5aa

abbrev addr50 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme51 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_57010ab5a912f4fe

abbrev addr51 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme52 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_9e7e15cce42696a9

abbrev addr52 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme54 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_beae82de70841666

abbrev addr54 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme55 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_b22d269109495c83

abbrev addr55 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme56 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e5dc0571836b89b2

abbrev addr56 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme58 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_bc707a7627ca46a9

abbrev addr58 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme59 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_ea831c778923dd1d

abbrev addr59 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme60 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_92a0b87bc05db073

abbrev addr60 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme62 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e665ce405d1e3da5

abbrev addr62 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme63 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e21cc90f1cb3b15c

abbrev addr63 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme64 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_dbde4308a1e176d1

abbrev addr64 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [40, 2], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [40, 17], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [40, 1], addr3⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [40, 2], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [40, 9], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [40, 7, 41], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [40, 39], addr9⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [40, 4], addr10⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [40, 4], addr11⟩⟩
  | 14 => ⟨4, some ⟨scheme14, [40, 4, 42], addr14⟩⟩
  | 15 => ⟨4, some ⟨scheme15, [40, 7, 42], addr15⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [2, 40, 7, 41, 9, 42, 10, 43, 11, 12, 13, 14, 44], addr16⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [9, 43, 40, 41, 15, 16, 2, 17, 45, 46], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [9, 43, 40, 1, 41, 18, 47, 46, 19, 20], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [2, 43, 40, 21, 45, 16], addr20⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [2, 43, 40, 45, 15, 41, 22, 48], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [2, 40, 43, 23, 49, 50, 51, 0, 52, 53, 54, 55], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [2, 40, 7, 49, 50, 24, 25, 56, 1, 17, 51, 26, 27, 57, 58], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [2, 40, 43, 54, 59, 60, 7], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [9, 40, 43, 7, 41, 25, 61, 21, 28, 62, 24, 54, 63], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [9, 43, 40, 41, 2, 51, 64, 65, 66], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [2, 40, 41, 1, 45, 0, 29, 22, 15, 47, 30, 31], addr28⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [2, 40, 43, 0, 67, 68, 32, 69, 70, 49], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [2, 40, 43, 71, 33, 72, 0, 67], addr32⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [9, 40, 43, 59, 7, 73, 71, 2, 28, 68, 34], addr36⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [9, 40, 43, 7, 61, 47, 74, 0, 25, 49, 35], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [2, 43, 40, 9, 75, 0, 36], addr39⟩⟩
  | 40 => ⟨8, some ⟨scheme40, [2, 40, 43, 16, 41, 1, 46, 47, 60], addr40⟩⟩
  | 41 => ⟨8, some ⟨scheme41, [9, 43, 40, 23, 75, 18, 47], addr41⟩⟩
  | 44 => ⟨8, some ⟨scheme44, [23, 43, 40, 2, 71, 0, 76, 9], addr44⟩⟩
  | 45 => ⟨8, some ⟨scheme45, [2, 40, 43, 9, 49, 47, 73, 41], addr45⟩⟩
  | 46 => ⟨8, some ⟨scheme46, [9, 43, 40, 2, 75, 63, 54, 46, 77, 78], addr46⟩⟩
  | 47 => ⟨8, some ⟨scheme47, [9, 43, 40, 2, 71, 77, 28, 61, 59], addr47⟩⟩
  | 50 => ⟨8, some ⟨scheme50, [9, 43, 40, 2, 47, 42, 79, 77, 37, 38], addr50⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0, 1, 2, 3, 40, 4, 41, 42, 5], addr52⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [0], addr54⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [0], addr55⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [2, 40, 43, 6, 42, 44, 41], addr56⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [0], addr58⟩⟩
  | 59 => ⟨12, some ⟨scheme59, [1, 44, 2, 7, 41], addr59⟩⟩
  | 60 => ⟨12, some ⟨scheme60, [0], addr60⟩⟩
  | 62 => ⟨12, some ⟨scheme62, [1, 44, 41, 4], addr62⟩⟩
  | 63 => ⟨12, some ⟨scheme63, [1, 0, 41, 44, 8, 4, 45], addr63⟩⟩
  | 64 => ⟨12, some ⟨scheme64, [0], addr64⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x28]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[1], [(7, 4), (6, 4), (5, 4), (2, 1), (1, 2), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot4_3582

namespace Levine.ChartWalshPrice.SignedPivot4_3582

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 3582 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_3582
