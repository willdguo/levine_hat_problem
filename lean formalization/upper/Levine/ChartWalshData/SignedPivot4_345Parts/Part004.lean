import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_345Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_345

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_345


namespace Levine.ChartWalshPrice.SignedPivot4_345

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 345 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_345


namespace Levine.ChartWalshPrice.SignedPivot4_345

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => readGuide #[0x7e0000007b00000000000000780000007500000000000000720000006f0000006c0000006900000081] (j % 12)

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => match j with
      | 2 => 132
      | 6 => 133
      | 7 => 135
      | 14 => 138
      | _ => 0

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

def addr4 : ℕ → ℕ := fun j => readGuide #[0x9900000000000000000000009100000096000000930000009c000000900000008d00000000] (j % 11)

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

def addr5 : ℕ → ℕ := fun j => readGuide #[0xae00000000000000ab0000000000000000000000a8000000a5000000a20000009f000000b1] (j % 12)

abbrev scheme7 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_73e5f17bd7aae0af

def addr7 : ℕ → ℕ := fun j => readGuide #[0xb8000000c000000000000000bd000000b7000000b4000000ba] (j % 9)

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => readGuide #[0xc700000000000000c9000000cf000000c6000000c3000000cc] (j % 9)

abbrev scheme9 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0abb1d4c1a504c20

def addr9 : ℕ → ℕ := fun j => readGuide #[0xe1000000de0000000000000000000000db00000000000000d800000000000000d5000000d2000000e4] (j % 12)

abbrev scheme11 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_8405f811101fee93

def addr11 : ℕ → ℕ := fun j => match j with
      | 1 => 231
      | 4 => 234
      | 9 => 237
      | _ => 0

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

def addr16 : ℕ → ℕ := fun j => readGuide #[0x100000000f0000001600000000000000000000001500000018000000000000000000000000000000130000000000000012] (j % 13)

abbrev scheme17 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a39c90b5ae0b293c

def addr17 : ℕ → ℕ := fun j => readGuide #[0x2100000000000000000000001e000000000000002a0000001b0000000000000000000000240000000000000027] (j % 12)

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme20 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e3c33c55f7329820

abbrev addr20 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme21 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0e4c878e0170700a

def addr21 : ℕ → ℕ := fun j => match j with
      | 146 => 45
      | 178 => 48
      | 232 => 51
      | 242 => 54
      | _ => 0

abbrev scheme23 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_35e142cadf29a663

def addr23 : ℕ → ℕ := fun j => match j with
      | 150 => 57
      | 213 => 60
      | 214 => 63
      | 216 => 66
      | _ => 0

abbrev scheme25 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f407f483a407cf4b

def addr25 : ℕ → ℕ := fun j => match j with
      | 25 => 69
      | 137 => 70
      | _ => 0

abbrev scheme26 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_74ab85ec4769ea72

abbrev addr26 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme27 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a128111b2dc637fd

def addr27 : ℕ → ℕ := fun j => match j with
      | 178 => 72
      | _ => 0

abbrev scheme29 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e0dd8b5ee572a8c2

def addr29 : ℕ → ℕ := fun j => match j with
      | 101 => 75
      | 150 => 78
      | _ => 0

abbrev scheme30 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_398f3527509ffb0c

abbrev addr30 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme32 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_31d0a63780a3ccca

abbrev addr32 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme33 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_883b64c796d9f3ec

def addr33 : ℕ → ℕ := fun j => match j with
      | 110 => 81
      | 142 => 84
      | 210 => 87
      | _ => 0

abbrev scheme34 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_637570acdb055283

def addr34 : ℕ → ℕ := fun j => readGuide #[0x5c000000630000005a000000620000005d0000000000000060] (j % 7)

abbrev scheme35 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_881dbb44acb94192

def addr35 : ℕ → ℕ := fun j => match j with
      | 73 => 102
      | _ => 0

abbrev scheme44 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_65c90a218861fe5f

abbrev addr44 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme51 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_57010ab5a912f4fe

abbrev addr51 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme52 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_9e7e15cce42696a9

def addr52 : ℕ → ℕ := fun j => match j with
      | 3414 => 3
      | _ => 0

abbrev scheme53 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e2857df161637798

def addr53 : ℕ → ℕ := fun j => match j with
      | 2262 => 6
      | 3462 => 9
      | _ => 0

abbrev scheme54 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_beae82de70841666

def addr54 : ℕ → ℕ := fun j => match j with
      | 2902 => 12
      | _ => 0

abbrev scheme57 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_c8f2169fc2d0ad55

abbrev addr57 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme58 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_bc707a7627ca46a9

abbrev addr58 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme60 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_92a0b87bc05db073

abbrev addr60 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme61 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_204ce0ffcee97d57

abbrev addr61 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [2, 0, 3, 4], addr1⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [0, 2, 4, 5, 6, 7, 8], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [2, 0, 5, 7, 4, 9], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [0, 4, 7, 2, 10], addr5⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [1, 2, 6, 4, 11, 12], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [2, 0, 6, 10, 12, 13, 14], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [2, 0, 4, 15, 16, 17], addr9⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [0, 2, 5, 10, 7, 14, 18], addr11⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [0, 3, 2, 4, 5, 9, 12, 13, 14, 15], addr17⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0, 3, 2, 16, 17], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [0, 2, 4, 3, 18, 11, 19, 20, 21, 22], addr20⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [0, 2, 3, 16, 12, 23, 5, 14, 11], addr21⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [0, 2, 13, 9, 24, 25, 16, 26, 27, 28, 29], addr23⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [0, 2, 16, 20, 3, 30, 11, 9, 26, 31], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [0, 2, 16, 24, 13, 32, 33, 25, 34, 17, 35], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [0, 2, 16, 23, 36, 3, 26, 25, 37, 27, 38, 39, 40, 41, 42], addr27⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [0, 2, 12, 13, 35, 9, 11, 43, 25, 41, 44], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [0, 16, 13, 9, 2, 24, 23, 45, 46], addr30⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [0, 2, 12, 18, 3, 47, 32], addr32⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [0, 2, 13, 24, 9, 4, 5, 31, 15, 48], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [0, 2, 18, 13, 12, 9, 24, 49, 50, 51, 52], addr34⟩⟩
  | 35 => ⟨8, some ⟨scheme35, [0, 2, 18, 36, 3, 53, 54, 55, 56], addr35⟩⟩
  | 44 => ⟨8, some ⟨scheme44, [0, 2, 24, 16, 18, 4, 13, 25, 11, 57, 56, 58, 59, 60, 61, 62], addr44⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0, 2, 3, 4, 5, 1, 6, 7, 8], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0, 2, 6, 9, 10, 3], addr52⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [0, 8, 4, 2, 5, 11, 12, 13, 14, 15], addr53⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [0, 6, 2, 16, 1, 17, 18, 19, 20], addr54⟩⟩
  | 57 => ⟨12, some ⟨scheme57, [0, 21], addr57⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [0, 2, 17, 4, 22], addr58⟩⟩
  | 60 => ⟨12, some ⟨scheme60, [0, 8, 2, 3, 1, 7, 23, 22, 24], addr60⟩⟩
  | 61 => ⟨12, some ⟨scheme61, [0, 2, 6, 25, 12, 8, 23], addr61⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0xf10000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0], [(6, 5), (1, 0), (0, 1), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot4_345


namespace Levine.ChartWalshPrice.SignedPivot4_345

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 345 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_345
