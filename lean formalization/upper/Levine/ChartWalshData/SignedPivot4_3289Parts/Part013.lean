import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_3289Parts.Part012

namespace Levine.ChartWalshPrice.SignedPivot4_3289

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 3289) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_3289


namespace Levine.ChartWalshPrice.SignedPivot4_3289

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_3289


namespace Levine.ChartWalshPrice.SignedPivot4_3289

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 3289 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_3289


namespace Levine.ChartWalshPrice.SignedPivot4_3289

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => readGuide #[0x78000000000000602c000000000000407c000040250000007000000000000000680000402400000080] (j % 11)

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => readGuide #[0x801400000000000000000000401c00000000000000a000000000000000000000401400006004000000980000009000000088000000a8] (j % 14)

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => readGuide #[0xc8000000000000000000000000000000c000000000000000b80000000000004004000000b0000000d0] (j % 11)

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => readGuide #[0xe8000000e0000000000000000000000000000000000000400c000000d8000000f0] (j % 9)

abbrev scheme7 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_73e5f17bd7aae0af

def addr7 : ℕ → ℕ := fun j => readGuide #[0x100000000000000403d0000600c000000000000402c0000403c000000f8] (j % 8)

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => readGuide #[0x1180000000000004044000000000000000000000110000001080000800c0000408c0000601c00000000] (j % 12)

abbrev scheme9 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0abb1d4c1a504c20

def addr9 : ℕ → ℕ := fun j => readGuide #[0x8004000001300000407400000000000001280000602400000000000001200000406c0000404c] (j % 10)

abbrev scheme10 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1041d7e6ae7d474a

def addr10 : ℕ → ℕ := fun j => readGuide #[0x1380000000000000000000001400000601400000000000040540000409400004034] (j % 10)

abbrev scheme11 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_8405f811101fee93

def addr11 : ℕ → ℕ := fun j => match j with
      | 1 => 328
      | 2 => 16484
      | 7 => 336
      | 8 => 344
      | _ => 0

abbrev scheme12 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_25b6b54486d09a97

def addr12 : ℕ → ℕ := fun j => match j with
      | 2 => 352
      | 5 => 16476
      | 10 => 360
      | _ => 0

abbrev scheme13 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_f136ed4dba154a55

def addr13 : ℕ → ℕ := fun j => readGuide #[0x40840000000000000000000001710000801c00000188000001780000017000000180] (j % 10)

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

def addr18 : ℕ → ℕ := fun j => match j with
      | 93 => 8
      | _ => 0

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme20 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e3c33c55f7329820

abbrev addr20 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme22 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0ca117e94f8d8a5f

abbrev addr22 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme23 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_35e142cadf29a663

def addr23 : ℕ → ℕ := fun j => match j with
      | 216 => 16
      | _ => 0

abbrev scheme24 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a34a3bf8e3abf0bf

abbrev addr24 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme25 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f407f483a407cf4b

abbrev addr25 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme26 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_74ab85ec4769ea72

abbrev addr26 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme27 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a128111b2dc637fd

def addr27 : ℕ → ℕ := fun j => match j with
      | 93 => 24
      | 146 => 32
      | 253 => 4
      | _ => 0

abbrev scheme28 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f24af0217d1636eb

def addr28 : ℕ → ℕ := fun j => match j with
      | 43 => 40
      | _ => 0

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

def addr34 : ℕ → ℕ := fun j => match j with
      | 127 => 8196
      | 169 => 8204
      | _ => 0

abbrev scheme35 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_881dbb44acb94192

abbrev addr35 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme36 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b253186a028ec7ff

def addr36 : ℕ → ℕ := fun j => match j with
      | 91 => 48
      | 181 => 56
      | 213 => 64
      | _ => 0

abbrev scheme37 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b322b982bf2eeb1a

def addr37 : ℕ → ℕ := fun j => match j with
      | 74 => 72
      | 152 => 80
      | 216 => 81
      | _ => 0

abbrev scheme38 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_ff904a991bca8209

abbrev addr38 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme39 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_dde25466afecee27

def addr39 : ℕ → ℕ := fun j => match j with
      | 174 => 88
      | _ => 0

abbrev scheme45 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a7aa897fa89a2339

def addr45 : ℕ → ℕ := fun j => match j with
      | 88 => 96
      | 152 => 97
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

abbrev scheme62 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e665ce405d1e3da5

abbrev addr62 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme63 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e21cc90f1cb3b15c

abbrev addr63 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [14, 11], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [14, 11], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [14, 1], addr3⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [14, 0, 15], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [14, 11], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [14, 11, 16], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [14, 11], addr9⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [14, 9], addr10⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [14, 10, 16, 15], addr11⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [14, 1, 16, 13, 17], addr12⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [14, 11, 0, 16], addr13⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 14, 1, 15, 16, 17], addr16⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [0, 14, 1, 17, 18, 19, 20], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [14, 1, 4, 21], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [0, 14, 1, 22, 17], addr20⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [0, 14, 23, 1, 18, 24], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [14, 0, 1, 25, 16, 26, 27, 28], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [0, 14, 1, 5, 21], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [0, 14, 1, 5, 18, 6, 29, 30, 31], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [0, 14, 1, 7, 32], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [0, 14, 1, 33, 2, 18, 19, 32, 34], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [0, 14, 25, 28, 2, 34, 32, 35], addr28⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [0, 14, 1, 7, 22, 16], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [14, 0, 1, 25, 4, 5], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [0, 14, 1, 18, 25, 31], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [0, 14, 1, 7], addr32⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [14, 1, 8, 33, 36, 18, 27, 16], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [14, 1, 0, 2, 37, 38, 26, 36, 39], addr34⟩⟩
  | 35 => ⟨8, some ⟨scheme35, [14, 1, 5, 0, 9, 38, 37, 40], addr35⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [14, 1, 41, 0, 22, 23, 33, 39, 32, 10], addr36⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [14, 1, 0, 18, 9, 25, 22, 40, 11, 42], addr37⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [14, 0, 36, 8, 21, 12, 43], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [0, 14, 36, 1, 25, 28, 17], addr39⟩⟩
  | 45 => ⟨8, some ⟨scheme45, [14, 0, 1, 33, 18, 37, 44, 45], addr45⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0], addr52⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [0, 14, 15, 1, 2], addr53⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [0, 1, 15, 3], addr54⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [0], addr55⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [0], addr56⟩⟩
  | 57 => ⟨12, some ⟨scheme57, [1, 15, 0, 16, 2, 17], addr57⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [15, 0, 1, 16], addr58⟩⟩
  | 59 => ⟨12, some ⟨scheme59, [0], addr59⟩⟩
  | 62 => ⟨12, some ⟨scheme62, [0, 1, 15], addr62⟩⟩
  | 63 => ⟨12, some ⟨scheme63, [0], addr63⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0xa0050000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 1, 2, 1, 3, 0, 1, 0, 2, 3, 1, 0, 2], [(6, 4), (2, 1), (1, 3), (1, 2), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot4_3289
