import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_5309Parts.Part017

namespace Levine.ChartWalshPrice.SignedPivot4_5309

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => match j with
      | 6 => 32772
      | 7 => 40972
      | _ => 0

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => readGuide #[0xc004000000000000e0040000c00c000000000000c02c00000000000000080001002c] (j % 9)

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => match j with
      | 6 => 73748
      | 12 => 73749
      | 13 => 73740
      | _ => 0

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

def addr5 : ℕ → ℕ := fun j => match j with
      | 6 => 73732
      | 7 => 81924
      | 12 => 73733
      | 14 => 16
      | _ => 0

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => readGuide #[0x1800c000000000000000000018004000000000000c03c0001600c0000c03d] (j % 8)

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => readGuide #[0xc01c0000c034000160140001602c0001001c00000018] (j % 7)

abbrev scheme9 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0abb1d4c1a504c20

def addr9 : ℕ → ℕ := fun j => match j with
      | 7 => 106500
      | _ => 0

abbrev scheme10 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1041d7e6ae7d474a

def addr10 : ℕ → ℕ := fun j => match j with
      | 6 => 32
      | 15 => 90140
      | _ => 0

abbrev scheme11 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_8405f811101fee93

def addr11 : ℕ → ℕ := fun j => readGuide #[0x1000c0000c0240001c0040000002800000000000000000000000000000000000000000001201c0000c0140001e004] (j % 12)

abbrev scheme12 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_25b6b54486d09a97

def addr12 : ℕ → ℕ := fun j => readGuide #[0x30000000000000000000000000000160240000800c000160040000c044000160050000000000010024] (j % 12)

abbrev scheme15 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_6ca3909b360bd5cb

def addr15 : ℕ → ℕ := fun j => readGuide #[0xa0040002000400000000000100040001001500000000000000000000000000000000000000000000004000000000000000380000000000010014] (j % 15)

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme17 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a39c90b5ae0b293c

abbrev addr17 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

abbrev addr18 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

def addr19 : ℕ → ℕ := fun j => match j with
      | 118 => 12
      | 124 => 13
      | _ => 0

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

def addr27 : ℕ → ℕ := fun j => match j with
      | 120 => 8196
      | _ => 0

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

def addr33 : ℕ → ℕ := fun j => match j with
      | 23 => 4
      | _ => 0

abbrev scheme36 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b253186a028ec7ff

def addr36 : ℕ → ℕ := fun j => match j with
      | 201 => 16388
      | 249 => 16389
      | _ => 0

abbrev scheme38 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_ff904a991bca8209

def addr38 : ℕ → ℕ := fun j => match j with
      | 31 => 24580
      | 79 => 24581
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

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [0, 45, 46, 42, 47, 48], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [45, 15, 49, 20, 50], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [45, 43, 31, 47, 51, 52], addr3⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [45, 3, 49, 53], addr5⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [45, 3, 10, 49, 54], addr6⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [45, 1, 46, 55, 56, 57, 58], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [3, 45, 59, 47], addr9⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [45, 3, 44, 49, 60], addr10⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [45, 61, 1, 47, 46], addr11⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [45, 1, 60, 49], addr12⟩⟩
  | 15 => ⟨4, some ⟨scheme15, [45, 59, 1], addr15⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [3, 45, 0, 46, 47, 48, 49, 50, 51, 10, 52], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [3, 45, 0, 46, 53, 14, 54, 55, 6, 56, 57, 58], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [3, 45, 10, 58, 53, 6, 15, 59, 50, 52, 60, 61], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [3, 53, 45, 10, 58, 2, 60, 62, 63, 64, 65, 16, 66, 67, 68, 69], addr19⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [3, 65, 0, 62, 46, 10, 49, 59, 70, 14, 50, 51, 45, 17, 18, 71, 72], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [3, 45, 53, 0, 62, 46, 73, 14, 13, 19, 74, 75, 76, 77, 78], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [3, 45, 46, 15, 74, 67, 73, 79, 53, 76, 50, 20, 80, 81, 82], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [3, 45, 46, 83, 12, 71, 74, 21, 84, 13, 65], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [3, 45, 64, 47, 85, 86, 87, 88, 12], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [3, 45, 53, 20, 79, 71, 50, 73, 89, 70, 90, 49, 22], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [3, 45, 79, 83, 0, 91, 82, 92, 93], addr28⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [3, 79, 64, 8, 46, 45, 6, 74, 23, 94, 48, 69, 95], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [3, 65, 94, 89, 92, 79, 73, 45, 58, 96, 97, 98], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [3, 45, 10, 65, 94, 73, 58, 79, 7, 64, 99, 17, 97, 92, 24, 25, 26, 100, 101, 102], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [3, 45, 0, 64, 46, 90, 94, 103, 104], addr32⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [3, 53, 65, 94, 87, 16, 63, 79, 105, 27, 28, 29], addr33⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [3, 45, 64, 10, 46, 54, 30, 81, 31, 50, 86, 62, 90, 32, 33, 34, 35], addr36⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [3, 45, 10, 62, 64, 46, 19, 87, 86, 59, 79, 36, 106, 88, 37, 38], addr38⟩⟩
  | 44 => ⟨8, some ⟨scheme44, [3, 45, 0, 53, 98, 47, 107, 60, 39, 40], addr44⟩⟩
  | 45 => ⟨8, some ⟨scheme45, [3, 45, 10, 53, 62, 41, 46, 79, 81, 108, 5, 19, 89, 70, 49, 109], addr45⟩⟩
  | 46 => ⟨8, some ⟨scheme46, [3, 79, 107, 74, 45, 89, 110, 2, 111], addr46⟩⟩
  | 47 => ⟨8, some ⟨scheme47, [3, 45, 53, 79, 6, 54, 52, 31, 88, 5, 30, 94, 71], addr47⟩⟩
  | 48 => ⟨8, some ⟨scheme48, [3, 65, 46, 45, 8, 85, 48, 10, 68], addr48⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0, 1, 45, 2, 3, 4], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0, 45, 1, 3, 5, 46], addr52⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [0, 2, 45, 3, 46, 6], addr53⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [0, 3, 5, 2, 7], addr54⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [0, 7], addr55⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [0, 45, 8], addr58⟩⟩
  | 59 => ⟨12, some ⟨scheme59, [0, 45, 8, 9, 10, 5, 47, 11, 48], addr59⟩⟩
  | 60 => ⟨12, some ⟨scheme60, [3], addr60⟩⟩
  | 61 => ⟨12, some ⟨scheme61, [3, 6, 45, 49, 5, 50, 51], addr61⟩⟩
  | 62 => ⟨12, some ⟨scheme62, [0, 51, 50, 8, 45], addr62⟩⟩
  | 63 => ⟨12, some ⟨scheme63, [0, 45, 2, 50, 12, 13], addr63⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x220050000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 2, 3, 1, 2, 3, 0, 1, 0, 2, 3, 1, 2, 3, 0], [(7, 6), (7, 5), (6, 7), (6, 5), (6, 4), (6, 0), (7, 6), (5, 7), (5, 6), (5, 4), (5, 0), (6, 5), (2, 1), (1, 3), (1, 2), (1, 0), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot4_5309

namespace Levine.ChartWalshPrice.SignedPivot4_5309

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 5309 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_5309
