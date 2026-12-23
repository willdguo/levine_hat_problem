import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_490Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_490

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_490


namespace Levine.ChartWalshPrice.SignedPivot4_490

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 490 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_490


namespace Levine.ChartWalshPrice.SignedPivot4_490

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => readGuide #[0x154000000000000014c00000000000001520000013b0000000000000000000001430000013c0000000000000132000000000000012100000165] (j % 15)

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => readGuide #[0x18b0000017a0000018d0000017c000001900000017f0000018f0000017e00000191000001800000018700000176000001a900000198] (j % 14)

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

def addr4 : ℕ → ℕ := fun j => readGuide #[0x1cf0000020e000001fd0000020d000001fc00000200000001ef000001fe000001ed000001dc000001cb000001ba000001e0] (j % 13)

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

def addr16 : ℕ → ℕ := fun j => match j with
      | 31 => 17
      | 225 => 1
      | 241 => 18
      | _ => 0

abbrev scheme17 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a39c90b5ae0b293c

def addr17 : ℕ → ℕ := fun j => readGuide #[0x2400000022000000000000000000000088000000000000000000000066000000000000007900000000000000000000000000000000000000440000003300000000000000000000000000000000000000000000007700000000000000000000008a000000680000000000000000000000000000005700000055] (j % 31)

abbrev scheme20 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e3c33c55f7329820

def addr20 : ℕ → ℕ := fun j => readGuide #[0xaf0000000000000099000000cf000000ee00000000000000dd00000000000000ae00000000000000ad0000000000000000000000d1000000f3000000000000009e00000000000000e2000000cc000000bb00000000000000aa000000000000000000000000000000e100000000000000e0000000d0000000c00000000000000000] (j % 34)

abbrev scheme29 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e0dd8b5ee572a8c2

def addr29 : ℕ → ℕ := fun j => readGuide #[0x116000000000000011a00000000000000000000000000000000000000000000010a0000000000000000000000000000010600000000000000000000000000000105000000000000010900000000000000000000011f000000000000000000000000000000000000011e000000000000011d00000000000000000000011c0000000000000000000000000000000000000000000000000000010e0000011900000108000000000000010d000000000000010c00000110000000ff000000000000010b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000011800000107000000000000000000000000000000000000000000000000000001140000010300000000000000000000011b00000000000000000000000000000117000000000000000000000000] (j % 92)

abbrev scheme51 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_57010ab5a912f4fe

abbrev addr51 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme53 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e2857df161637798

abbrev addr53 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme60 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_92a0b87bc05db073

abbrev addr60 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [0, 1], addr1⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [0], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [1, 0], addr4⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 1, 2, 3, 4, 5], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [0, 1, 6, 7, 8, 9, 10, 11], addr17⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [0, 12, 5, 13, 14, 15], addr20⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [0, 6, 12, 16, 17, 18, 8, 19], addr29⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0], addr51⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [0], addr53⟩⟩
  | 60 => ⟨12, some ⟨scheme60, [0], addr60⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x2100000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0], [(1, 0), (0, 1), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot4_490


namespace Levine.ChartWalshPrice.SignedPivot4_490

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 490 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_490
