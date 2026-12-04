import Levine.RankSevenData.Lift02
import Levine.RankSevenData.Lift04
import Levine.RankSevenData.Lift13
import Levine.RankSevenData.Lift15
import Levine.RankSevenData.Lift16

/-! Five exterior prices exclude collections of physical lifts. The
restriction of each annihilating character to the four character
coordinates determines which of the sixteen certified floors applies. -/

namespace Levine.RankSeven.LiftPrices

open Anchor CutSpace FiniteGame QuotientBridge SpaceCensus ChartWalshPrice
open PhysicalCutMasks.Exterior Finset
open scoped BigOperators Classical

def rows : Fin 5 → Fin 37 := ![2, 4, 13, 15, 16]

def receipt : Fin 5 → Certificate := ![R02.receipt, R04.receipt, R13.receipt, R15.receipt, R16.receipt]
def lower : Fin 5 → Fin 16 → ℤ := ![R02.lower, R04.lower, R13.lower, R15.lower, R16.lower]

def paid (a : Fin 5) (p : FourSubspaces.Index) := decide (0 ≤ ∑ s ∈ Spectrum.syndromes p, lower a s)

theorem excludes {n : ℕ} {i j : Point → Fin n} (a : Fin 5)
    (image : LinearMap.range (projected i j) = decode (Archive.basis 7 (rows a).val))
    (p : FourSubspaces.Index) (hp : PhysicalFourierBounds.Image
      (Ambient.physicalSpace (r:=7) (k:=(rows a).val) (LinearMap.range (cutMap i j))) p)
    (h : paid a p = true) (f : Word n → Four →ₗ[Bit] Bit) : ¬GraphRelabel.High i j f := by
  have shape_checked : shape 7 (ChartPackedColumns.columns 7 (rows a).val) (receipt a) = true := by
    fin_cases a
    · exact R02.shape_checked
    · exact R04.shape_checked
    · exact R13.shape_checked
    · exact R15.shape_checked
    · exact R16.shape_checked
  have values_eq : ChartWalsh.floor 7 (ChartWalsh.spectrum 7 (profit (receipt a))) = lower a := by
    fin_cases a
    · exact R02.values_eq
    · exact R04.values_eq
    · exact R13.values_eq
    · exact R15.values_eq
    · exact R16.values_eq
  exact rejects image (Ambient.seven_rank (rows a)) p hp (receipt a)
    (ChartPackedColumns.columns 7 (rows a).val) (ChartPackedColumns.columns_read 7 (rows a).val)
    shape_checked (values_eq.symm ▸ of_decide_eq_true h) f

/-- Counts among the 67 possible subgroups of the four-bit dual space. -/
theorem counts : (List.finRange 5).map (fun a => ((List.finRange 67).filter
    (fun p => paid a p)).length) = [42,43,56,43,43] := by decide +kernel

end Levine.RankSeven.LiftPrices
