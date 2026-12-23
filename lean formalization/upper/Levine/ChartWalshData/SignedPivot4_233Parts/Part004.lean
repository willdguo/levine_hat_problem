import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_233Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_233


namespace Levine.ChartWalshPrice.SignedPivot4_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 233 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_233


namespace Levine.ChartWalshPrice.SignedPivot4_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => match j with
      | 2 => 16
      | 4 => 18
      | 12 => 19
      | _ => 0

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => match j with
      | 4 => 20
      | 12 => 21
      | _ => 0

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

def addr5 : ℕ → ℕ := fun j => match j with
      | 4 => 22
      | 12 => 23
      | _ => 0

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => readGuide #[0x1e00000000000000000000000000000000000000000000001c0000001a00000018000000200000001d] (j % 12)

abbrev scheme9 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0abb1d4c1a504c20

def addr9 : ℕ → ℕ := fun j => readGuide #[0x28000000260000002a000000240000002200000000] (j % 7)

abbrev scheme12 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_25b6b54486d09a97

def addr12 : ℕ → ℕ := fun j => readGuide #[0x3400000030000000320000002e0000002c00000000] (j % 7)

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme17 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a39c90b5ae0b293c

abbrev addr17 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

abbrev addr18 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

def addr19 : ℕ → ℕ := fun j => match j with
      | 63 => 1
      | 71 => 2
      | 207 => 3
      | _ => 0

abbrev scheme23 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_35e142cadf29a663

abbrev addr23 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme25 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f407f483a407cf4b

abbrev addr25 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme29 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e0dd8b5ee572a8c2

abbrev addr29 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme30 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_398f3527509ffb0c

def addr30 : ℕ → ℕ := fun j => match j with
      | 172 => 4
      | 180 => 6
      | 212 => 8
      | _ => 0

abbrev scheme31 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_868b66ce4c3315e2

def addr31 : ℕ → ℕ := fun j => match j with
      | 92 => 10
      | 172 => 12
      | 195 => 14
      | _ => 0

abbrev scheme48 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_d6b992f07b5a2046

abbrev addr48 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme51 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_57010ab5a912f4fe

abbrev addr51 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme52 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_9e7e15cce42696a9

abbrev addr52 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme53 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e2857df161637798

abbrev addr53 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme54 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_beae82de70841666

abbrev addr54 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme59 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_ea831c778923dd1d

abbrev addr59 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme60 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_92a0b87bc05db073

abbrev addr60 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [6, 4, 7, 8, 9, 10, 11], addr1⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [11, 4, 12, 7, 9, 5, 13, 14], addr3⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [6, 4, 15, 5, 7, 13], addr5⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [4, 7, 14, 16], addr6⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [6, 3, 15, 17], addr9⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [7, 3, 18, 6, 19, 20], addr12⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 6, 1, 7, 8, 9, 10], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [1, 6, 0, 7, 11, 12, 13, 2, 14, 15, 16, 17], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [0, 6, 1, 12, 11, 13, 14, 7, 9, 18, 19], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0, 6, 1, 20, 21, 17, 22, 2, 11], addr19⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [0, 6, 23, 1, 7, 24, 10, 25, 26], addr23⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [0, 6, 23, 24, 2, 3, 10, 27, 28], addr25⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [11, 0, 10, 4, 29], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [1, 6, 24, 30, 0, 7, 31, 18, 2, 21], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [0, 6, 1, 30, 29, 7, 2, 19, 32, 33], addr31⟩⟩
  | 48 => ⟨8, some ⟨scheme48, [11, 0, 10, 7], addr48⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0, 1, 6], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0, 7, 6, 1, 8], addr52⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [0, 6, 9], addr53⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [0, 9, 6], addr54⟩⟩
  | 59 => ⟨12, some ⟨scheme59, [0, 10, 9], addr59⟩⟩
  | 60 => ⟨12, some ⟨scheme60, [0, 10, 1, 8], addr60⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x370000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 2, 3, 0, 1, 2, 3, 1, 2, 3, 1, 0, 3], [(1, 0), (0, 3), (0, 2), (0, 1), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot4_233


namespace Levine.ChartWalshPrice.SignedPivot4_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 233 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_233
