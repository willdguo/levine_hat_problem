import Levine.ChartWalshData.SignedPivot4_4650Parts.Cache
import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_4650Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot4_4650

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 4650 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_4650


namespace Levine.ChartWalshPrice.SignedPivot4_4650

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => match j with
      | 8 => 8260
      | 10 => 40
      | 13 => 48
      | _ => 0

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => readGuide #[0x50000000480000202400000000000000000000000000000000000000000000004000000038000040040000400c] (j % 12)

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => match j with
      | 3 => 8204
      | 11 => 24588
      | _ => 0

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

def addr4 : ℕ → ℕ := fun j => match j with
      | 1 => 16404
      | 3 => 88
      | 9 => 8252
      | 10 => 96
      | _ => 0

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => match j with
      | 2 => 8244
      | 5 => 104
      | 8 => 112
      | 10 => 8245
      | _ => 0

abbrev scheme7 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_73e5f17bd7aae0af

def addr7 : ℕ → ℕ := fun j => match j with
      | 5 => 120
      | 8 => 8212
      | 10 => 128
      | _ => 0

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => match j with
      | 2 => 8196
      | 10 => 8197
      | 13 => 136
      | _ => 0

abbrev scheme11 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_8405f811101fee93

def addr11 : ℕ → ℕ := fun j => match j with
      | 1 => 144
      | 3 => 8220
      | 11 => 24580
      | _ => 0

abbrev scheme14 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_203625f9b8f1155a

def addr14 : ℕ → ℕ := fun j => match j with
      | 2 => 8236
      | 10 => 8237
      | _ => 0

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme17 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a39c90b5ae0b293c

abbrev addr17 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

def addr18 : ℕ → ℕ := fun j => match j with
      | 60 => 4
      | 188 => 124
      | 243 => 8
      | _ => 0

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme20 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e3c33c55f7329820

abbrev addr20 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme21 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0e4c878e0170700a

abbrev addr21 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme22 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0ca117e94f8d8a5f

def addr22 : ℕ → ℕ := fun j => match j with
      | 60 => 12
      | 188 => 20
      | _ => 0

abbrev scheme23 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_35e142cadf29a663

def addr23 : ℕ → ℕ := fun j => match j with
      | 60 => 76
      | 188 => 84
      | _ => 0

abbrev scheme24 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a34a3bf8e3abf0bf

def addr24 : ℕ → ℕ := fun j => readGuide #[0x5c0000005d00000084000000000000001000000085] (j % 7)

abbrev scheme26 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_74ab85ec4769ea72

def addr26 : ℕ → ℕ := fun j => match j with
      | 219 => 28
      | _ => 0

abbrev scheme27 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a128111b2dc637fd

def addr27 : ℕ → ℕ := fun j => match j with
      | 249 => 36
      | _ => 0

abbrev scheme28 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f24af0217d1636eb

abbrev addr28 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme29 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e0dd8b5ee572a8c2

abbrev addr29 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme32 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_31d0a63780a3ccca

abbrev addr32 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme36 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b253186a028ec7ff

abbrev addr36 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme37 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b322b982bf2eeb1a

abbrev addr37 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme38 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_ff904a991bca8209

def addr38 : ℕ → ℕ := fun j => readGuide #[0x6d000000000000008c000000000000006c00000000000000650000002c00000064] (j % 10)

abbrev scheme39 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_dde25466afecee27

def addr39 : ℕ → ℕ := fun j => match j with
      | 191 => 52
      | 251 => 60
      | _ => 0

abbrev scheme40 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_139f402765a2ec50

def addr40 : ℕ → ℕ := fun j => match j with
      | 55 => 24
      | 191 => 32
      | _ => 0

abbrev scheme41 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_eb14a9ed75c0252c

abbrev addr41 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme50 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7d424a298d87e5aa

def addr50 : ℕ → ℕ := fun j => match j with
      | 60 => 116
      | 79 => 68
      | 251 => 117
      | _ => 0

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [16, 4, 17, 18, 19, 20], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [16, 21, 2], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [6, 16, 21, 22], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [16, 3, 21, 23, 24], addr4⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [16, 25, 2, 18, 26], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [16, 15, 18, 20, 27], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [16, 1, 25, 18], addr8⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [16, 11, 21, 28], addr11⟩⟩
  | 14 => ⟨4, some ⟨scheme14, [16, 4, 25, 18, 19, 26], addr14⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 16, 1, 17, 2, 18, 19, 3, 4, 20, 21], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [3, 16, 0, 17, 19, 5, 22, 23], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [0, 16, 2, 17, 3, 6, 18, 7, 1, 23, 8, 24, 25, 26], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [23, 6, 17, 3, 8], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [0, 16, 3, 17, 23, 22], addr20⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [16, 4, 17, 2, 18, 8, 1, 27], addr21⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [3, 23, 17, 9, 22, 8, 28, 29], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [5, 16, 0, 17, 9, 8, 30, 2, 1, 29], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [5, 16, 6, 17, 23, 22, 31, 3, 10, 0], addr24⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [16, 17, 11, 1, 6], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [0, 16, 11, 17, 2, 18, 12, 30], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [3, 16, 17, 11, 32, 9, 1, 22, 13, 33], addr28⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [0, 16, 5, 17, 34, 3, 35, 8], addr29⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [0, 16, 11, 23, 17, 2, 30], addr32⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [11, 16, 17, 23, 1, 14, 2], addr36⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [0, 16, 3, 17, 5, 23, 32, 36, 19], addr37⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [3, 16, 0, 8, 37, 22, 20, 5, 11, 23], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [0, 16, 11, 17, 13, 30, 27], addr39⟩⟩
  | 40 => ⟨8, some ⟨scheme40, [0, 16, 3, 17, 24, 22, 8, 36, 28, 33], addr40⟩⟩
  | 41 => ⟨8, some ⟨scheme41, [3, 16, 17, 13, 11, 38, 39], addr41⟩⟩
  | 50 => ⟨8, some ⟨scheme50, [3, 0, 17, 9, 27, 8, 4, 23, 22, 15, 40], addr50⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x10]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 0, 1], [(7, 5), (7, 0), (6, 4), (6, 2), (6, 1), (3, 2), (3, 1), (3, 0), (2, 0), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot4_4650


namespace Levine.ChartWalshPrice.SignedPivot4_4650

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 4650 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_4650


namespace Levine.ChartWalshPrice.SignedPivot4_4650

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

theorem paidImage6 : Star.test grid4.rotate plan pool guard hints bank ⟨6, by decide⟩ = true :=
  RotatedCache.checkedAt cachedBase_ok cachedExtra_ok (by kernel_check_true)

theorem paidImage7 : Star.test grid4.rotate plan pool guard hints bank ⟨7, by decide⟩ = true :=
  RotatedCache.checkedAt cachedBase_ok cachedExtra_ok (by kernel_check_true)

theorem paidImage8 : Star.test grid4.rotate plan pool guard hints bank ⟨8, by decide⟩ = true :=
  RotatedCache.checkedAt cachedBase_ok cachedExtra_ok (by kernel_check_true)

end Levine.ChartWalshPrice.SignedPivot4_4650
