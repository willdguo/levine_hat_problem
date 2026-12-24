import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_4155Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot4_4155

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => match j with
      | 5 => 28
      | 7 => 44
      | 13 => 29
      | 15 => 45
      | _ => 0

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => readGuide #[0x500000004000000000000005c000000000000200500002004] (j % 7)

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => readGuide #[0x1400000015000000240000002500000000000000540000000000000008] (j % 9)

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

def addr4 : ℕ → ℕ := fun j => readGuide #[0x100000000c0000000d0000004c0000004d00000000000000000000001800000000] (j % 9)

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

def addr5 : ℕ → ℕ := fun j => readGuide #[0x201c00002014000000340000201d00002015000000350000000000000020] (j % 11)

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => readGuide #[0x65000000640000000000000074000000000000006d0000006c] (j % 7)

abbrev scheme7 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_73e5f17bd7aae0af

def addr7 : ℕ → ℕ := fun j => readGuide #[0x3c00000000000000280000200d0000003d0000200c] (j % 6)

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => match j with
      | 11 => 68
      | _ => 0

abbrev scheme9 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0abb1d4c1a504c20

def addr9 : ℕ → ℕ := fun j => match j with
      | 13 => 48
      | _ => 0

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme17 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a39c90b5ae0b293c

abbrev addr17 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

abbrev addr18 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme20 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e3c33c55f7329820

abbrev addr20 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme21 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0e4c878e0170700a

abbrev addr21 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme22 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0ca117e94f8d8a5f

abbrev addr22 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme23 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_35e142cadf29a663

abbrev addr23 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme24 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a34a3bf8e3abf0bf

abbrev addr24 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme25 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f407f483a407cf4b

abbrev addr25 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme27 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a128111b2dc637fd

abbrev addr27 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme29 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e0dd8b5ee572a8c2

abbrev addr29 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme30 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_398f3527509ffb0c

abbrev addr30 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme31 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_868b66ce4c3315e2

abbrev addr31 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme32 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_31d0a63780a3ccca

abbrev addr32 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme33 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_883b64c796d9f3ec

abbrev addr33 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme35 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_881dbb44acb94192

abbrev addr35 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [1, 6, 2], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [0, 3, 4], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [2, 7, 0], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [2, 7], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [0, 6, 2], addr5⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [0, 2, 6, 8], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [2, 7], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [3, 7, 9, 10], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [3, 0, 2, 7, 11], addr9⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 6, 1, 2], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [6, 3, 4], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [2, 3, 6, 7], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0, 6, 4], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [3, 6, 2], addr20⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [0, 6, 8], addr21⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [0, 6, 1, 2], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [0, 6, 8, 5], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [0, 6, 3, 2], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [0, 6, 9, 10], addr25⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [4, 0, 10], addr27⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [3, 6, 11, 9], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [0, 6, 2], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [0, 10, 2], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [0, 3, 11], addr32⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [0, 6, 4, 2], addr33⟩⟩
  | 35 => ⟨8, some ⟨scheme35, [0, 6, 9, 2], addr35⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x40050000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 2, 1, 3, 1, 0, 2], [(7, 6), (7, 3), (1, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot4_4155


namespace Levine.ChartWalshPrice.SignedPivot4_4155

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 4155 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_4155


namespace Levine.ChartWalshPrice.SignedPivot4_4155

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[1, 2, 3, 0, 1, 3, 1, 0, 2, 3, 1], [(7, 6), (2, 3), (0, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot4_4155


namespace Levine.ChartWalshPrice.SignedPivot4_4155

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent1_ok : descent1.valid 4155 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_4155
