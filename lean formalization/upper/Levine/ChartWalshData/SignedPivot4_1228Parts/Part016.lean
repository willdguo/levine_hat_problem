import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_1228Parts.Part015

namespace Levine.ChartWalshPrice.SignedPivot4_1228

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => match j with
      | 3 => 32836
      | 13 => 32780
      | 15 => 32837
      | _ => 0

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => readGuide #[0xc0050000e014000000000000c0040000a00400010004] (j % 9)

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => match j with
      | 3 => 32844
      | 15 => 32845
      | _ => 0

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

def addr4 : ℕ → ℕ := fun j => match j with
      | 1 => 32812
      | 3 => 32796
      | 6 => 65548
      | 13 => 32820
      | _ => 0

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

def addr5 : ℕ → ℕ := fun j => match j with
      | 3 => 32804
      | 6 => 73732
      | _ => 0

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => match j with
      | 5 => 32788
      | _ => 0

abbrev scheme9 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0abb1d4c1a504c20

def addr9 : ℕ → ℕ := fun j => match j with
      | 4 => 57356
      | 13 => 32828
      | _ => 0

abbrev scheme10 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1041d7e6ae7d474a

def addr10 : ℕ → ℕ := fun j => match j with
      | 4 => 65564
      | 9 => 81924
      | _ => 0

abbrev scheme11 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_8405f811101fee93

abbrev addr11 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme12 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_25b6b54486d09a97

def addr12 : ℕ → ℕ := fun j => match j with
      | 1 => 57348
      | 3 => 32772
      | 6 => 40972
      | _ => 0

abbrev scheme13 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_f136ed4dba154a55

def addr13 : ℕ → ℕ := fun j => match j with
      | 6 => 49164
      | 9 => 65556
      | 11 => 90116
      | 14 => 65572
      | _ => 0

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme17 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a39c90b5ae0b293c

abbrev addr17 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

def addr18 : ℕ → ℕ := fun j => match j with
      | 97 => 4
      | 177 => 5
      | _ => 0

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme21 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0e4c878e0170700a

abbrev addr21 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme23 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_35e142cadf29a663

def addr23 : ℕ → ℕ := fun j => match j with
      | 115 => 8236
      | 191 => 8237
      | _ => 0

abbrev scheme24 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a34a3bf8e3abf0bf

def addr24 : ℕ → ℕ := fun j => match j with
      | 52 => 8196
      | 116 => 8204
      | 180 => 8205
      | 244 => 8197
      | _ => 0

abbrev scheme25 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f407f483a407cf4b

def addr25 : ℕ → ℕ := fun j => match j with
      | 67 => 8212
      | 79 => 8213
      | _ => 0

abbrev scheme26 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_74ab85ec4769ea72

abbrev addr26 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme27 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a128111b2dc637fd

def addr27 : ℕ → ℕ := fun j => match j with
      | 65 => 8260
      | _ => 0

abbrev scheme28 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f24af0217d1636eb

abbrev addr28 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme29 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e0dd8b5ee572a8c2

abbrev addr29 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme30 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_398f3527509ffb0c

def addr30 : ℕ → ℕ := fun j => match j with
      | 67 => 16396
      | 71 => 16388
      | _ => 0

abbrev scheme31 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_868b66ce4c3315e2

abbrev addr31 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme32 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_31d0a63780a3ccca

abbrev addr32 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme33 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_883b64c796d9f3ec

def addr33 : ℕ → ℕ := fun j => match j with
      | 246 => 8268
      | _ => 0

abbrev scheme34 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_637570acdb055283

def addr34 : ℕ → ℕ := fun j => match j with
      | 65 => 8244
      | 241 => 8220
      | _ => 0

abbrev scheme35 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_881dbb44acb94192

def addr35 : ℕ → ℕ := fun j => match j with
      | 58 => 8228
      | 77 => 8252
      | 186 => 12
      | _ => 0

abbrev scheme36 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b253186a028ec7ff

abbrev addr36 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme37 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b322b982bf2eeb1a

def addr37 : ℕ → ℕ := fun j => match j with
      | 101 => 24580
      | _ => 0

abbrev scheme42 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e075e54caf3f06ad

def addr42 : ℕ → ℕ := fun j => match j with
      | 97 => 28
      | 177 => 29
      | _ => 0

abbrev scheme43 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f55a2996f543bf1e

abbrev addr43 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme49 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_59339bc3a06abb6f

def addr49 : ℕ → ℕ := fun j => match j with
      | 27 => 36
      | 97 => 20
      | 103 => 37
      | 177 => 21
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

