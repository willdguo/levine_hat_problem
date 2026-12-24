import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_1402Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_1402

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_1402


namespace Levine.ChartWalshPrice.SignedPivot4_1402

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 1402 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_1402


namespace Levine.ChartWalshPrice.SignedPivot4_1402

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => match j with
      | 2 => 124
      | 6 => 125
      | _ => 0

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => match j with
      | 4 => 126
      | 6 => 128
      | _ => 0

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => match j with
      | 0 => 130
      | 2 => 132
      | 6 => 133
      | _ => 0

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

def addr4 : ℕ → ℕ := fun j => match j with
      | 2 => 134
      | 4 => 136
      | 6 => 138
      | _ => 0

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

def addr5 : ℕ → ℕ := fun j => match j with
      | 0 => 140
      | 2 => 142
      | _ => 0

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => match j with
      | 2 => 144
      | 4 => 146
      | 6 => 145
      | _ => 0

abbrev scheme9 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0abb1d4c1a504c20

def addr9 : ℕ → ℕ := fun j => match j with
      | 0 => 148
      | 2 => 150
      | 6 => 151
      | _ => 0

abbrev scheme10 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1041d7e6ae7d474a

def addr10 : ℕ → ℕ := fun j => match j with
      | 2 => 152
      | 6 => 153
      | _ => 0

abbrev scheme11 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_8405f811101fee93

def addr11 : ℕ → ℕ := fun j => match j with
      | 0 => 154
      | 2 => 156
      | 6 => 157
      | _ => 0

abbrev scheme12 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_25b6b54486d09a97

def addr12 : ℕ → ℕ := fun j => match j with
      | 4 => 158
      | 6 => 160
      | _ => 0

abbrev scheme13 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_f136ed4dba154a55

def addr13 : ℕ → ℕ := fun j => match j with
      | 0 => 162
      | 2 => 164
      | 6 => 166
      | _ => 0

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

def addr16 : ℕ → ℕ := fun j => match j with
      | 23 => 2
      | 33 => 4
      | 97 => 5
      | _ => 0

abbrev scheme17 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a39c90b5ae0b293c

abbrev addr17 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

def addr18 : ℕ → ℕ := fun j => readGuide #[0x8000000000000000900000000000000000000000a0000000c000000060000000000000000] (j % 10)

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme21 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0e4c878e0170700a

def addr21 : ℕ → ℕ := fun j => match j with
      | 17 => 14
      | 18 => 16
      | _ => 0

abbrev scheme23 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_35e142cadf29a663

abbrev addr23 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme24 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a34a3bf8e3abf0bf

def addr24 : ℕ → ℕ := fun j => readGuide #[0x150000001a000000000000001200000018000000000000000000000000000000140000000000000016] (j % 13)

abbrev scheme25 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f407f483a407cf4b

def addr25 : ℕ → ℕ := fun j => match j with
      | 42 => 28
      | 54 => 30
      | 110 => 29
      | 114 => 31
      | _ => 0

abbrev scheme26 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_74ab85ec4769ea72

def addr26 : ℕ → ℕ := fun j => match j with
      | 142 => 32
      | _ => 0

abbrev scheme27 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a128111b2dc637fd

def addr27 : ℕ → ℕ := fun j => match j with
      | 1 => 34
      | 9 => 36
      | _ => 0

abbrev scheme28 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f24af0217d1636eb

def addr28 : ℕ → ℕ := fun j => match j with
      | 82 => 38
      | 86 => 39
      | 138 => 40
      | _ => 0

abbrev scheme29 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e0dd8b5ee572a8c2

def addr29 : ℕ → ℕ := fun j => readGuide #[0x320000002a000000000000002e0000002c0000003000000000] (j % 10)

abbrev scheme30 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_398f3527509ffb0c

def addr30 : ℕ → ℕ := fun j => match j with
      | 9 => 52
      | 110 => 54
      | _ => 0

abbrev scheme31 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_868b66ce4c3315e2

def addr31 : ℕ → ℕ := fun j => readGuide #[0x40000000000000003e0000003c00000000000000000000004400000042000000380000003a] (j % 11)

abbrev scheme32 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_31d0a63780a3ccca

def addr32 : ℕ → ℕ := fun j => match j with
      | 42 => 70
      | _ => 0

abbrev scheme33 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_883b64c796d9f3ec

def addr33 : ℕ → ℕ := fun j => match j with
      | 97 => 72
      | 189 => 74
      | 238 => 76
      | _ => 0

abbrev scheme34 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_637570acdb055283

def addr34 : ℕ → ℕ := fun j => match j with
      | 1 => 78
      | 118 => 80
      | _ => 0

abbrev scheme35 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_881dbb44acb94192

def addr35 : ℕ → ℕ := fun j => match j with
      | 80 => 82
      | 83 => 84
      | 170 => 86
      | 189 => 88
      | _ => 0

abbrev scheme36 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b253186a028ec7ff

def addr36 : ℕ → ℕ := fun j => match j with
      | 83 => 90
      | _ => 0

abbrev scheme37 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b322b982bf2eeb1a

