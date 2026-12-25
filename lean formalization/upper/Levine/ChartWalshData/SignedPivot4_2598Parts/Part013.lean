import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_2598Parts.Part012

namespace Levine.ChartWalshPrice.SignedPivot4_2598

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 2598) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_2598


namespace Levine.ChartWalshPrice.SignedPivot4_2598

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_2598


namespace Levine.ChartWalshPrice.SignedPivot4_2598

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 2598 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_2598


namespace Levine.ChartWalshPrice.SignedPivot4_2598

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => match j with
      | 4 => 40
      | 7 => 16468
      | _ => 0

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => readGuide #[0x6004000040440000400d0000400c00000030] (j % 6)

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

abbrev addr3 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

def addr4 : ℕ → ℕ := fun j => readGuide #[0x801c00004024000000400000405c000000000000000000000038] (j % 8)

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

def addr5 : ℕ → ℕ := fun j => match j with
      | 4 => 72
      | 10 => 32788
      | 15 => 16460
      | _ => 0

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => match j with
      | 4 => 80
      | 11 => 16404
      | 12 => 24588
      | _ => 0

abbrev scheme9 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0abb1d4c1a504c20

abbrev addr9 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme10 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1041d7e6ae7d474a

def addr10 : ℕ → ℕ := fun j => readGuide #[0x600000403400008004000000000000403c00000058] (j % 7)

abbrev scheme11 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_8405f811101fee93

def addr11 : ℕ → ℕ := fun j => match j with
      | 3 => 16412
      | 12 => 104
      | _ => 0

abbrev scheme12 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_25b6b54486d09a97

def addr12 : ℕ → ℕ := fun j => readGuide #[0x400400000000000000700000800c000000780000402c00000000] (j % 10)

abbrev scheme13 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_f136ed4dba154a55

def addr13 : ℕ → ℕ := fun j => readGuide #[0x80240000008800000000000060140000802c00000080] (j % 8)

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme17 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a39c90b5ae0b293c

abbrev addr17 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

def addr18 : ℕ → ℕ := fun j => match j with
      | 111 => 20
      | 175 => 21
      | 209 => 1
      | _ => 0

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

def addr19 : ℕ → ℕ := fun j => match j with
      | 195 => 8
      | 243 => 16
      | _ => 0

abbrev scheme21 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0e4c878e0170700a

def addr21 : ℕ → ℕ := fun j => match j with
      | 207 => 24
      | _ => 0

abbrev scheme23 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_35e142cadf29a663

abbrev addr23 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme24 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a34a3bf8e3abf0bf

def addr24 : ℕ → ℕ := fun j => match j with
      | 207 => 44
      | _ => 0

abbrev scheme25 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f407f483a407cf4b

abbrev addr25 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme26 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_74ab85ec4769ea72

abbrev addr26 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme27 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a128111b2dc637fd

abbrev addr27 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme28 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f24af0217d1636eb

abbrev addr28 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme29 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e0dd8b5ee572a8c2

def addr29 : ℕ → ℕ := fun j => match j with
      | 157 => 32
      | _ => 0

abbrev scheme30 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_398f3527509ffb0c

def addr30 : ℕ → ℕ := fun j => match j with
      | 186 => 8212
      | _ => 0

abbrev scheme31 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_868b66ce4c3315e2

def addr31 : ℕ → ℕ := fun j => match j with
      | 53 => 8204
      | _ => 0

abbrev scheme32 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_31d0a63780a3ccca

abbrev addr32 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme33 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_883b64c796d9f3ec

abbrev addr33 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme34 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_637570acdb055283

def addr34 : ℕ → ℕ := fun j => match j with
      | 35 => 28
      | 45 => 4
      | 186 => 8196
      | _ => 0

abbrev scheme35 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_881dbb44acb94192

def addr35 : ℕ → ℕ := fun j => match j with
      | 249 => 8220
      | _ => 0

abbrev scheme36 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b253186a028ec7ff

def addr36 : ℕ → ℕ := fun j => match j with
      | 35 => 52
      | 37 => 68
      | _ => 0

abbrev scheme37 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b322b982bf2eeb1a

def addr37 : ℕ → ℕ := fun j => match j with
      | 23 => 60
      | _ => 0

abbrev scheme42 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e075e54caf3f06ad

def addr42 : ℕ → ℕ := fun j => match j with
      | 31 => 12
      | 223 => 13
      | _ => 0

abbrev scheme43 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f55a2996f543bf1e

abbrev addr43 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme49 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_59339bc3a06abb6f

def addr49 : ℕ → ℕ := fun j => match j with
      | 31 => 8228
      | 175 => 76
      | 211 => 36
      | 223 => 8229
      | _ => 0

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [18, 9, 11, 19, 20], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [18, 0, 20, 19], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [3, 18, 20, 11, 19], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [18, 20, 8, 4, 19], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [18, 12, 20, 11, 19], addr5⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [18, 8, 21, 20, 22], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [18, 2, 11, 20, 21, 23], addr9⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [18, 21, 8, 20, 22], addr10⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [11, 18, 23, 20, 21], addr11⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [18, 0, 21, 22], addr12⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [18, 11, 24, 21], addr13⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 18, 1, 19, 20, 21, 2, 3, 22], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [0, 18, 4, 23, 20, 5, 6, 24, 7, 25], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [0, 4, 18, 2, 3, 23, 8], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [4, 18, 0, 26, 23, 27, 1], addr19⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [0, 24, 1, 18, 28, 2, 4, 23, 29], addr21⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [0, 18, 23, 2, 28, 24, 26, 9, 3, 1, 10], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [0, 18, 24, 28, 4, 30, 1, 31], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [0, 18, 1, 20, 23, 4, 32, 33, 2, 29, 11], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [0, 18, 3, 26, 11, 28, 23, 34], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [0, 18, 23, 26, 28, 2, 11, 4], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [0, 18, 32, 11, 30, 4, 33, 35, 1], addr28⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [0, 18, 4, 26, 36, 28, 37], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [4, 18, 24, 0, 30, 11, 31, 23, 28, 12], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [4, 18, 0, 36, 26, 2, 23, 1, 24, 38], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [0, 26, 11, 30, 28, 23, 13, 32], addr32⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [0, 18, 28, 26, 23, 14, 15, 39], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [0, 18, 4, 28, 23, 26, 2, 11], addr34⟩⟩
  | 35 => ⟨8, some ⟨scheme35, [0, 18, 14, 26, 23, 20, 2, 35, 25, 16, 40], addr35⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [4, 18, 0, 26, 23, 11, 25, 17, 41], addr36⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [0, 24, 18, 1, 2, 36, 25, 4, 29, 40], addr37⟩⟩
  | 42 => ⟨8, some ⟨scheme42, [0, 18, 24, 36, 30, 1, 6, 40, 2, 42], addr42⟩⟩
  | 43 => ⟨8, some ⟨scheme43, [4, 18, 26, 3, 34, 32, 27, 2, 0, 25, 43, 44], addr43⟩⟩
  | 49 => ⟨8, some ⟨scheme49, [0, 24, 18, 26, 4, 14, 45], addr49⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0xa0050000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 1, 3, 1, 0], [(5, 4), (4, 5), (5, 4), (1, 2)]⟩

end Levine.ChartWalshPrice.SignedPivot4_2598
