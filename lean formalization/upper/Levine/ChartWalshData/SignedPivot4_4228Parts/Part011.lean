import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_4228Parts.Part010

namespace Levine.ChartWalshPrice.SignedPivot4_4228

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => match j with
      | 14 => 4104
      | _ => 0

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => match j with
      | 2 => 6158
      | 4 => 4114
      | 5 => 6159
      | 7 => 6162
      | _ => 0

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => match j with
      | 9 => 4096
      | _ => 0

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

def addr4 : ℕ → ℕ := fun j => match j with
      | 1 => 4106
      | 3 => 6144
      | 6 => 4098
      | _ => 0

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

def addr5 : ℕ → ℕ := fun j => match j with
      | 2 => 6146
      | 4 => 6150
      | 13 => 4102
      | _ => 0

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => match j with
      | 1 => 4112
      | 4 => 6152
      | 6 => 4100
      | 7 => 6156
      | _ => 0

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => match j with
      | 2 => 6154
      | 3 => 8192
      | 5 => 6155
      | 12 => 6148
      | _ => 0

abbrev scheme10 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1041d7e6ae7d474a

def addr10 : ℕ → ℕ := fun j => match j with
      | 2 => 6160
      | 5 => 6161
      | 7 => 6168
      | _ => 0

abbrev scheme13 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_f136ed4dba154a55

def addr13 : ℕ → ℕ := fun j => readGuide #[0x18160000100e000018140000100c00002800] (j % 5)

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme17 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a39c90b5ae0b293c

abbrev addr17 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

abbrev addr18 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

def addr19 : ℕ → ℕ := fun j => match j with
      | 55 => 10
      | _ => 0

abbrev scheme20 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e3c33c55f7329820

abbrev addr20 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme21 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0e4c878e0170700a

def addr21 : ℕ → ℕ := fun j => match j with
      | 55 => 6
      | 71 => 7
      | _ => 0

abbrev scheme22 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0ca117e94f8d8a5f

abbrev addr22 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme23 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_35e142cadf29a663

abbrev addr23 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme24 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a34a3bf8e3abf0bf

def addr24 : ℕ → ℕ := fun j => match j with
      | 50 => 16
      | 53 => 17
      | _ => 0

abbrev scheme25 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f407f483a407cf4b

abbrev addr25 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme28 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f24af0217d1636eb

abbrev addr28 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme29 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e0dd8b5ee572a8c2

abbrev addr29 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme31 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_868b66ce4c3315e2

abbrev addr31 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme33 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_883b64c796d9f3ec

def addr33 : ℕ → ℕ := fun j => match j with
      | 51 => 12
      | 148 => 2048
      | _ => 0

abbrev scheme34 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_637570acdb055283

def addr34 : ℕ → ℕ := fun j => match j with
      | 50 => 20
      | _ => 0

abbrev scheme35 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_881dbb44acb94192

abbrev addr35 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme36 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b253186a028ec7ff

def addr36 : ℕ → ℕ := fun j => match j with
      | 116 => 2
      | _ => 0

abbrev scheme37 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b322b982bf2eeb1a

def addr37 : ℕ → ℕ := fun j => match j with
      | 35 => 18
      | _ => 0

abbrev scheme38 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_ff904a991bca8209

def addr38 : ℕ → ℕ := fun j => match j with
      | 35 => 14
      | 37 => 8
      | 86 => 15
      | 87 => 9
      | _ => 0

abbrev scheme43 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f55a2996f543bf1e

def addr43 : ℕ → ℕ := fun j => match j with
      | 55 => 4
      | _ => 0

abbrev scheme49 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_59339bc3a06abb6f

abbrev addr49 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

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

abbrev scheme57 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_c8f2169fc2d0ad55

abbrev addr57 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme58 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_bc707a7627ca46a9

abbrev addr58 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme61 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_204ce0ffcee97d57

abbrev addr61 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme62 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e665ce405d1e3da5

