import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_31Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_31

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_31


namespace Levine.ChartWalshPrice.SignedPivot4_31

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 31 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_31


namespace Levine.ChartWalshPrice.SignedPivot4_31

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => readGuide #[0x2200000020000000000000001e0000001c0000001b000000190000001a000000180000002300000000] (j % 11)

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => readGuide #[0x2e00000000000000000000002c0000002a00000029000000270000002800000026000000240000002f] (j % 12)

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => readGuide #[0x3a00000038000000000000003600000034000000330000003100000032000000300000003b00000000] (j % 11)

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

def addr4 : ℕ → ℕ := fun j => readGuide #[0x4a0000004800000000000000460000004400000042000000400000003e0000003c0000004c00000000] (j % 11)

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

def addr5 : ℕ → ℕ := fun j => readGuide #[0x5a0000000000000058000000560000005400000052000000500000005e0000004e0000005c] (j % 10)

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => readGuide #[0x690000006a000000680000006600000000000000000000006400000000000000630000000000000062000000600000006b] (j % 13)

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

def addr16 : ℕ → ℕ := fun j => match j with
      | 97 => 2
      | 100 => 4
      | _ => 0

abbrev scheme17 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a39c90b5ae0b293c

abbrev addr17 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

def addr18 : ℕ → ℕ := fun j => readGuide #[0xb0000000000000000000000060000000c0000000800000000000000000000000a00000000000000000000000700000000] (j % 13)

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme21 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0e4c878e0170700a

def addr21 : ℕ → ℕ := fun j => match j with
      | 22 => 14
      | 49 => 16
      | _ => 0

abbrev scheme23 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_35e142cadf29a663

abbrev addr23 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme24 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a34a3bf8e3abf0bf

def addr24 : ℕ → ℕ := fun j => match j with
      | 33 => 18
      | 38 => 20
      | 150 => 22
      | _ => 0

abbrev scheme25 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f407f483a407cf4b

abbrev addr25 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme29 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e0dd8b5ee572a8c2

abbrev addr29 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme30 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_398f3527509ffb0c

abbrev addr30 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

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

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [2, 4], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [4, 2, 0], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [4, 1], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [4, 2], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [4, 1], addr5⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [1, 5, 6, 7, 8, 9], addr8⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [2, 4, 5, 0, 6, 7, 8, 9, 10, 11], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [2, 5, 6, 12, 7, 13, 14, 15, 16], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [2, 0, 6, 7, 16, 14, 15, 17, 18, 19], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [2, 19, 16, 8, 6, 12, 13, 18], addr19⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [2, 12, 6, 18, 11, 1, 10, 3, 20], addr21⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [2, 19, 15, 5, 6, 21, 14], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [2, 4, 0, 6, 11, 9, 19, 22, 23, 7, 16], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [2, 4, 19, 5, 6, 18, 12, 14, 22], addr25⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [2, 4, 19, 24, 15, 25, 22, 20], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [2, 19, 4, 22, 12, 1, 26, 8, 23], addr30⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [4, 0, 1], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [1, 4, 0], addr52⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [1, 4], addr53⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [0, 4, 1], addr55⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [1, 0, 4], addr56⟩⟩
  | 57 => ⟨12, some ⟨scheme57, [1, 4], addr57⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x6d0000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[2, 1, 3, 1, 2], [(7, 3), (0, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot4_31


namespace Levine.ChartWalshPrice.SignedPivot4_31

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 31 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_31
