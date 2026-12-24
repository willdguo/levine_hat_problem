import Levine.ChartWalshData.SignedPivot4_566Parts.Cache
import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_566Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot4_566

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => match j with
      | 4 => 104
      | 6 => 112
      | 8 => 120
      | 10 => 128
      | _ => 0

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => readGuide #[0x90000000a000000000000000980000008800002004000000a8] (j % 7)

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => match j with
      | 6 => 176
      | 10 => 184
      | 12 => 177
      | _ => 0

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

def addr4 : ℕ → ℕ := fun j => readGuide #[0xc8000000c9000000c0000000d00000000000000000000000c1] (j % 7)

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

def addr5 : ℕ → ℕ := fun j => match j with
      | 4 => 216
      | 10 => 224
      | 12 => 232
      | _ => 0

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => readGuide #[0x10000000000000000f800000108000000f00000000000004004] (j % 7)

abbrev scheme7 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_73e5f17bd7aae0af

def addr7 : ℕ → ℕ := fun j => match j with
      | 4 => 272
      | 6 => 280
      | 12 => 281
      | _ => 0

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => readGuide #[0x130000001310000012800000000000001200000000000000129] (j % 7)

abbrev scheme11 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_8405f811101fee93

def addr11 : ℕ → ℕ := fun j => readGuide #[0x148000001410000014000000149000000000000015000000138] (j % 9)

abbrev scheme12 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_25b6b54486d09a97

def addr12 : ℕ → ℕ := fun j => match j with
      | 4 => 344
      | 6 => 352
      | 12 => 353
      | 14 => 345
      | _ => 0

abbrev scheme15 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_6ca3909b360bd5cb

def addr15 : ℕ → ℕ := fun j => match j with
      | 2 => 360
      | 6 => 368
      | 8 => 376
      | 12 => 369
      | _ => 0

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme17 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a39c90b5ae0b293c

abbrev addr17 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

def addr18 : ℕ → ℕ := fun j => match j with
      | 119 => 28
      | 187 => 68
      | _ => 0

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme20 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e3c33c55f7329820

abbrev addr20 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme21 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0e4c878e0170700a

def addr21 : ℕ → ℕ := fun j => match j with
      | 88 => 36
      | _ => 0

abbrev scheme22 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0ca117e94f8d8a5f

def addr22 : ℕ → ℕ := fun j => match j with
      | 5 => 124
      | 13 => 44
      | 15 => 84
      | 248 => 8
      | _ => 0

abbrev scheme23 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_35e142cadf29a663

abbrev addr23 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme24 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a34a3bf8e3abf0bf

abbrev addr24 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme26 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_74ab85ec4769ea72

def addr26 : ℕ → ℕ := fun j => match j with
      | 153 => 16
      | _ => 0

abbrev scheme27 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a128111b2dc637fd

def addr27 : ℕ → ℕ := fun j => match j with
      | 120 => 4
      | _ => 0

abbrev scheme28 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f24af0217d1636eb

def addr28 : ℕ → ℕ := fun j => match j with
      | 5 => 76
      | 88 => 24
      | 221 => 32
      | _ => 0

abbrev scheme29 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e0dd8b5ee572a8c2

abbrev addr29 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme30 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_398f3527509ffb0c

abbrev addr30 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme31 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_868b66ce4c3315e2

def addr31 : ℕ → ℕ := fun j => readGuide #[0x750000005c00000074000000000000006400000000000000000000005d00000000] (j % 9)

abbrev scheme32 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_31d0a63780a3ccca

def addr32 : ℕ → ℕ := fun j => match j with
      | 6 => 40
      | 12 => 41
      | _ => 0

abbrev scheme37 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b322b982bf2eeb1a

def addr37 : ℕ → ℕ := fun j => match j with
      | 40 => 48
      | 42 => 49
      | 93 => 56
      | 248 => 57
      | _ => 0

abbrev scheme42 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e075e54caf3f06ad

def addr42 : ℕ → ℕ := fun j => match j with
      | 88 => 12
      | 216 => 20
      | 247 => 13
      | _ => 0

abbrev scheme44 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_65c90a218861fe5f

