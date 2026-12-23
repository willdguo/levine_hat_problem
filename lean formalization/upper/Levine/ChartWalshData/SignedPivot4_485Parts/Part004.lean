import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_485Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_485

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_485


namespace Levine.ChartWalshPrice.SignedPivot4_485

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 485 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_485


namespace Levine.ChartWalshPrice.SignedPivot4_485

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => readGuide #[0x4b000000490000004a000000460000003f00000000] (j % 7)

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => readGuide #[0x4f0000005b00000000000000000000000000000000000000540000000000000050000000000000004d0000006900000062] (j % 14)

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

def addr5 : ℕ → ℕ := fun j => readGuide #[0x8c000000000000000000000085000000000000007e000000000000000000000077000000700000009a00000093] (j % 13)

abbrev scheme12 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_25b6b54486d09a97

def addr12 : ℕ → ℕ := fun j => readGuide #[0xa3000000a4000000a7000000a1000000af000000a8] (j % 7)

abbrev scheme15 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_6ca3909b360bd5cb

def addr15 : ℕ → ℕ := fun j => readGuide #[0xbf000000d9000000c3000000d2000000cb000000c40000000000000000000000c000000000000000bd000000b6000000e0] (j % 14)

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme17 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a39c90b5ae0b293c

abbrev addr17 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme29 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e0dd8b5ee572a8c2

abbrev addr29 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme30 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_398f3527509ffb0c

abbrev addr30 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme44 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_65c90a218861fe5f

def addr44 : ℕ → ℕ := fun j => match j with
      | 31 => 7
      | 44 => 14
      | 241 => 8
      | _ => 0

abbrev scheme45 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a7aa897fa89a2339

def addr45 : ℕ → ℕ := fun j => readGuide #[0x3100000000000000150000000000000000000000380000002c00000000000000000000002a0000001c000000000000000000000017000000230000000000000000] (j % 17)

abbrev scheme48 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_d6b992f07b5a2046

abbrev addr48 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme51 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_57010ab5a912f4fe

abbrev addr51 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme53 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e2857df161637798

abbrev addr53 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme59 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_ea831c778923dd1d

abbrev addr59 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme60 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_92a0b87bc05db073

abbrev addr60 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme61 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_204ce0ffcee97d57

abbrev addr61 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [9, 0, 10, 11, 12, 13], addr1⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [6, 14, 12, 15, 16], addr3⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [6, 14, 15], addr5⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [0, 14, 12, 15, 17, 18], addr12⟩⟩
  | 15 => ⟨4, some ⟨scheme15, [14, 2, 6, 17, 18], addr15⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 9, 10, 11, 12, 13, 14, 15, 16, 17], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [0, 10, 11, 12, 18, 19, 20, 21, 22], addr17⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0, 23, 24, 18, 9, 6, 25], addr19⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [6, 9, 10, 11, 26, 27, 25, 0, 12, 28, 29, 30], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [0, 18, 26, 6, 31, 1, 10, 32, 33], addr30⟩⟩
  | 44 => ⟨8, some ⟨scheme44, [0, 9, 24, 2, 10, 34, 35, 6, 36, 14, 26, 33, 37], addr44⟩⟩
  | 45 => ⟨8, some ⟨scheme45, [0, 1, 6, 25, 18, 14, 23], addr45⟩⟩
  | 48 => ⟨8, some ⟨scheme48, [0, 9, 2, 18, 26, 10, 6, 33, 23, 38, 12, 7, 8], addr48⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0, 9, 10], addr51⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [0, 9, 11, 1], addr53⟩⟩
  | 59 => ⟨12, some ⟨scheme59, [0, 9, 1, 2, 12, 3], addr59⟩⟩
  | 60 => ⟨12, some ⟨scheme60, [0, 4, 9, 11, 13], addr60⟩⟩
  | 61 => ⟨12, some ⟨scheme61, [0, 2, 11, 9, 5], addr61⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0xe80000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0], [(7, 6), (7, 5), (1, 0), (0, 1), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot4_485


namespace Levine.ChartWalshPrice.SignedPivot4_485

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 485 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_485
