import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_492Parts.Part010

namespace Levine.ChartWalshPrice.SignedPivot4_492

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 492) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_492


namespace Levine.ChartWalshPrice.SignedPivot4_492

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_492


namespace Levine.ChartWalshPrice.SignedPivot4_492

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 492 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_492


namespace Levine.ChartWalshPrice.SignedPivot4_492

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => readGuide #[0x42000000000000004050000000000000400000003e000000000000000000000000000008075000100150000807000010010000080b000000440] (j % 15)

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => readGuide #[0x4670000000000000466000004e0000004c0000004a00000048000000000000004650000000000000460000004a300000483] (j % 14)

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

def addr5 : ℕ → ℕ := fun j => readGuide #[0x503000000000000054000008056000000000000000000000000000005200000050000008090000000000000805000000523] (j % 13)

abbrev scheme12 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_25b6b54486d09a97

def addr12 : ℕ → ℕ := fun j => readGuide #[0x56600000580000000000000803000018010000000000000056500000000000005600000801000000567] (j % 12)

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

def addr16 : ℕ → ℕ := fun j => readGuide #[0x61000000400000002000000000000000010000000000000000000000000000000000000000000000000000002100000041000000600000000000000000] (j % 17)

abbrev scheme17 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a39c90b5ae0b293c

def addr17 : ℕ → ℕ := fun j => readGuide #[0x1000000000000000102000000c20000000000000000000000a000000000000000000000000000000080000000000000012000000122000000e0000000a2000000c000000000] (j % 19)

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

def addr19 : ℕ → ℕ := fun j => match j with
      | 54 => 320
      | 62 => 323
      | 86 => 321
      | 222 => 324
      | _ => 0

abbrev scheme29 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e0dd8b5ee572a8c2

def addr29 : ℕ → ℕ := fun j => readGuide #[0x1a0000001650000000000000185000000000000000000000160000000000000018000000000] (j % 10)

abbrev scheme30 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_398f3527509ffb0c

def addr30 : ℕ → ℕ := fun j => readGuide #[0x1700000000000000000000000000000200000001e0000001c000000000000000000000000000000280000000000000000000000000000000000000000000000000000000000000000000000205000000000000000000000000000000000000000000000000000000100000000000000260000002650000000000000000000000000000000000000245000001e500000015000001c5000000000000024000000016000000000000000000000000000000000000000000000220000000000000000000000000] (j % 50)

abbrev scheme37 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b322b982bf2eeb1a

def addr37 : ℕ → ℕ := fun j => readGuide #[0x2e6000002e00000000000000000000002c000000300000002a00000000000000000000002a6] (j % 10)

abbrev scheme48 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_d6b992f07b5a2046

def addr48 : ℕ → ℕ := fun j => readGuide #[0x3400000034300000000000003a0000003c000000380000000000000003000000320000000000000000000000000000000330000000000000000000000000000000000000000000000000000000000000360000000000000000000000000000003c30000000000000363000003830000032300000000000003a3] (j % 31)

abbrev scheme51 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_57010ab5a912f4fe

abbrev addr51 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme53 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e2857df161637798

abbrev addr53 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme59 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_ea831c778923dd1d

abbrev addr59 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme60 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_92a0b87bc05db073

abbrev addr60 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [3, 0], addr1⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [3, 0], addr3⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [3, 0], addr5⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [3, 0], addr12⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 3, 4, 5, 6, 7, 8, 9], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [0, 3, 4, 10, 6, 5, 11, 12, 13, 14, 15], addr17⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0, 3, 16, 17], addr19⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [0, 3, 5, 18, 19, 20, 8, 6, 21], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [0, 3, 17, 16], addr30⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [0, 3, 4, 22, 19, 23, 8, 7], addr37⟩⟩
  | 48 => ⟨8, some ⟨scheme48, [0, 3, 12, 19, 1, 2, 24, 8, 9, 25], addr48⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0], addr51⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [0], addr53⟩⟩
  | 59 => ⟨12, some ⟨scheme59, [0], addr59⟩⟩
  | 60 => ⟨12, some ⟨scheme60, [0], addr60⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x200110000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0], [(1, 0), (0, 1), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot4_492
