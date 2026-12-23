import Levine.ChartWalshData.SignedPivot6_59CompactParts.Tail000
import Levine.ChartWalshSchemeCatalogue

namespace Levine.ChartWalshPrice.SignedPivot6_59

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_50a949e052c4201b

abbrev addr1 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme3 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_f55e7c12bae5dbbb

abbrev addr3 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme8 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_8ec2db3490b656b0

abbrev addr8 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme14 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_50cf973ada4a083f

abbrev addr14 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme16 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_7c21e8870a53aac3

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme19 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_7b1f90abe9dc6149

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme23 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_57d5d5331ce37fd6

abbrev addr23 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme26 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_73a4e2741c496f50

abbrev addr26 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme38 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e0f8efc533f819db

abbrev addr38 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme39 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_4312e2679ae9b1db

abbrev addr39 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme51 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_df94b96bd3ee1bf5

abbrev addr51 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme52 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_46c2b2b54aa5c27f

abbrev addr52 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme55 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_f6ef3961775102f5

abbrev addr55 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme58 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_ed655ee0c1a0e667

abbrev addr58 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨6, some ⟨scheme1, [1], addr1⟩⟩
  | 3 => ⟨6, some ⟨scheme3, [1], addr3⟩⟩
  | 8 => ⟨6, some ⟨scheme8, [1], addr8⟩⟩
  | 14 => ⟨6, some ⟨scheme14, [1, 0], addr14⟩⟩
  | 16 => ⟨12, some ⟨scheme16, [1], addr16⟩⟩
  | 19 => ⟨12, some ⟨scheme19, [1], addr19⟩⟩
  | 23 => ⟨12, some ⟨scheme23, [1], addr23⟩⟩
  | 26 => ⟨12, some ⟨scheme26, [1], addr26⟩⟩
  | 38 => ⟨12, some ⟨scheme38, [1, 0], addr38⟩⟩
  | 39 => ⟨12, some ⟨scheme39, [1, 0], addr39⟩⟩
  | 51 => ⟨18, some ⟨scheme51, [1], addr51⟩⟩
  | 52 => ⟨18, some ⟨scheme52, [1], addr52⟩⟩
  | 55 => ⟨18, some ⟨scheme55, [1, 0], addr55⟩⟩
  | 58 => ⟨18, some ⟨scheme58, [1, 0], addr58⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x1]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[1], [(9, 8), (5, 4), (4, 5), (5, 4), (2, 1), (1, 2), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot6_59

namespace Levine.ChartWalshPrice.SignedPivot6_59

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 59 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_59

namespace Levine.ChartWalshPrice.SignedPivot6_59

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[1, 3, 0, 1, 0, 3, 1], [(9, 8), (9, 7), (8, 9), (8, 7), (8, 6), (8, 5), (8, 2), (9, 8), (7, 9), (7, 8), (7, 6), (7, 5), (7, 2), (8, 7), (1, 0), (0, 2), (0, 1), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot6_59

namespace Levine.ChartWalshPrice.SignedPivot6_59

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent1_ok : descent1.valid 59 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_59
