import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_1665Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_1665

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_1665


namespace Levine.ChartWalshPrice.SignedPivot4_1665

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 1665 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_1665


namespace Levine.ChartWalshPrice.SignedPivot4_1665

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => readGuide #[0x33000000440000000000000000000000400000003c000000380000000000000000000000000000000000000034000000300000002c00000037] (j % 15)

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => readGuide #[0x570000000000000000000000000000005400000050000000580000004f0000004c0000004800000000] (j % 11)

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => readGuide #[0x630000005d0000006100000000000000000000006b000000000000000000000000000000680000006400000000000000600000005e000000000000005c] (j % 16)

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => readGuide #[0x6d00000071000000800000007c0000007500000078000000740000007000000000000000000000006c0000008800000084] (j % 13)

abbrev scheme9 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0abb1d4c1a504c20

def addr9 : ℕ → ℕ := fun j => readGuide #[0xa40000009e000000a00000009c000000000000009800000094000000000000008e000000900000008c000000a8] (j % 13)

abbrev scheme12 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_25b6b54486d09a97

def addr12 : ℕ → ℕ := fun j => readGuide #[0xb8000000b1000000b4000000b00000000000000000000000bc00000000000000ac000000b3] (j % 10)

abbrev scheme15 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_6ca3909b360bd5cb

def addr15 : ℕ → ℕ := fun j => readGuide #[0xc8000000c1000000c4000000cc000000cb000000c2000000c9000000c0] (j % 8)

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme17 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a39c90b5ae0b293c

abbrev addr17 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme21 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0e4c878e0170700a

abbrev addr21 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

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

abbrev scheme44 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_65c90a218861fe5f

def addr44 : ℕ → ℕ := fun j => match j with
      | 89 => 4
      | 123 => 8
      | 183 => 5
      | _ => 0

abbrev scheme45 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a7aa897fa89a2339

def addr45 : ℕ → ℕ := fun j => readGuide #[0xe000000000000000c0000000000000000000000000000001400000020000000180000000000000000000000000000001c000000000000001000000000] (j % 16)

abbrev scheme48 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_d6b992f07b5a2046

def addr48 : ℕ → ℕ := fun j => match j with
      | 29 => 36
      | 63 => 38
      | 123 => 40
      | 243 => 37
      | _ => 0

abbrev scheme51 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_57010ab5a912f4fe

abbrev addr51 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme52 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_9e7e15cce42696a9

abbrev addr52 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme53 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e2857df161637798

abbrev addr53 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme56 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e5dc0571836b89b2

abbrev addr56 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme59 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_ea831c778923dd1d

abbrev addr59 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme61 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_204ce0ffcee97d57

abbrev addr61 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme62 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e665ce405d1e3da5

abbrev addr62 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [0, 6, 7, 8, 9], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [0, 10, 7, 6, 11, 12], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [0, 10, 8, 13], addr3⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [4, 10, 14], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [0, 15, 11, 6], addr9⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [5, 15, 11, 10, 16, 17, 18], addr12⟩⟩
  | 15 => ⟨4, some ⟨scheme15, [0, 10, 1], addr15⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 6, 7, 8, 9, 10, 11], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [0, 7, 6, 12, 13, 14], addr17⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [0, 6, 7, 13, 15, 16, 17, 18], addr21⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [0, 7, 6, 12, 19, 20], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [0, 6, 7, 12, 13, 18], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [0, 7, 6, 21], addr25⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [0, 7, 12, 6, 22, 21, 20], addr27⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [0, 7, 6, 13, 12], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [0, 7, 18, 13, 22, 8], addr30⟩⟩
  | 44 => ⟨8, some ⟨scheme44, [0, 7, 18, 13, 23, 8, 3, 24, 10, 4, 25, 26, 27], addr44⟩⟩
  | 45 => ⟨8, some ⟨scheme45, [0, 7, 1, 20, 9, 28, 29, 8, 23, 22, 30, 31, 32, 33, 34], addr45⟩⟩
  | 48 => ⟨8, some ⟨scheme48, [0, 7, 2, 8, 9, 10, 5, 29, 23, 25, 31, 33, 20, 27], addr48⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0], addr52⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [0], addr53⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [0], addr56⟩⟩
  | 59 => ⟨12, some ⟨scheme59, [0, 6, 1, 7], addr59⟩⟩
  | 61 => ⟨12, some ⟨scheme61, [0, 6, 1, 7, 2], addr61⟩⟩
  | 62 => ⟨12, some ⟨scheme62, [0, 6, 1, 7, 8], addr62⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0xd10000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 1, 2, 1, 3, 1, 2, 3, 1, 0], [(7, 5), (7, 3), (7, 2), (6, 5), (6, 3), (6, 2), (1, 3), (1, 2)]⟩

end Levine.ChartWalshPrice.SignedPivot4_1665


namespace Levine.ChartWalshPrice.SignedPivot4_1665

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 1665 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_1665
