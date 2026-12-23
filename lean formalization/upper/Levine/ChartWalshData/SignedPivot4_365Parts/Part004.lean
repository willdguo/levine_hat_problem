import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_365Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_365

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_365


namespace Levine.ChartWalshPrice.SignedPivot4_365

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 365 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_365


namespace Levine.ChartWalshPrice.SignedPivot4_365

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => readGuide #[0xff00000000000000fa000000f500000000000000f0000000eb000000e6000000e100000104] (j % 12)

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => readGuide #[0x11300000000000000000000010a0000010e0000011900000000000001090000000000000118] (j % 10)

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

def addr4 : ℕ → ℕ := fun j => readGuide #[0x13b000001360000013100000000000001230000012c000001270000013c000001220000011d00000000] (j % 11)

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

def addr5 : ℕ → ℕ := fun j => readGuide #[0x159000000000000015400000000000000000000014f0000014a00000145000001400000015e] (j % 12)

abbrev scheme7 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_73e5f17bd7aae0af

def addr7 : ℕ → ℕ := fun j => readGuide #[0x1720000000000000000000001690000016d0000017800000000000001680000016300000177] (j % 10)

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => readGuide #[0x1900000018b000001860000000000000000000000000000018100000191000000000000017c00000000] (j % 11)

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

def addr16 : ℕ → ℕ := fun j => readGuide #[0x14000000000000000a0000000000000001000000000000000000000010000000060000000f00000005] (j % 13)

abbrev scheme17 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a39c90b5ae0b293c

def addr17 : ℕ → ℕ := fun j => readGuide #[0x3c0000000000000000000000000000000000000000000000000000000000000000000000000000005a000000370000000000000032000000000000000000000000000000000000000000000000000000000000001e0000001900000000000000550000000000000050000000640000002d0000000000000069000000000000002800000023000000000000005f000000000000004b000000460000004100000000] (j % 42)

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

def addr19 : ℕ → ℕ := fun j => readGuide #[0x6e000000790000007d000000780000006f00000073] (j % 7)

abbrev scheme20 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e3c33c55f7329820

def addr20 : ℕ → ℕ := fun j => match j with
      | 70 => 130
      | 88 => 135
      | _ => 0

abbrev scheme21 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0e4c878e0170700a

def addr21 : ℕ → ℕ := fun j => readGuide #[0xa0000000af00000000000000b900000000000000aa000000b400000000000000000000000000000000000000000000000000000000000000000000009b0000008c000000a500000096000000000000000000000091] (j % 33)

abbrev scheme23 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_35e142cadf29a663

def addr23 : ℕ → ℕ := fun j => match j with
      | 18 => 190
      | 51 => 195
      | 131 => 197
      | 178 => 192
      | _ => 0

abbrev scheme25 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f407f483a407cf4b

abbrev addr25 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme29 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e0dd8b5ee572a8c2

def addr29 : ℕ → ℕ := fun j => match j with
      | 69 => 200
      | 133 => 205
      | 213 => 208
      | _ => 0

abbrev scheme30 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_398f3527509ffb0c

def addr30 : ℕ → ℕ := fun j => match j with
      | 3 => 210
      | 35 => 215
      | 146 => 220
      | 179 => 214
      | _ => 0

abbrev scheme32 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_31d0a63780a3ccca

abbrev addr32 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme51 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_57010ab5a912f4fe

abbrev addr51 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme52 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_9e7e15cce42696a9

abbrev addr52 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme53 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e2857df161637798

abbrev addr53 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme54 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_beae82de70841666

abbrev addr54 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme57 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_c8f2169fc2d0ad55

abbrev addr57 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme58 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_bc707a7627ca46a9

abbrev addr58 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [10, 3, 11, 12], addr1⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [4, 10, 6, 11, 13, 14, 15], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [10, 1, 11, 12, 16, 17], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [5, 10, 11, 12], addr5⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [8, 10, 13, 11, 17, 12], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [14, 10, 1, 16, 13, 11, 18], addr8⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [10, 2, 11, 12, 3, 13, 4, 14, 15, 16], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [10, 0, 3, 17, 11, 5, 18, 13, 12, 6, 19, 20, 21, 22], addr17⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [10, 6, 17, 14, 11, 2, 5, 7, 20, 23, 24, 25], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [10, 2, 6, 11, 18, 0, 4, 19, 8, 26], addr20⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [10, 2, 11, 13, 5, 14, 21, 9, 27], addr21⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [10, 0, 13, 28, 17, 3, 29, 11, 30, 31, 32, 12, 33, 34, 35, 36], addr23⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [10, 36, 37, 19, 6, 0, 11, 29, 28, 38, 39], addr25⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [10, 28, 0, 11, 26, 37, 40, 18, 24, 6, 19, 17, 12, 41, 42, 43], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [10, 0, 28, 37, 17, 11, 44, 39, 29, 40, 36, 45], addr30⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [10, 0, 37, 18, 11, 46, 8, 39, 22, 30, 40], addr32⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0, 10, 1, 11], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0, 10, 11], addr52⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [0, 10, 1, 11], addr53⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [0, 10, 11], addr54⟩⟩
  | 57 => ⟨12, some ⟨scheme57, [0, 11, 1, 10], addr57⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [0, 12], addr58⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x1960000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[2, 1, 3, 1, 2], [(7, 3), (0, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot4_365


namespace Levine.ChartWalshPrice.SignedPivot4_365

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 365 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_365