abbrev scheme61 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_204ce0ffcee97d57

abbrev addr61 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme62 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e665ce405d1e3da5

abbrev addr62 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme65 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_ccf3541d7555bf6b

abbrev addr65 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [20, 59, 60, 61, 62, 63, 64, 65], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [66, 31, 67, 2, 64, 65], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [17, 66, 64, 65, 68, 69, 70], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [66, 36, 5, 64, 71, 72, 73], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [5, 66, 74, 75, 76, 77], addr5⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [56, 73, 78, 79, 57, 75, 80, 81], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [79, 33, 76, 75, 59, 82, 83, 84], addr9⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [79, 5, 8, 68, 75, 78, 80, 85], addr10⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [20, 79, 2, 59, 76, 84, 81], addr11⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [5, 81, 86, 29, 37, 71, 75, 73], addr12⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [36, 81, 75, 78, 71, 87], addr13⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [5, 59, 60, 61, 16, 17, 62, 63, 0], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [5, 59, 60, 64, 65, 4, 61, 1, 18, 66, 67], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [5, 59, 15, 68, 19, 65, 20, 21, 22, 23], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [5, 59, 65, 17, 23, 69, 70, 60, 61, 24, 25], addr19⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [5, 59, 65, 26, 16, 20, 68, 27, 28, 29, 30, 71, 72], addr21⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [5, 59, 60, 65, 31, 73, 74, 19, 15, 18, 32, 75], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [5, 59, 60, 65, 76, 26, 71, 29, 68, 77], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [5, 59, 74, 33, 73, 78, 20, 62, 79, 8, 60], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [5, 59, 71, 70, 80, 81, 69, 10, 60], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [5, 59, 74, 65, 26, 68, 0, 82, 31, 75, 78, 34, 83, 84], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [5, 59, 74, 80, 35, 85, 11, 79, 68], addr28⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [5, 59, 19, 70, 64, 36, 71, 37, 66, 76], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [5, 59, 60, 61, 74, 38, 86, 68, 39, 87, 25, 78, 88], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [5, 59, 70, 65, 36, 71, 29, 40, 89, 73, 90], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [5, 59, 65, 37, 60, 41, 42], addr32⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [5, 59, 74, 0, 2, 76, 65, 43, 91, 1, 66, 64, 44, 92, 93], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [5, 59, 70, 94, 4, 13, 31, 19, 45, 46, 2, 9, 40, 62, 78, 47, 95], addr34⟩⟩
  | 35 => ⟨8, some ⟨scheme35, [5, 59, 74, 61, 0, 2, 27, 80, 96, 97, 98], addr35⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [5, 59, 74, 80, 94, 19, 76, 68, 92, 48, 99, 100, 101], addr36⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [36, 59, 74, 0, 61, 37, 62, 93, 65, 49, 75, 76, 50, 102], addr37⟩⟩
  | 42 => ⟨8, some ⟨scheme42, [5, 59, 68, 80, 27, 65, 103, 51, 30, 62, 104], addr42⟩⟩
  | 43 => ⟨8, some ⟨scheme43, [36, 59, 74, 0, 21, 103, 2, 5, 105, 24, 50, 44, 62, 79, 65], addr43⟩⟩
  | 49 => ⟨8, some ⟨scheme49, [36, 59, 16, 74, 76, 95, 2, 51, 68, 60, 52, 15, 21, 53, 54, 55, 56, 57, 58, 106], addr49⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0, 1, 59, 60, 61, 2, 62, 63, 3, 64, 65], addr52⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [2, 4, 5, 66, 62, 6], addr53⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [0], addr54⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [0], addr55⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [5, 1, 66, 61, 0, 67, 2, 7, 8, 9, 10, 11, 12], addr56⟩⟩
  | 57 => ⟨12, some ⟨scheme57, [5, 4, 61, 0, 66, 2, 67], addr57⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [0], addr58⟩⟩
  | 61 => ⟨12, some ⟨scheme61, [0], addr61⟩⟩
  | 62 => ⟨12, some ⟨scheme62, [9, 0, 5, 66, 2, 13, 14, 15], addr62⟩⟩
  | 65 => ⟨12, some ⟨scheme65, [0], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x180050000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 1, 3, 1, 0], [(7, 5), (6, 5), (1, 2)]⟩

end Levine.ChartWalshPrice.SignedPivot4_1228

namespace Levine.ChartWalshPrice.SignedPivot4_1228

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 1228 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_1228
