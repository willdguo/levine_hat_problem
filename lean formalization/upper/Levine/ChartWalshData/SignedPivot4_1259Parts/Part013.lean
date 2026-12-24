import Levine.ChartWalshData.SignedPivot4_1259Parts.Cache
import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_1259Parts.Part012

namespace Levine.ChartWalshPrice.SignedPivot4_1259

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 1259 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_1259


namespace Levine.ChartWalshPrice.SignedPivot4_1259

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => readGuide #[0x3002000000000000203e000020320000101600000004] (j % 7)

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => readGuide #[0xc00000000000000000000000000000000000000000000102600001022000000080000001000001002] (j % 11)

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => readGuide #[0x180000101200000000000000140000201e0000200a0000101e] (j % 9)

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

def addr4 : ℕ → ℕ := fun j => readGuide #[0x100a000000000000000000000000000000000000002000000000000000000000202e0000001c0000002800000024] (j % 12)

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

def addr5 : ℕ → ℕ := fun j => readGuide #[0x3400000000000000000000102e00000000000000000000003000001006000000000000002c0000200e0000201200002002] (j % 13)

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => readGuide #[0x201a0000003c00000000000000000000000000000000000000000000203a0000101a000000400000003800000000] (j % 12)

abbrev scheme7 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_73e5f17bd7aae0af

def addr7 : ℕ → ℕ := fun j => readGuide #[0x20160000202200000000000000000000000000002006000000440000004c000000000000100e00000048] (j % 11)

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => readGuide #[0x580000005400000000000000000000000000002036000000500000005c000000000000102a00002026] (j % 11)

abbrev scheme10 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1041d7e6ae7d474a

def addr10 : ℕ → ℕ := fun j => readGuide #[0x6400000068000000000000202a000000600000400200000000] (j % 7)

abbrev scheme12 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_25b6b54486d09a97

def addr12 : ℕ → ℕ := fun j => match j with
      | 2 => 108
      | 10 => 112
      | 12 => 116
      | 15 => 120
      | _ => 0

abbrev scheme14 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_203625f9b8f1155a

def addr14 : ℕ → ℕ := fun j => readGuide #[0x80000000880000007c0000103200000084] (j % 7)

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

def addr16 : ℕ → ℕ := fun j => match j with
      | 49 => 14
      | 114 => 10
      | 117 => 2
      | 250 => 42
      | _ => 0

abbrev scheme17 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a39c90b5ae0b293c

def addr17 : ℕ → ℕ := fun j => match j with
      | 114 => 30
      | 117 => 6
      | _ => 0

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

def addr18 : ℕ → ℕ := fun j => match j with
      | 115 => 38
      | _ => 0

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

def addr19 : ℕ → ℕ := fun j => match j with
      | 90 => 18
      | _ => 0

abbrev scheme20 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e3c33c55f7329820

abbrev addr20 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme21 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0e4c878e0170700a

def addr21 : ℕ → ℕ := fun j => match j with
      | 35 => 22
      | 95 => 26
      | _ => 0

abbrev scheme22 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0ca117e94f8d8a5f

def addr22 : ℕ → ℕ := fun j => match j with
      | 245 => 34
      | _ => 0

abbrev scheme23 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_35e142cadf29a663

abbrev addr23 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme24 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a34a3bf8e3abf0bf

abbrev addr24 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme25 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f407f483a407cf4b

abbrev addr25 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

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

abbrev scheme37 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b322b982bf2eeb1a

abbrev addr37 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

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

abbrev scheme50 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7d424a298d87e5aa

abbrev addr50 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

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

abbrev scheme63 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e21cc90f1cb3b15c

abbrev addr63 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme64 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_dbde4308a1e176d1

abbrev addr64 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme65 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_ccf3541d7555bf6b

abbrev addr65 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [1, 2, 3, 0], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [1, 2, 4, 5], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [1, 2, 6], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [1, 2, 5, 7, 8], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [1, 2, 5], addr5⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [1, 2, 9, 10], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [1, 2, 3], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [1, 2, 3], addr8⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [1, 2, 9, 11, 12, 13], addr10⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [1, 2, 9, 3, 13, 14], addr12⟩⟩
  | 14 => ⟨4, some ⟨scheme14, [1, 2, 8, 9, 3], addr14⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [1, 2, 0, 3, 4, 5], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [1, 2, 0, 3, 6, 7], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [1, 2, 3, 6, 8], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [1, 3, 2, 6, 8], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [1, 3, 2, 6, 9], addr20⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [1, 2, 3, 10, 11], addr21⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [1, 2, 0, 3, 12, 9], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [1, 12, 0, 3, 4, 5], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [1, 12, 3, 11, 13, 7], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [1, 3, 2, 14, 5], addr25⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [1, 2, 0, 3, 14, 15], addr28⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [1, 12, 2, 7, 14], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [1, 12, 14, 16, 8], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [1, 2, 3, 10, 5, 14], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [1, 2, 12, 15], addr32⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [1, 2, 0, 3, 17, 11], addr37⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [1, 12, 2, 14], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [1, 12, 2, 14, 13], addr39⟩⟩
  | 40 => ⟨8, some ⟨scheme40, [1, 2, 10, 5, 7], addr40⟩⟩
  | 41 => ⟨8, some ⟨scheme41, [1, 2, 14, 18, 5], addr41⟩⟩
  | 42 => ⟨8, some ⟨scheme42, [1, 2, 10, 5], addr42⟩⟩
  | 43 => ⟨8, some ⟨scheme43, [1, 2, 12, 19], addr43⟩⟩
  | 50 => ⟨8, some ⟨scheme50, [1, 2, 0, 12, 19, 3], addr50⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0, 1], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [1, 0], addr52⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [1, 0], addr53⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [1, 0], addr54⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [1], addr55⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [1], addr56⟩⟩
  | 57 => ⟨12, some ⟨scheme57, [1], addr57⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [1], addr58⟩⟩
  | 63 => ⟨12, some ⟨scheme63, [1, 0], addr63⟩⟩
  | 64 => ⟨12, some ⟨scheme64, [1, 0], addr64⟩⟩
  | 65 => ⟨12, some ⟨scheme65, [1, 0], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x50030000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[2, 1, 3, 1, 2], [(0, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot4_1259


namespace Levine.ChartWalshPrice.SignedPivot4_1259

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 1259 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_1259


namespace Levine.ChartWalshPrice.SignedPivot4_1259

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

end Levine.ChartWalshPrice.SignedPivot4_1259
