import Levine.ChartWalshData.SignedPivot4_4233Parts.Cache
import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_4233Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot4_4233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 4233 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_4233


namespace Levine.ChartWalshPrice.SignedPivot4_4233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

abbrev addr1 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

abbrev addr2 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => match j with
      | 2 => 8202
      | _ => 0

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

abbrev addr4 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

abbrev addr5 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => match j with
      | 14 => 8206
      | _ => 0

abbrev scheme7 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_73e5f17bd7aae0af

abbrev addr7 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

abbrev addr8 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme9 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0abb1d4c1a504c20

abbrev addr9 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme10 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1041d7e6ae7d474a

abbrev addr10 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme11 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_8405f811101fee93

def addr11 : ℕ → ℕ := fun j => match j with
      | 6 => 8194
      | _ => 0

abbrev scheme12 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_25b6b54486d09a97

abbrev addr12 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme13 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_f136ed4dba154a55

def addr13 : ℕ → ℕ := fun j => match j with
      | 14 => 8198
      | _ => 0

abbrev scheme14 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_203625f9b8f1155a

abbrev addr14 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme15 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_6ca3909b360bd5cb

abbrev addr15 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme17 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a39c90b5ae0b293c

abbrev addr17 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

abbrev addr18 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme20 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e3c33c55f7329820

abbrev addr20 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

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

abbrev addr29 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme30 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_398f3527509ffb0c

abbrev addr30 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme31 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_868b66ce4c3315e2

def addr31 : ℕ → ℕ := fun j => match j with
      | 211 => 2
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

abbrev addr36 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme37 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b322b982bf2eeb1a

def addr37 : ℕ → ℕ := fun j => match j with
      | 237 => 6
      | _ => 0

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
      | 63 => 4098
      | _ => 0

abbrev scheme49 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_59339bc3a06abb6f

abbrev addr49 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme50 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7d424a298d87e5aa

abbrev addr50 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [0, 9, 10, 11, 12], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [1, 9, 2, 13, 14, 15], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [2, 13, 9, 16], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [13, 1, 2, 9, 0, 12], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [9, 0, 16, 17, 18, 19], addr5⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [2, 9, 10, 13, 12, 20], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [0, 9, 20, 4, 13], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [9, 0, 13, 21], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [0, 20, 16, 9], addr9⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [2, 9, 22], addr10⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [1, 14, 0, 16, 23], addr11⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [9, 0, 2, 17, 23, 16, 22], addr12⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [2, 13, 14, 16], addr13⟩⟩
  | 14 => ⟨4, some ⟨scheme14, [9, 0, 13, 21, 1, 2], addr14⟩⟩
  | 15 => ⟨4, some ⟨scheme15, [9, 1, 24, 0, 2, 14, 17], addr15⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 9, 10, 1, 11], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [0, 9, 2, 12, 11], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [1, 9, 13, 14], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0, 9, 2, 15], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [1, 9, 13, 2, 15], addr20⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [0, 13, 2, 16, 15], addr21⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [0, 9, 1, 15], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [1, 9, 0, 13, 11], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [1, 9, 17, 12, 10], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [1, 17, 13], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [1, 2, 9], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [1, 17, 18, 2], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [1, 17, 13, 0], addr28⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [0, 2, 3, 10, 19, 13, 16, 4, 20, 21], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [0, 9, 5, 13, 12, 4, 22], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [0, 9, 5, 13, 3, 17, 10, 6], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [2, 0, 13, 17, 23, 4, 21, 15, 7, 24], addr32⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [0, 9, 2, 15, 13], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [1, 19, 9], addr34⟩⟩
  | 35 => ⟨8, some ⟨scheme35, [0, 13, 1, 21, 9], addr35⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [1, 9, 17], addr36⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [0, 9, 5, 19, 25, 1, 11, 26], addr37⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [1, 17, 2, 0, 23], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [1, 9, 0, 21, 11], addr39⟩⟩
  | 40 => ⟨8, some ⟨scheme40, [1, 9, 0, 27], addr40⟩⟩
  | 41 => ⟨8, some ⟨scheme41, [1, 0, 17, 2], addr41⟩⟩
  | 42 => ⟨8, some ⟨scheme42, [2, 3, 23, 17, 9, 28, 13, 10, 29], addr42⟩⟩
  | 43 => ⟨8, some ⟨scheme43, [1, 9, 2], addr43⟩⟩
  | 44 => ⟨8, some ⟨scheme44, [1, 9, 0, 21, 20], addr44⟩⟩
  | 45 => ⟨8, some ⟨scheme45, [1, 17, 9, 30], addr45⟩⟩
  | 46 => ⟨8, some ⟨scheme46, [0, 9, 1, 2, 23, 25], addr46⟩⟩
  | 47 => ⟨8, some ⟨scheme47, [1, 0, 2, 5], addr47⟩⟩
  | 48 => ⟨8, some ⟨scheme48, [0, 17, 3, 29, 31, 13, 4, 1, 8], addr48⟩⟩
  | 49 => ⟨8, some ⟨scheme49, [1, 17, 0, 9], addr49⟩⟩
  | 50 => ⟨8, some ⟨scheme50, [1, 9, 0, 11, 27], addr50⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x9]

end Levine.ChartWalshPrice.SignedPivot4_4233


namespace Levine.ChartWalshPrice.SignedPivot4_4233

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

end Levine.ChartWalshPrice.SignedPivot4_4233


namespace Levine.ChartWalshPrice.SignedPivot4_4233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidImage8 : Star.test grid4.rotate plan pool guard hints bank ⟨8, by decide⟩ = true :=
  RotatedCache.checkedAt cachedBase_ok cachedExtra_ok (by kernel_check_true)

theorem paidImage9 : Star.test grid4.rotate plan pool guard hints bank ⟨9, by decide⟩ = true :=
  RotatedCache.checkedAt cachedBase_ok cachedExtra_ok (by kernel_check_true)

theorem paidImage10 : Star.test grid4.rotate plan pool guard hints bank ⟨10, by decide⟩ = true :=
  RotatedCache.checkedAt cachedBase_ok cachedExtra_ok (by kernel_check_true)

theorem paidImage11 : Star.test grid4.rotate plan pool guard hints bank ⟨11, by decide⟩ = true :=
  RotatedCache.checkedAt cachedBase_ok cachedExtra_ok (by kernel_check_true)

theorem paidImage12 : Star.test grid4.rotate plan pool guard hints bank ⟨12, by decide⟩ = true :=
  RotatedCache.checkedAt cachedBase_ok cachedExtra_ok (by kernel_check_true)

theorem paidImage13 : Star.test grid4.rotate plan pool guard hints bank ⟨13, by decide⟩ = true :=
  RotatedCache.checkedAt cachedBase_ok cachedExtra_ok (by kernel_check_true)

theorem paidImage14 : Star.test grid4.rotate plan pool guard hints bank ⟨14, by decide⟩ = true :=
  RotatedCache.checkedAt cachedBase_ok cachedExtra_ok (by kernel_check_true)

theorem paidImage15 : Star.test grid4.rotate plan pool guard hints bank ⟨15, by decide⟩ = true :=
  RotatedCache.checkedAt cachedBase_ok cachedExtra_ok (by kernel_check_true)

end Levine.ChartWalshPrice.SignedPivot4_4233
