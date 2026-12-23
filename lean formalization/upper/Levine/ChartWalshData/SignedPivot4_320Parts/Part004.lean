import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_320Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_320

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_320


namespace Levine.ChartWalshPrice.SignedPivot4_320

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 320 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_320


namespace Levine.ChartWalshPrice.SignedPivot4_320

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => readGuide #[0xde000000000000000000000000000000d8000000db000000d7000000d2000000e4] (j % 9)

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => readGuide #[0xf6000000000000000000000000000000f0000000f3000000ea00000102000000fc] (j % 9)

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => readGuide #[0x11d0000011700000000000001260000000000000120000000000000011b0000011a000001140000010e00000109000001080000011f] (j % 14)

abbrev scheme9 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0abb1d4c1a504c20

def addr9 : ℕ → ℕ := fun j => readGuide #[0x13d0000000000000000000000000000000000000000000001440000013e0000013800000132000001310000012c00000149] (j % 13)

abbrev scheme10 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1041d7e6ae7d474a

def addr10 : ℕ → ℕ := fun j => readGuide #[0x1620000015c00000156000000000000000000000150000000000000014b0000014a00000163] (j % 10)

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

def addr18 : ℕ → ℕ := fun j => readGuide #[0x20000000a0000000000000000000000000000000000000000000000000000000600000000000000120000000000000000000000000000000c0000000000000000000000070000000900000000000000000000000e0000000000000000] (j % 26)

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

def addr19 : ℕ → ℕ := fun j => readGuide #[0x3c0000000000000021000000000000000000000000000000000000002d0000002700000000000000000000000000000036000000000000000000000000000000000000000000000000000000000000000000000000000000000000001f000000000000003d0000000000000023000000000000003500000000000000000000003900000000000000000000000000000000000000290000000000000000000000000000000000000000000000180000000000000025000000300000004200000000000000310000000000000000000000000000002f000000000000000000000000000000000000000000000000000000000000002b0000000000000000000000000000002a00000024000000000000001e00000000] (j % 70)

abbrev scheme23 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_35e142cadf29a663

abbrev addr23 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme24 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a34a3bf8e3abf0bf

def addr24 : ℕ → ℕ := fun j => match j with
      | 19 => 72
      | 35 => 73
      | 104 => 78
      | 248 => 84
      | _ => 0

abbrev scheme25 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f407f483a407cf4b

def addr25 : ℕ → ℕ := fun j => readGuide #[0x5a00000078000000000000007200000060000000660000000000000000000000000000006c] (j % 10)

abbrev scheme31 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_868b66ce4c3315e2

def addr31 : ℕ → ℕ := fun j => readGuide #[0x9f000000a80000000000000000000000a2000000af0000008a000000000000009c00000000000000000000008400000000000000900000007e000000000000000000000096000000000000000000000000000000ae00000000000000b4000000a5000000000000000000000000000000000000000000000000000000910000008100000000] (j % 34)

abbrev scheme45 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a7aa897fa89a2339

def addr45 : ℕ → ℕ := fun j => readGuide #[0xc1000000c000000000000000c700000000000000000000000000000000000000cc000000ba000000cd000000c6] (j % 13)

abbrev scheme51 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_57010ab5a912f4fe

abbrev addr51 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme52 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_9e7e15cce42696a9

abbrev addr52 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme54 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_beae82de70841666

abbrev addr54 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme59 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_ea831c778923dd1d

abbrev addr59 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme62 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e665ce405d1e3da5

abbrev addr62 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [9, 10, 2, 11, 12], addr1⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [5, 11, 10, 13], addr3⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [2, 14], addr6⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [11, 7, 9, 15], addr9⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [11, 4], addr10⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 9, 10, 11, 3, 12, 4, 13, 14, 15, 16, 17, 18, 19, 20, 21, 5, 22, 23, 24, 25, 26, 27], addr16⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [9, 3, 14, 0, 28, 21, 10, 11, 29, 30, 13, 31, 32, 33, 34], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [9, 3, 0, 35, 11, 4, 31, 36, 29, 5, 37, 38, 39, 40, 41, 42, 43, 44, 45], addr19⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [37, 1, 22, 36, 10, 9, 20, 46, 3, 47, 13, 48, 49, 4], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [4, 9, 10, 36, 50, 0, 20, 21, 3, 51, 11, 23, 15, 52, 18, 14, 22, 32, 53], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [4, 9, 47, 11, 6, 35, 21, 7, 54, 5, 55, 56, 57, 58], addr25⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [4, 9, 3, 40, 14, 31, 27, 59, 60, 29, 61, 1, 33, 62], addr31⟩⟩
  | 45 => ⟨8, some ⟨scheme45, [9, 1, 22, 14, 4, 35, 8, 50, 61, 37, 32], addr45⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0, 1, 9, 10], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0, 10, 9], addr52⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [0, 10, 9, 2], addr54⟩⟩
  | 59 => ⟨12, some ⟨scheme59, [0, 10, 9, 2], addr59⟩⟩
  | 62 => ⟨12, some ⟨scheme62, [1, 10, 9, 2], addr62⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x1690000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 2, 3, 0, 1, 2, 3, 1, 2, 3, 1, 0, 3], [(1, 0), (0, 3), (0, 2), (0, 1), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot4_320


namespace Levine.ChartWalshPrice.SignedPivot4_320

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 320 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_320
