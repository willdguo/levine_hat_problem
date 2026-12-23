import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_366Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_366

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_366


namespace Levine.ChartWalshPrice.SignedPivot4_366

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 366 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_366


namespace Levine.ChartWalshPrice.SignedPivot4_366

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => match j with
      | 4 => 10
      | 6 => 12
      | 10 => 14
      | _ => 0

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => readGuide #[0x12000000140000000000000013000000100000000000000011] (j % 7)

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

def addr4 : ℕ → ℕ := fun j => readGuide #[0x180000001a0000000000000019000000160000000000000017] (j % 7)

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

def addr5 : ℕ → ℕ := fun j => match j with
      | 4 => 28
      | 6 => 30
      | _ => 0

abbrev scheme7 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_73e5f17bd7aae0af

def addr7 : ℕ → ℕ := fun j => readGuide #[0x22000000240000000000000023000000200000000000000021] (j % 7)

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => match j with
      | 10 => 38
      | 14 => 40
      | _ => 0

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme17 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a39c90b5ae0b293c

abbrev addr17 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

def addr19 : ℕ → ℕ := fun j => match j with
      | 54 => 2
      | 86 => 4
      | _ => 0

abbrev scheme20 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e3c33c55f7329820

def addr20 : ℕ → ℕ := fun j => match j with
      | 54 => 6
      | 86 => 8
      | 250 => 7
      | _ => 0

abbrev scheme21 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0e4c878e0170700a

abbrev addr21 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme23 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_35e142cadf29a663

abbrev addr23 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme25 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f407f483a407cf4b

abbrev addr25 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme29 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e0dd8b5ee572a8c2

abbrev addr29 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme30 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_398f3527509ffb0c

abbrev addr30 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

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
  | 1 => ⟨4, some ⟨scheme1, [4, 3, 5, 6], addr1⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [4, 0], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [4, 0], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [4, 0, 6, 7], addr5⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [4, 3], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [4, 0, 5, 8, 9], addr8⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 4, 5, 6, 7, 8], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [0, 4, 9, 10, 11], addr17⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0, 4, 8, 1, 11, 12], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [0, 4, 9, 10, 2, 13], addr20⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [0, 4, 9, 14, 15, 16], addr21⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [0, 4, 17, 6, 10], addr23⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [0, 4, 17, 6, 5], addr25⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [0, 4, 18, 19, 9, 3], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [0, 4, 20, 21], addr30⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [0, 9, 20, 4, 1], addr32⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0], addr52⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [0], addr53⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [0], addr54⟩⟩
  | 57 => ⟨12, some ⟨scheme57, [0], addr57⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [0], addr58⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x4]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[2, 1, 3, 1, 2], [(7, 3), (0, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot4_366


namespace Levine.ChartWalshPrice.SignedPivot4_366

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 366 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_366