def addr37 : ℕ → ℕ := fun j => match j with
      | 97 => 92
      | 103 => 94
      | 238 => 96
      | _ => 0

abbrev scheme42 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e075e54caf3f06ad

def addr42 : ℕ → ℕ := fun j => readGuide #[0x670000006a00000064000000000000000000000000000000000000006800000066000000000000006200000000] (j % 12)

abbrev scheme43 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f55a2996f543bf1e

def addr43 : ℕ → ℕ := fun j => match j with
      | 16 => 108
      | 19 => 110
      | 23 => 112
      | 111 => 114
      | _ => 0

abbrev scheme49 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_59339bc3a06abb6f

def addr49 : ℕ → ℕ := fun j => readGuide #[0x790000007a0000007800000000000000760000007b000000740000000000000000000000000000007500000000] (j % 13)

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
  | 1 => ⟨4, some ⟨scheme1, [14, 10], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [14, 6, 15], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [14, 9], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [14, 6], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [14, 9], addr5⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [14, 6], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [14, 6], addr9⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [14, 0], addr10⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [14, 6], addr11⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [14, 6, 15], addr12⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [14, 0], addr13⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 14, 15, 16, 17, 10, 18, 19, 20, 1, 2, 21, 22], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [0, 14, 16, 15, 21, 2, 23, 24, 19, 25, 26, 27], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [0, 14, 16, 21, 18, 2, 28, 23, 20, 29, 30, 31, 32, 33, 34], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0, 14, 16, 25, 18, 29, 35, 36, 37, 2, 24, 33, 38, 39, 40], addr19⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [14, 21, 16, 2, 17, 1, 40, 37, 28, 22, 25, 32, 41], addr21⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [0, 14, 15, 21, 16, 2, 28, 36, 42, 26, 41, 43], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [0, 16, 14, 21, 15, 20, 44, 10, 30, 34, 45, 46, 47], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [0, 14, 15, 21, 16, 48, 41, 36, 24, 40, 46], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [0, 14, 15, 21, 16, 49, 17, 37, 50, 51], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [0, 14, 48, 15, 16, 21, 17, 52, 53, 2], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [0, 14, 15, 25, 21, 48, 46, 49, 20, 16, 34, 11, 54], addr28⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [0, 16, 14, 21, 15, 2, 28, 25, 55, 41, 31, 42, 56, 57, 58, 59], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [0, 14, 16, 48, 15, 2, 56, 55, 59, 60, 42, 61], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [0, 16, 14, 59, 21, 55, 28, 1, 62, 56, 25, 57, 63, 64], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [0, 14, 16, 21, 2, 48, 55, 53, 65, 1, 66, 67], addr32⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [0, 14, 15, 21, 16, 56, 2, 60, 17, 9, 8, 26, 46, 12, 68], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [0, 14, 48, 15, 16, 21, 23, 2, 56, 52, 65, 69], addr34⟩⟩
  | 35 => ⟨8, some ⟨scheme35, [0, 14, 15, 21, 2, 16, 70, 35, 71, 9, 48, 17, 40, 59, 72], addr35⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [0, 14, 48, 15, 16, 56, 2, 21, 73, 9], addr36⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [0, 14, 16, 65, 21, 2, 41, 55, 48, 26, 59, 54, 67, 13, 74], addr37⟩⟩
  | 42 => ⟨8, some ⟨scheme42, [0, 16, 14, 21, 2, 55, 20, 56, 1, 3, 25, 30, 42, 67, 75, 76, 77, 78, 79], addr42⟩⟩
  | 43 => ⟨8, some ⟨scheme43, [0, 14, 15, 21, 8, 41, 46, 3, 35, 26, 29, 2, 56, 42, 51, 80, 81], addr43⟩⟩
  | 49 => ⟨8, some ⟨scheme49, [0, 14, 21, 15, 16, 48, 41, 20, 82, 1, 3, 2, 32], addr49⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0, 1, 14, 15, 16, 17], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0, 16, 14, 2, 3], addr52⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [0, 16, 18, 1, 2, 19, 20, 15, 21], addr53⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [0, 16, 1, 2, 19, 18, 21, 4, 22], addr54⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [0, 16, 23, 24, 3, 1, 19, 15, 5], addr55⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [19, 16, 1, 2, 3, 23, 25, 26, 27, 14, 6, 7, 8], addr56⟩⟩
  | 57 => ⟨12, some ⟨scheme57, [0, 19, 3, 2, 16, 17, 23, 25], addr57⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [0, 15, 24, 16, 3, 8, 19, 28, 7], addr58⟩⟩
  | 61 => ⟨12, some ⟨scheme61, [0, 14, 1, 16, 2, 21, 15, 29, 9], addr61⟩⟩
  | 62 => ⟨12, some ⟨scheme62, [0, 14, 16, 1, 30], addr62⟩⟩
  | 65 => ⟨12, some ⟨scheme65, [19, 16, 3, 1, 29, 4, 23, 10, 8, 31], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0xa90000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 1, 3, 1, 0], [(6, 5), (1, 2)]⟩

end Levine.ChartWalshPrice.SignedPivot4_1402


namespace Levine.ChartWalshPrice.SignedPivot4_1402

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 1402 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_1402
