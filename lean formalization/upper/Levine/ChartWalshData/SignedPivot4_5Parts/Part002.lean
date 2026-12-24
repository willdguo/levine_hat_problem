import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_5Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_5

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 5) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_5


namespace Levine.ChartWalshPrice.SignedPivot4_5

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_5


namespace Levine.ChartWalshPrice.SignedPivot4_5

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 5 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_5


namespace Levine.ChartWalshPrice.SignedPivot4_5

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => readGuide #[0xd0000000c00000000000000000000000800000009000000020000000600000001000000000000000e] (j % 12)

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => readGuide #[0x2a00000000000000240000001e000000160000001800000012000000340000000000000030] (j % 10)

abbrev scheme9 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0abb1d4c1a504c20

def addr9 : ℕ → ℕ := fun j => readGuide #[0x600000005a000000000000005500000054000000000000004e0000004900000048000000420000003c000000370000003600000061] (j % 14)

abbrev scheme15 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_6ca3909b360bd5cb

def addr15 : ℕ → ℕ := fun j => readGuide #[0x7e0000007d00000000000000790000007800000000000000720000006d0000006c0000006b0000000000000067000000660000007f] (j % 14)

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme23 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_35e142cadf29a663

abbrev addr23 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme25 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f407f483a407cf4b

abbrev addr25 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme44 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_65c90a218861fe5f

abbrev addr44 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme45 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a7aa897fa89a2339

abbrev addr45 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme51 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_57010ab5a912f4fe

abbrev addr51 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme52 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_9e7e15cce42696a9

abbrev addr52 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme59 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_ea831c778923dd1d

abbrev addr59 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme60 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_92a0b87bc05db073

abbrev addr60 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [0, 4, 5, 6, 7], addr1⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [7, 2], addr3⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [0, 8], addr9⟩⟩
  | 15 => ⟨4, some ⟨scheme15, [8, 3, 9], addr15⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 4, 5, 6], addr16⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0, 5, 6, 4], addr19⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [5, 0, 6, 4], addr23⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [0, 4, 5, 6], addr25⟩⟩
  | 44 => ⟨8, some ⟨scheme44, [5, 0, 6, 4, 1], addr44⟩⟩
  | 45 => ⟨8, some ⟨scheme45, [5, 0, 6, 4, 1], addr45⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [4, 0], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0, 4], addr52⟩⟩
  | 59 => ⟨12, some ⟨scheme59, [0, 4, 1], addr59⟩⟩
  | 60 => ⟨12, some ⟨scheme60, [0, 4, 1], addr60⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x850000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[1, 0], [(6, 5), (6, 4), (5, 6), (5, 4), (6, 5), (4, 6), (6, 4), (2, 1), (2, 0), (1, 2), (2, 1), (0, 1), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot4_5
