import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_4152Parts.Part010

namespace Levine.ChartWalshPrice.SignedPivot4_4152

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 4152 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_4152


namespace Levine.ChartWalshPrice.SignedPivot4_4152

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => readGuide #[0x3c000000000000f00a000050350000a01e00005032000050340000a01f000050330000000000000000] (j % 11)

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => readGuide #[0x500000a05a0000a05b0000a0460000a04700000000000000000000000000000000] (j % 9)

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => readGuide #[0x78000000000000a00a000000000000a06e0000a00b000000000000a06f0000000000000064] (j % 11)

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => readGuide #[0x500d0000a0320000500a0000500c0000a0330000500b0000000000000000] (j % 11)

abbrev scheme7 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_73e5f17bd7aae0af

def addr7 : ℕ → ℕ := fun j => readGuide #[0x50210000a0820000501e000050200000a0830000501f000000000000008c] (j % 11)

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => match j with
      | 10 => 160
      | _ => 0

abbrev scheme10 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1041d7e6ae7d474a

def addr10 : ℕ → ℕ := fun j => match j with
      | 3 => 180
      | 8 => 200
      | 14 => 220
      | _ => 0

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

def addr16 : ℕ → ℕ := fun j => readGuide #[0x6e000000000000001e00000000000000000000000000000032000000000000000b0000000000000000000000000000006f000000000000001f000000000000000a000000000000003300000000] (j % 20)

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

abbrev addr18 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme20 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e3c33c55f7329820

abbrev addr20 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme22 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0ca117e94f8d8a5f

def addr22 : ℕ → ℕ := fun j => readGuide #[0x49000000000000004600000000000000000000000000000000000000140000008400000000000000000000008500000000000000830000000000000000000000820000000000000000000000000000000000000000000000480000001600000047] (j % 25)

abbrev scheme23 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_35e142cadf29a663

abbrev addr23 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme24 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a34a3bf8e3abf0bf

abbrev addr24 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme25 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f407f483a407cf4b

abbrev addr25 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme28 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f24af0217d1636eb

def addr28 : ℕ → ℕ := fun j => readGuide #[0x5b000000290000005a0000005e000000280000005d00000000] (j % 7)

abbrev scheme31 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_868b66ce4c3315e2

abbrev addr31 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme32 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_31d0a63780a3ccca

abbrev addr32 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme38 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_ff904a991bca8209

abbrev addr38 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme39 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_dde25466afecee27

abbrev addr39 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [0, 2, 6, 7], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [0, 6, 1, 8], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [0, 6, 9], addr3⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [0, 6, 10, 5], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [0, 6, 11], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [0, 6, 12, 13, 14, 15], addr8⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [0, 6, 12, 11, 10, 15], addr10⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 1, 6, 7, 8, 2, 3, 4, 9, 10], addr16⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [0, 6, 11, 12, 13], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0, 12, 14, 15, 13], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [0, 6, 14, 16, 7], addr20⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [0, 1, 6, 4, 13, 17, 18, 19], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [0, 1, 14, 6, 4, 20, 21, 8, 22, 23], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [0, 6, 14, 21], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [0, 21, 6, 14], addr25⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [0, 1, 10, 17, 4, 2, 16, 24, 6, 25, 26, 27, 28], addr28⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [0, 10, 6, 12, 29, 17, 27], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [0, 6, 21, 27, 25], addr32⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [0, 6, 14, 21], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [0, 6, 21, 14], addr39⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x1400b0000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[2, 1, 3, 1, 2], [(7, 6), (7, 3), (0, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot4_4152


namespace Levine.ChartWalshPrice.SignedPivot4_4152

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 4152 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_4152


namespace Levine.ChartWalshPrice.SignedPivot4_4152

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[1, 2, 1, 3, 1, 2], [(7, 3), (5, 4), (2, 1), (1, 2), (2, 1), (0, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot4_4152
