import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_3266Parts.Part013

namespace Levine.ChartWalshPrice.SignedPivot4_3266

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 3266 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_3266


namespace Levine.ChartWalshPrice.SignedPivot4_3266

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => readGuide #[0x580000600c0000600d00006004000060050000000000000000] (j % 8)

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => match j with
      | 9 => 96
      | _ => 0

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => match j with
      | 9 => 104
      | _ => 0

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => readGuide #[0x6064000060650000603c0000603d0000007000000000] (j % 8)

abbrev scheme7 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_73e5f17bd7aae0af

def addr7 : ℕ → ℕ := fun j => readGuide #[0x605c0000606d0000606c00000000000000780000605d] (j % 6)

abbrev scheme10 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1041d7e6ae7d474a

def addr10 : ℕ → ℕ := fun j => readGuide #[0x6025000000000000000000000000000000800000608400000000000060240000602c0000608500000000] (j % 11)

abbrev scheme11 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_8405f811101fee93

def addr11 : ℕ → ℕ := fun j => readGuide #[0x6035000000880000000000000000000000000000604c00000000000060340000607c0000604d00000000] (j % 11)

abbrev scheme12 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_25b6b54486d09a97

def addr12 : ℕ → ℕ := fun j => readGuide #[0x6054000000000000000000008004000060140000009000006074000060150000000000006075] (j % 10)

abbrev scheme13 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_f136ed4dba154a55

def addr13 : ℕ → ℕ := fun j => readGuide #[0x6045000000a00000000000000000000000000000601c0000000000006044000000980000601d00000000] (j % 11)

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

abbrev addr18 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme20 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e3c33c55f7329820

abbrev addr20 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme22 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0ca117e94f8d8a5f

abbrev addr22 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme24 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a34a3bf8e3abf0bf

abbrev addr24 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme25 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f407f483a407cf4b

abbrev addr25 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme26 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_74ab85ec4769ea72

abbrev addr26 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme28 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f24af0217d1636eb

abbrev addr28 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme29 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e0dd8b5ee572a8c2

def addr29 : ℕ → ℕ := fun j => readGuide #[0x190000000000000020000000280000000000000000000000000000000900000000000000000000000000000008000000000000001100000000000000180000000000000000000000100000000000000000000000000000006c0000000000000000] (j % 25)

abbrev scheme30 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_398f3527509ffb0c

def addr30 : ℕ → ℕ := fun j => match j with
      | 23 => 48
      | 53 => 56
      | 232 => 49
      | 246 => 64
      | _ => 0

abbrev scheme31 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_868b66ce4c3315e2

def addr31 : ℕ → ℕ := fun j => readGuide #[0x1c0000000000000000000000000000000c000000140000000000000004000000740000004c0000007c0000000000000005000000750000004d0000007d0000000000000000000000000000001d0000000000000000000000000000000d00000015000000000000200400000000000000000000004800000000] (j % 31)

abbrev scheme32 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_31d0a63780a3ccca

def addr32 : ℕ → ℕ := fun j => readGuide #[0x54000000000000002400000000000040040000002c0000000000000055000000000000002500000000000040050000002d00000000] (j % 14)

abbrev scheme33 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_883b64c796d9f3ec

abbrev addr33 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme35 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_881dbb44acb94192

abbrev addr35 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme36 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b253186a028ec7ff

abbrev addr36 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme37 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b322b982bf2eeb1a

def addr37 : ℕ → ℕ := fun j => readGuide #[0x3d000000440000003500000000000000650000005c000000000000003c00000000000000340000005000000064000000000000000000000000000000000000005d] (j % 18)

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [0, 10, 2, 11], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [0, 10, 11, 12, 13, 14, 15], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [0, 10, 11, 12, 13, 15], addr3⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [0, 10, 16, 17], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [9, 17, 12, 10], addr7⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [0, 10, 18], addr10⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [0, 10, 19], addr11⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [0, 10, 7, 11], addr12⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [0, 10, 11], addr13⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 10, 11, 12, 13], addr16⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [0, 10, 14, 15, 16, 17], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0, 10, 18, 19, 16], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [0, 10, 11, 13, 17], addr20⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [0, 18, 10, 12], addr22⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [0, 10, 20, 21, 22, 23], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [0, 10, 24, 25], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [0, 10, 24, 13, 11], addr26⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [0, 18, 24, 10, 1], addr28⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [0, 2, 18, 12, 10, 26, 27, 28, 22, 3, 4, 29, 30], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [0, 3, 18, 12, 31, 32, 29, 5, 6, 33, 22], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [0, 2, 18, 7, 34, 29, 1, 26, 8, 35], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [0, 2, 18, 26, 7, 28, 9, 29, 36, 12], addr32⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [0, 10, 24, 11, 20], addr33⟩⟩
  | 35 => ⟨8, some ⟨scheme35, [0, 10, 24, 29], addr35⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [0, 18, 24], addr36⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [0, 2, 12, 26, 7, 4, 29, 28, 37], addr37⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0xa0050000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 1, 2, 3, 0, 1, 0, 2, 3, 1, 0], [(7, 4), (4, 7), (7, 4), (3, 2), (3, 1), (2, 3), (2, 1), (3, 2), (1, 3), (1, 2), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot4_3266


namespace Levine.ChartWalshPrice.SignedPivot4_3266

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 3266 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_3266


namespace Levine.ChartWalshPrice.SignedPivot4_3266

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 1, 0, 2, 3, 0, 1, 0, 2, 3, 0, 1, 0], [(7, 4), (4, 7), (7, 4), (3, 2), (2, 3), (2, 1), (3, 2)]⟩

end Levine.ChartWalshPrice.SignedPivot4_3266
