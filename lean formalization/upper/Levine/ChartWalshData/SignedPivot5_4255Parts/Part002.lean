import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot5_4255Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot5_4255

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 5 4255 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot5_4255


namespace Levine.ChartWalshPrice.SignedPivot5_4255

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_49e382c51b318264

abbrev addr1 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme2 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_2d927df409d12bf2

abbrev addr2 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme6 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_3c521acf51c3b077

abbrev addr6 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme7 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_da891ff7f578d1f4

abbrev addr7 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme10 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_797975336f1cab39

abbrev addr10 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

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

abbrev scheme24 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_44d4236c8fc4550c

abbrev addr24 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme25 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_efbc0c7b950541fd

abbrev addr25 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme28 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_0dab9aff07dcd58f

abbrev addr28 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme38 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_0e5d3e81884ba53f

abbrev addr38 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme44 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_23957ec2b40e6d98

abbrev addr44 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme51 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_c1b80de0851c039c

abbrev addr51 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme52 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_7b766df63704c520

abbrev addr52 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme55 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_abd5ac363053f609

abbrev addr55 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme60 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_56e44372f6c2d7d2

abbrev addr60 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme63 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_cb022808c5055314

abbrev addr63 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨5, some ⟨scheme1, [1, 0], addr1⟩⟩
  | 2 => ⟨5, some ⟨scheme2, [1], addr2⟩⟩
  | 6 => ⟨5, some ⟨scheme6, [1], addr6⟩⟩
  | 7 => ⟨5, some ⟨scheme7, [1], addr7⟩⟩
  | 10 => ⟨5, some ⟨scheme10, [1], addr10⟩⟩
  | 16 => ⟨10, some ⟨scheme16, [1, 0, 2], addr16⟩⟩
  | 18 => ⟨10, some ⟨scheme18, [1], addr18⟩⟩
  | 19 => ⟨10, some ⟨scheme19, [1], addr19⟩⟩
  | 20 => ⟨10, some ⟨scheme20, [1], addr20⟩⟩
  | 22 => ⟨10, some ⟨scheme22, [1, 0, 2], addr22⟩⟩
  | 24 => ⟨10, some ⟨scheme24, [1], addr24⟩⟩
  | 25 => ⟨10, some ⟨scheme25, [1], addr25⟩⟩
  | 28 => ⟨10, some ⟨scheme28, [1, 0, 2], addr28⟩⟩
  | 38 => ⟨10, some ⟨scheme38, [1], addr38⟩⟩
  | 44 => ⟨10, some ⟨scheme44, [1], addr44⟩⟩
  | 51 => ⟨15, some ⟨scheme51, [0, 1], addr51⟩⟩
  | 52 => ⟨15, some ⟨scheme52, [0, 1], addr52⟩⟩
  | 55 => ⟨15, some ⟨scheme55, [1], addr55⟩⟩
  | 60 => ⟨15, some ⟨scheme60, [1], addr60⟩⟩
  | 63 => ⟨15, some ⟨scheme63, [0, 1], addr63⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x1]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[1, 0, 2, 1, 0, 3, 0, 1, 0, 2, 3, 1, 3], [(8, 5), (8, 4), (7, 6), (7, 2), (7, 1), (5, 8), (5, 4), (8, 5), (4, 8), (4, 6), (4, 5), (4, 1), (5, 4), (3, 2), (0, 2), (0, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot5_4255


namespace Levine.ChartWalshPrice.SignedPivot5_4255

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 4255 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_4255


namespace Levine.ChartWalshPrice.SignedPivot5_4255

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[1, 3, 0, 1, 2, 3, 1, 2, 3, 0, 1, 0, 3], [(8, 6), (8, 5), (8, 3), (8, 1), (7, 8), (7, 3), (6, 8), (6, 5), (6, 1), (8, 6), (5, 8), (5, 6), (5, 1), (6, 5), (4, 8), (4, 5), (4, 3), (4, 2), (4, 1), (3, 1), (2, 3), (1, 3), (3, 1), (0, 3), (0, 2)]⟩

end Levine.ChartWalshPrice.SignedPivot5_4255
