import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_932Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_932

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_932


namespace Levine.ChartWalshPrice.SignedPivot4_932

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 932 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_932


namespace Levine.ChartWalshPrice.SignedPivot4_932

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => readGuide #[0x29000000200000002600000000000000280000001c00000024] (j % 8)

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => readGuide #[0x300000003800000000000000340000002c00000036] (j % 6)

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => match j with
      | 8 => 60
      | 10 => 64
      | 12 => 62
      | _ => 0

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

def addr4 : ℕ → ℕ := fun j => match j with
      | 1 => 68
      | 3 => 72
      | 4 => 76
      | 9 => 80
      | _ => 0

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

def addr5 : ℕ → ℕ := fun j => match j with
      | 1 => 84
      | 4 => 88
      | 7 => 92
      | 9 => 96
      | _ => 0

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => readGuide #[0x74000000700000000000000000000000690000006c0000000000000000000000680000006400000078] (j % 12)

abbrev scheme12 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_25b6b54486d09a97

def addr12 : ℕ → ℕ := fun j => readGuide #[0x9000000000000000000000008c000000000000007f0000008800000084000000800000007c] (j % 10)

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

def addr16 : ℕ → ℕ := fun j => match j with
      | 67 => 4
      | 71 => 5
      | 116 => 1
      | _ => 0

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

abbrev scheme29 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e0dd8b5ee572a8c2

def addr29 : ℕ → ℕ := fun j => match j with
      | 51 => 8
      | _ => 0

abbrev scheme30 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_398f3527509ffb0c

abbrev addr30 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme37 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b322b982bf2eeb1a

def addr37 : ℕ → ℕ := fun j => match j with
      | 35 => 12
      | _ => 0

abbrev scheme42 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e075e54caf3f06ad

def addr42 : ℕ → ℕ := fun j => match j with
      | 7 => 16
      | 35 => 20
      | _ => 0

abbrev scheme43 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f55a2996f543bf1e

def addr43 : ℕ → ℕ := fun j => match j with
      | 23 => 24
      | _ => 0

abbrev scheme51 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_57010ab5a912f4fe

abbrev addr51 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme52 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_9e7e15cce42696a9

abbrev addr52 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme53 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e2857df161637798

abbrev addr53 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme55 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_b22d269109495c83

abbrev addr55 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme56 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e5dc0571836b89b2

abbrev addr56 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme57 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_c8f2169fc2d0ad55

abbrev addr57 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme65 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_ccf3541d7555bf6b

abbrev addr65 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [5, 2, 6, 7], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [5, 1, 6, 7, 2], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [1, 5, 8, 9, 10], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [2, 11, 1, 8, 12], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [1, 11, 9, 12], addr5⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [2, 5, 3, 13, 14], addr8⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [11, 1, 8, 12], addr12⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 5, 1, 6, 2, 7, 8, 9], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [2, 10, 5, 3, 11, 8, 12, 13, 14, 15, 16], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [2, 10, 5, 3, 11, 17, 8, 7, 1, 18, 9, 19, 20, 21, 22], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [2, 10, 3, 9, 13, 20, 23, 24, 7], addr19⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [1, 10, 2, 8, 11, 3, 25, 17, 26], addr21⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [2, 5, 11, 27, 6, 1, 7, 28, 29, 3, 8, 12, 30], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [2, 10, 11, 5, 27, 31, 3, 1, 17, 19, 7], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [2, 5, 27, 1, 6, 11, 24, 32, 15], addr25⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [2, 10, 28, 1, 33, 12, 5, 3, 31, 14, 20, 4], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [10, 28, 33, 3, 5, 25, 1, 27, 4, 34, 35], addr30⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [2, 10, 28, 36, 9, 1, 12, 27, 37, 15, 16, 38], addr37⟩⟩
  | 42 => ⟨8, some ⟨scheme42, [2, 33, 10, 28, 23, 37, 39, 5, 0, 34, 40, 41], addr42⟩⟩
  | 43 => ⟨8, some ⟨scheme43, [2, 12, 1, 38, 28, 10, 9, 35, 24, 42], addr43⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0], addr52⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [0], addr53⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [0], addr55⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [0], addr56⟩⟩
  | 57 => ⟨12, some ⟨scheme57, [0], addr57⟩⟩
  | 65 => ⟨12, some ⟨scheme65, [0], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x950000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 1, 2, 1, 3, 1, 2, 3, 1, 0], [(6, 7), (6, 5), (6, 3), (1, 3), (1, 2)]⟩

end Levine.ChartWalshPrice.SignedPivot4_932


namespace Levine.ChartWalshPrice.SignedPivot4_932

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 932 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_932