abbrev addr44 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme45 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a7aa897fa89a2339

def addr45 : ℕ → ℕ := fun j => match j with
      | 48 => 52
      | 176 => 60
      | 240 => 108
      | _ => 0

abbrev scheme47 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_9953afa94d668d96

def addr47 : ℕ → ℕ := fun j => readGuide #[0x40000000510000005000000041000000480000000000000000] (j % 9)

abbrev scheme48 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_d6b992f07b5a2046

abbrev addr48 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme49 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_59339bc3a06abb6f

def addr49 : ℕ → ℕ := fun j => match j with
      | 127 => 88
      | 131 => 96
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

abbrev scheme59 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_ea831c778923dd1d

abbrev addr59 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme60 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_92a0b87bc05db073

abbrev addr60 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme61 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_204ce0ffcee97d57

abbrev addr61 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme62 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e665ce405d1e3da5

abbrev addr62 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme65 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_ccf3541d7555bf6b

abbrev addr65 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [23, 24, 4, 25], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [23, 4, 24], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [23, 4, 24, 26, 27], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [23, 16, 24], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [23, 17, 24, 28], addr5⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [23, 24, 4], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [23, 3, 24, 29], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [23, 21, 24], addr8⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [23, 4, 30], addr11⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [23, 3, 24], addr12⟩⟩
  | 15 => ⟨4, some ⟨scheme15, [23, 4, 24, 31, 32], addr15⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [23, 7, 24, 25, 0], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [23, 24, 16, 17, 3, 26], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [23, 7, 15, 25, 27, 28, 29], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [23, 0, 4, 2, 30, 28, 31], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [23, 0, 32, 7], addr20⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [23, 0, 7, 33, 13], addr21⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [23, 0, 24, 30, 18, 9, 26, 29], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [23, 15, 24, 31, 19, 3, 20], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [23, 7, 0, 30, 31, 25, 19], addr24⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [23, 0, 24, 21, 31, 34], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [23, 0, 7, 24, 33], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [23, 0, 24, 15, 30, 35, 36, 37], addr28⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [23, 7, 21, 31], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [23, 15, 0], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [23, 0, 2, 30, 29, 25], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [23, 0, 24, 14, 38], addr32⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [23, 0, 24, 4, 39, 5], addr37⟩⟩
  | 42 => ⟨8, some ⟨scheme42, [23, 7, 0, 40, 1], addr42⟩⟩
  | 44 => ⟨8, some ⟨scheme44, [23, 0, 41, 2, 38, 22, 42], addr44⟩⟩
  | 45 => ⟨8, some ⟨scheme45, [23, 0, 38, 2, 42, 29], addr45⟩⟩
  | 47 => ⟨8, some ⟨scheme47, [23, 0, 41, 4, 38, 42], addr47⟩⟩
  | 48 => ⟨8, some ⟨scheme48, [23, 0, 2, 38, 4], addr48⟩⟩
  | 49 => ⟨8, some ⟨scheme49, [23, 0, 24, 43, 25, 4, 7], addr49⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0, 23, 1, 24, 2, 3, 4, 5, 6, 25], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0, 3, 7, 24, 26, 27, 8], addr52⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [0, 23, 9, 3, 24, 28, 25, 4, 29], addr53⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [0, 24, 9, 10, 11, 2, 30, 12], addr54⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [0, 24, 11, 7, 28, 6, 23], addr55⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [0, 28, 11, 24, 13, 31], addr56⟩⟩
  | 59 => ⟨12, some ⟨scheme59, [24, 0, 2, 30, 28, 11, 26], addr59⟩⟩
  | 60 => ⟨12, some ⟨scheme60, [4, 24, 0, 28, 27, 14, 29, 31], addr60⟩⟩
  | 61 => ⟨12, some ⟨scheme61, [0, 28, 11, 30, 24, 13, 15], addr61⟩⟩
  | 62 => ⟨12, some ⟨scheme62, [0, 24, 13, 2, 32, 11, 5, 30], addr62⟩⟩
  | 65 => ⟨12, some ⟨scheme65, [0, 24, 3, 4, 7, 6, 33], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x17]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[2, 3, 1, 0, 2, 3, 0, 1, 0, 2, 3, 0, 1, 3], [(7, 6), (5, 6), (3, 1), (3, 0), (2, 1), (2, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot4_566


namespace Levine.ChartWalshPrice.SignedPivot4_566

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 566 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_566


namespace Levine.ChartWalshPrice.SignedPivot4_566

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidImage0 : Star.test grid4.rotate plan pool guard hints bank ⟨0, by decide⟩ = true :=
  RotatedCache.checkedAt cachedBase_ok cachedExtra_ok (by kernel_check_true)

theorem paidImage1 : Star.test grid4.rotate plan pool guard hints bank ⟨1, by decide⟩ = true :=
  RotatedCache.checkedAt cachedBase_ok cachedExtra_ok (by kernel_check_true)

theorem paidImage2 : Star.test grid4.rotate plan pool guard hints bank ⟨2, by decide⟩ = true :=
  RotatedCache.checkedAt cachedBase_ok cachedExtra_ok (by kernel_check_true)

theorem paidImage3 : Star.test grid4.rotate plan pool guard hints bank ⟨3, by decide⟩ = true :=
  RotatedCache.checkedAt cachedBase_ok cachedExtra_ok (by kernel_check_true)

theorem paidImage4 : Star.test grid4.rotate plan pool guard hints bank ⟨4, by decide⟩ = true :=
  RotatedCache.checkedAt cachedBase_ok cachedExtra_ok (by kernel_check_true)

theorem paidImage5 : Star.test grid4.rotate plan pool guard hints bank ⟨5, by decide⟩ = true :=
  RotatedCache.checkedAt cachedBase_ok cachedExtra_ok (by kernel_check_true)

theorem paidImage6 : Star.test grid4.rotate plan pool guard hints bank ⟨6, by decide⟩ = true :=
  RotatedCache.checkedAt cachedBase_ok cachedExtra_ok (by kernel_check_true)

theorem paidImage7 : Star.test grid4.rotate plan pool guard hints bank ⟨7, by decide⟩ = true :=
  RotatedCache.checkedAt cachedBase_ok cachedExtra_ok (by kernel_check_true)

end Levine.ChartWalshPrice.SignedPivot4_566


namespace Levine.ChartWalshPrice.SignedPivot4_566

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidImage8 : Star.test grid4.rotate plan pool guard hints bank ⟨8, by decide⟩ = true :=
  RotatedCache.checkedAt cachedBase_ok cachedExtra_ok (by kernel_check_true)

theorem paidImage11 : Star.test grid4.rotate plan pool guard hints bank ⟨11, by decide⟩ = true :=
  RotatedCache.checkedAt cachedBase_ok cachedExtra_ok (by kernel_check_true)

theorem paidImage12 : Star.test grid4.rotate plan pool guard hints bank ⟨12, by decide⟩ = true :=
  RotatedCache.checkedAt cachedBase_ok cachedExtra_ok (by kernel_check_true)

theorem paidImage15 : Star.test grid4.rotate plan pool guard hints bank ⟨15, by decide⟩ = true :=
  RotatedCache.checkedAt cachedBase_ok cachedExtra_ok (by kernel_check_true)

theorem paidImage16 : Star.test grid4.rotate plan pool guard hints bank ⟨16, by decide⟩ = true :=
  RotatedCache.checkedAt cachedBase_ok cachedExtra_ok (by kernel_check_true)

theorem paidImage17 : Star.test grid4.rotate plan pool guard hints bank ⟨17, by decide⟩ = true :=
  RotatedCache.checkedAt cachedBase_ok cachedExtra_ok (by kernel_check_true)

theorem paidImage18 : Star.test grid4.rotate plan pool guard hints bank ⟨18, by decide⟩ = true :=
  RotatedCache.checkedAt cachedBase_ok cachedExtra_ok (by kernel_check_true)

theorem paidImage19 : Star.test grid4.rotate plan pool guard hints bank ⟨19, by decide⟩ = true :=
  RotatedCache.checkedAt cachedBase_ok cachedExtra_ok (by kernel_check_true)

end Levine.ChartWalshPrice.SignedPivot4_566
