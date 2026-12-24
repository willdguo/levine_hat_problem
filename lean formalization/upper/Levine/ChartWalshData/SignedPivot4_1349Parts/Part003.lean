import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_1349Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_1349

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_1349


namespace Levine.ChartWalshPrice.SignedPivot4_1349

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 1349 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_1349


namespace Levine.ChartWalshPrice.SignedPivot4_1349

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => match j with
      | 5 => 1
      | 15 => 2
      | _ => 0

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => readGuide #[0x8000000000000000700000006000000000000000000000005000000040000000300000009] (j % 12)

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => match j with
      | 3 => 10
      | 9 => 11
      | 15 => 12
      | _ => 0

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

def addr4 : ℕ → ℕ := fun j => readGuide #[0x120000001100000000000000000000000000000000000000000000000000000010000000000000000f0000000e0000000d00000013] (j % 14)

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

def addr5 : ℕ → ℕ := fun j => match j with
      | 1 => 20
      | 6 => 21
      | 10 => 22
      | 11 => 23
      | _ => 0

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => readGuide #[0x1c0000001b0000001900000000000000180000001a] (j % 6)

abbrev scheme9 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0abb1d4c1a504c20

def addr9 : ℕ → ℕ := fun j => readGuide #[0x1f000000000000001e0000001d0000002100000020] (j % 6)

abbrev scheme10 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1041d7e6ae7d474a

def addr10 : ℕ → ℕ := fun j => readGuide #[0x2600000025000000000000000000000024000000000000000000000023000000000000002200000027] (j % 11)

abbrev scheme11 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_8405f811101fee93

def addr11 : ℕ → ℕ := fun j => readGuide #[0x2c00000000000000000000002b00000000000000000000000000000000000000000000002a00000029000000280000002d] (j % 13)

abbrev scheme12 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_25b6b54486d09a97

def addr12 : ℕ → ℕ := fun j => match j with
      | 3 => 46
      | 5 => 47
      | _ => 0

abbrev scheme13 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_f136ed4dba154a55

def addr13 : ℕ → ℕ := fun j => readGuide #[0x3300000032000000310000000000000035000000000000003000000034] (j % 9)

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme17 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a39c90b5ae0b293c

abbrev addr17 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

abbrev addr18 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme21 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0e4c878e0170700a

abbrev addr21 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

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

abbrev addr31 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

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

abbrev addr37 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme42 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e075e54caf3f06ad

abbrev addr42 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme43 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f55a2996f543bf1e

abbrev addr43 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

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
  | 1 => ⟨4, some ⟨scheme1, [0, 2, 3, 4, 5], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [0, 4, 1], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [0, 4, 3, 5], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [0, 4, 5], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [0, 4, 2, 6, 7], addr5⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [0, 2, 4, 5], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [0, 4, 2, 8, 9], addr9⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [0, 2, 8], addr10⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [0, 4, 2, 8], addr11⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [0, 4, 2, 10, 11], addr12⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [0, 2, 5, 12], addr13⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 2, 1, 3], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [0, 2, 3], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [0, 2, 1, 3, 4], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0, 2, 3], addr19⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [0, 2, 1, 3], addr21⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [0, 2, 3], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [0, 2, 1, 3], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [0, 2, 3], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [0, 2, 3], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [0, 2, 1, 5, 6, 7], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [0, 2, 3], addr28⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [0, 2, 7], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [0, 2, 8], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [0, 2, 4, 7], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [0, 2, 8], addr32⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [0, 2, 3], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [0, 2, 9], addr34⟩⟩
  | 35 => ⟨8, some ⟨scheme35, [0, 2, 3], addr35⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [0, 9, 2, 7], addr36⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [0, 2, 8], addr37⟩⟩
  | 42 => ⟨8, some ⟨scheme42, [0, 2, 1, 8], addr42⟩⟩
  | 43 => ⟨8, some ⟨scheme43, [0, 2, 8], addr43⟩⟩
  | 49 => ⟨8, some ⟨scheme49, [0, 2, 1, 10], addr49⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0, 1], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0, 1], addr52⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [0], addr53⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [0], addr54⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [0, 1], addr55⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [0, 1], addr56⟩⟩
  | 57 => ⟨12, some ⟨scheme57, [0], addr57⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [0], addr58⟩⟩
  | 61 => ⟨12, some ⟨scheme61, [0, 1], addr61⟩⟩
  | 62 => ⟨12, some ⟨scheme62, [0, 1], addr62⟩⟩
  | 65 => ⟨12, some ⟨scheme65, [0, 1], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x370000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 1, 3, 1, 0], [(1, 2)]⟩

end Levine.ChartWalshPrice.SignedPivot4_1349


namespace Levine.ChartWalshPrice.SignedPivot4_1349

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 1349 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_1349
