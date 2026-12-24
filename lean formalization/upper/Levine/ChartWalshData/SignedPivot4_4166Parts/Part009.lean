import Levine.ChartWalshData.SignedPivot4_4166Parts.Cache
import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_4166Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot4_4166

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 4166 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_4166


namespace Levine.ChartWalshPrice.SignedPivot4_4166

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

abbrev addr3 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

abbrev addr4 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

abbrev addr5 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

abbrev addr6 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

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
      | 13 => 4
      | 14 => 8
      | _ => 0

abbrev scheme12 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_25b6b54486d09a97

abbrev addr12 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme13 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_f136ed4dba154a55

def addr13 : ℕ → ℕ := fun j => match j with
      | 9 => 12
      | 10 => 16
      | _ => 0

abbrev scheme14 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_203625f9b8f1155a

def addr14 : ℕ → ℕ := fun j => match j with
      | 10 => 8194
      | 12 => 20
      | _ => 0

abbrev scheme15 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_6ca3909b360bd5cb

abbrev addr15 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme17 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a39c90b5ae0b293c

abbrev addr17 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

abbrev addr18 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

def addr19 : ℕ → ℕ := fun j => match j with
      | 227 => 14
      | _ => 0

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

def addr28 : ℕ → ℕ := fun j => match j with
      | 49 => 4106
      | 50 => 4098
      | 253 => 6
      | _ => 0

abbrev scheme29 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e0dd8b5ee572a8c2

abbrev addr29 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme30 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_398f3527509ffb0c

abbrev addr30 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme31 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_868b66ce4c3315e2

abbrev addr31 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme32 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_31d0a63780a3ccca

def addr32 : ℕ → ℕ := fun j => match j with
      | 43 => 10
      | _ => 0

abbrev scheme33 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_883b64c796d9f3ec

abbrev addr33 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme34 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_637570acdb055283

abbrev addr34 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme35 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_881dbb44acb94192

abbrev addr35 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme36 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b253186a028ec7ff

def addr36 : ℕ → ℕ := fun j => match j with
      | 45 => 18
      | 47 => 22
      | _ => 0

abbrev scheme37 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b322b982bf2eeb1a

abbrev addr37 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme38 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_ff904a991bca8209

def addr38 : ℕ → ℕ := fun j => match j with
      | 59 => 4102
      | _ => 0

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

abbrev addr48 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme49 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_59339bc3a06abb6f

def addr49 : ℕ → ℕ := fun j => match j with
      | 211 => 2
      | _ => 0

abbrev scheme50 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7d424a298d87e5aa

def addr50 : ℕ → ℕ := fun j => match j with
      | 61 => 26
      | _ => 0

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [0, 9, 1, 10, 11], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [0, 9, 1, 12, 13, 14, 15], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [0, 9, 16], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [0, 9, 3, 13, 17], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [0, 17, 13, 2, 18], addr5⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [0, 9, 18, 17, 16], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [0, 9, 1, 17, 13, 19], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [0, 17, 13, 9, 20], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [0, 9, 21], addr9⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [1, 17, 9], addr10⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [0, 17, 1], addr11⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [0, 17, 1, 20, 9, 15, 22, 23], addr12⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [0, 17, 13], addr13⟩⟩
  | 14 => ⟨4, some ⟨scheme14, [17, 0, 18, 21, 19], addr14⟩⟩
  | 15 => ⟨4, some ⟨scheme15, [0, 9, 24, 21], addr15⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 9, 1], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [0, 9, 1, 2, 10], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [0, 9, 2, 11], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0, 9, 12, 13], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [0, 9, 14, 2, 15], addr20⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [0, 9, 2, 14, 1, 10], addr21⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [0, 9, 12, 1, 15], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [1, 9, 0], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [0, 9, 1, 15], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [0, 9, 3, 16], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [0, 1, 2, 17, 18], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [1, 9, 2, 19], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [0, 9, 2, 4, 20, 21, 22, 15], addr28⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [0, 1, 9, 5, 13, 6, 7], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [1, 9, 2, 23, 0], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [0, 9, 7, 23, 24, 25, 10, 8, 26], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [0, 1, 18, 9, 27, 28], addr32⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [0, 20, 2, 9, 1], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [1, 9, 13, 0, 18], addr34⟩⟩
  | 35 => ⟨8, some ⟨scheme35, [0, 9, 14, 2, 3], addr35⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [0, 1, 13, 20, 2], addr36⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [0, 1, 20, 9, 2], addr37⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [0, 1, 13, 10, 9, 29], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [1, 9, 27, 30, 3], addr39⟩⟩
  | 40 => ⟨8, some ⟨scheme40, [0, 3, 24, 20, 14, 31], addr40⟩⟩
  | 41 => ⟨8, some ⟨scheme41, [0, 1, 9, 2, 18], addr41⟩⟩
  | 42 => ⟨8, some ⟨scheme42, [0, 1, 13, 18, 5, 32], addr42⟩⟩
  | 43 => ⟨8, some ⟨scheme43, [0, 9, 1, 13, 15], addr43⟩⟩
  | 44 => ⟨8, some ⟨scheme44, [0, 17, 14, 13], addr44⟩⟩
  | 45 => ⟨8, some ⟨scheme45, [1, 9, 13, 0, 18], addr45⟩⟩
  | 46 => ⟨8, some ⟨scheme46, [0, 9, 2, 29], addr46⟩⟩
  | 47 => ⟨8, some ⟨scheme47, [0, 2, 1, 8, 33], addr47⟩⟩
  | 48 => ⟨8, some ⟨scheme48, [0, 20, 7, 9, 1], addr48⟩⟩
  | 49 => ⟨8, some ⟨scheme49, [0, 9, 2], addr49⟩⟩
  | 50 => ⟨8, some ⟨scheme50, [0, 2, 9, 11, 1], addr50⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x190000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

end Levine.ChartWalshPrice.SignedPivot4_4166


namespace Levine.ChartWalshPrice.SignedPivot4_4166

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

end Levine.ChartWalshPrice.SignedPivot4_4166


namespace Levine.ChartWalshPrice.SignedPivot4_4166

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

end Levine.ChartWalshPrice.SignedPivot4_4166
