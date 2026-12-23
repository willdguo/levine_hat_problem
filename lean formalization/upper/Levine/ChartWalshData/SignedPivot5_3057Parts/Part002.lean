import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot5_3057Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot5_3057

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 5 3057 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot5_3057


namespace Levine.ChartWalshPrice.SignedPivot5_3057

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_49e382c51b318264

abbrev addr1 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme3 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_5ae4b0a30bebaa97

abbrev addr3 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme6 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_3c521acf51c3b077

abbrev addr6 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme7 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_da891ff7f578d1f4

abbrev addr7 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme15 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_84cb544e5700dd1c

abbrev addr15 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme16 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_a0da6f2c4ce54321

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_119bb312fbf87acd

abbrev addr18 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme19 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_4c96c981818fb51c

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme20 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_daded06d489ef055

abbrev addr20 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme22 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_984e5efddf1716ec

abbrev addr22 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme31 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_4df8334e8aad2759

abbrev addr31 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme44 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_23957ec2b40e6d98

abbrev addr44 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme45 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_57e3bb642577d9b2

abbrev addr45 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme47 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_1f04745d9d78325c

abbrev addr47 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme51 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_c1b80de0851c039c

abbrev addr51 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme54 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_cad6dce33412f368

abbrev addr54 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme59 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_752e9947e1b09041

abbrev addr59 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme60 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_56e44372f6c2d7d2

abbrev addr60 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme62 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_03a8f1843ae8d967

abbrev addr62 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨5, some ⟨scheme1, [0], addr1⟩⟩
  | 3 => ⟨5, some ⟨scheme3, [0], addr3⟩⟩
  | 6 => ⟨5, some ⟨scheme6, [0], addr6⟩⟩
  | 7 => ⟨5, some ⟨scheme7, [0], addr7⟩⟩
  | 15 => ⟨5, some ⟨scheme15, [0, 1], addr15⟩⟩
  | 16 => ⟨10, some ⟨scheme16, [0], addr16⟩⟩
  | 18 => ⟨10, some ⟨scheme18, [0], addr18⟩⟩
  | 19 => ⟨10, some ⟨scheme19, [0], addr19⟩⟩
  | 20 => ⟨10, some ⟨scheme20, [0], addr20⟩⟩
  | 22 => ⟨10, some ⟨scheme22, [0], addr22⟩⟩
  | 31 => ⟨10, some ⟨scheme31, [0], addr31⟩⟩
  | 44 => ⟨10, some ⟨scheme44, [0, 1, 2], addr44⟩⟩
  | 45 => ⟨10, some ⟨scheme45, [0, 1], addr45⟩⟩
  | 47 => ⟨10, some ⟨scheme47, [0, 1, 2], addr47⟩⟩
  | 51 => ⟨15, some ⟨scheme51, [0], addr51⟩⟩
  | 54 => ⟨15, some ⟨scheme54, [0], addr54⟩⟩
  | 59 => ⟨15, some ⟨scheme59, [0, 1], addr59⟩⟩
  | 60 => ⟨15, some ⟨scheme60, [0, 1], addr60⟩⟩
  | 62 => ⟨15, some ⟨scheme62, [0, 1], addr62⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x0]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[1], [(8, 4), (7, 4), (6, 4), (5, 4), (2, 1), (1, 2), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot5_3057


namespace Levine.ChartWalshPrice.SignedPivot5_3057

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 3057 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3057


namespace Levine.ChartWalshPrice.SignedPivot5_3057

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[0, 3, 0, 1, 2, 3, 1, 2, 3, 1, 0, 3, 1], [(8, 7), (8, 5), (8, 4), (8, 3), (8, 2), (7, 8), (7, 6), (7, 5), (7, 4), (7, 2), (8, 7), (6, 4), (5, 8), (5, 7), (5, 4), (5, 2), (7, 5), (4, 6), (3, 0), (2, 3), (3, 2), (1, 3), (0, 3), (0, 2), (0, 1), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot5_3057