abbrev addr62 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [61, 11, 62, 63, 64, 65], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [64, 59, 66, 67, 68], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [61, 12, 62, 63, 69, 70], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [64, 0, 66, 61, 70, 71, 72], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [61, 60, 64, 69], addr5⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [64, 1, 66, 70, 73, 74, 75], addr6⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [64, 70, 1, 73, 66, 76, 77], addr8⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [64, 1, 66, 68, 78], addr10⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [61, 1, 64, 69], addr13⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 61, 6, 62, 63, 11, 64, 65, 66, 12, 67, 68, 1, 69, 70], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [0, 61, 63, 68, 66, 12, 11, 13, 71, 14, 6, 62, 15, 16, 17, 72, 73], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [0, 66, 74, 12, 72, 1, 15, 75, 76, 77, 78, 79, 68, 64, 18, 19, 80, 81, 82, 83, 84], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [12, 61, 0, 63, 66, 68, 85, 86, 87, 20, 21, 88, 89, 90, 91], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [12, 74, 66, 15, 63, 71, 0, 77, 65, 22, 16, 76, 23], addr20⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [12, 66, 74, 0, 63, 71, 15, 61, 68, 92, 89, 14, 82, 77], addr21⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [15, 61, 0, 74, 81, 11, 71, 66, 24, 6, 93, 75, 76, 25, 26, 94], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [0, 61, 11, 92, 6, 74, 27, 65, 93, 95, 96, 80, 28, 97, 16, 86, 98, 99, 100], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [0, 61, 1, 96, 63, 18, 68, 66, 101, 26, 71, 29, 30, 31, 102, 103, 8, 82, 32, 33, 104, 105, 106, 107], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [12, 74, 63, 66, 28, 96, 108, 61, 32, 23, 75, 97, 89, 109], addr25⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [15, 61, 6, 74, 62, 109, 7, 21, 75, 81, 110, 0, 28, 66, 29, 68, 34], addr28⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [0, 66, 21, 74, 96, 77, 16, 61, 63, 111, 1, 76, 101, 112, 113, 114, 81, 35, 36, 115, 116, 117], addr29⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [0, 74, 6, 1, 79, 85, 77, 66, 21, 81, 89, 37, 61, 82, 91, 118], addr31⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [0, 61, 1, 63, 38, 92, 66, 39, 91, 85, 110, 99, 106, 64, 107, 74, 40, 41, 42, 43, 44, 45, 119], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [0, 74, 6, 111, 66, 96, 16, 120, 97, 46, 121, 47, 122], addr34⟩⟩
  | 35 => ⟨8, some ⟨scheme35, [15, 74, 6, 61, 96, 108, 0, 111, 30, 93, 123, 26, 85, 81, 79, 68], addr35⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [0, 61, 6, 63, 66, 68, 12, 78, 48, 124, 1, 15, 76, 91, 49, 125, 126, 127], addr36⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [0, 61, 74, 15, 63, 6, 108, 50, 128, 71, 1, 40, 81, 77, 68], addr37⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [0, 66, 1, 96, 68, 61, 76, 110, 129, 112, 51, 130, 75, 99, 52, 53, 54, 55, 131, 132], addr38⟩⟩
  | 43 => ⟨8, some ⟨scheme43, [0, 61, 99, 6, 66, 63, 133, 121, 128, 56, 14, 47, 86, 68, 91, 57, 134], addr43⟩⟩
  | 49 => ⟨8, some ⟨scheme49, [0, 61, 6, 74, 111, 89, 30, 56, 75, 93, 58, 1, 32, 26, 67], addr49⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0, 1, 61, 62, 2, 63, 64, 3], addr52⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [1, 0, 61, 4, 5, 65, 66, 67], addr53⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [0], addr54⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [0, 1, 65, 61, 66, 6, 7, 68, 69, 70, 8], addr55⟩⟩
  | 57 => ⟨12, some ⟨scheme57, [0], addr57⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [1, 0, 8, 65, 6, 66, 71, 69], addr58⟩⟩
  | 61 => ⟨12, some ⟨scheme61, [0, 1, 65, 3, 66, 6, 61, 68, 9, 10], addr61⟩⟩
  | 62 => ⟨12, some ⟨scheme62, [0], addr62⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x30010000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 3, 0, 1, 2, 3, 1, 0, 3, 0, 1, 2, 3, 1], [(6, 5), (6, 4), (5, 4), (4, 5), (5, 4), (3, 2), (3, 0), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot4_4228

namespace Levine.ChartWalshPrice.SignedPivot4_4228

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 4228 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_4228
