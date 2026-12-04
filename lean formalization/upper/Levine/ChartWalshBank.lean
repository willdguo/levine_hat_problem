import Levine.ChartWalshPrice
import Levine.ChartWalshOffers
import Levine.ChartEdgeColumns
import Levine.Quotient.CensusBoolean

namespace Levine.ChartWalshPrice
open Anchor CutSpace FiniteGame QuotientBridge SpaceCensus PhysicalChartRanks
open PhysicalCutMasks.Exterior RankSeven
open private lookupCost lookup_eq from Levine.RankFiveMass
open scoped BigOperators

/-- Each set bit selects one of the 67 subspaces of simplex restrictions. -/
structure Offer where
  price : Certificate
  images : ℕ

theorem sumFloors_eq (c : Fin 16 → ℤ) (p : FourSubspaces.Index) :
    ChartWalsh.sumFloors c p = ∑ s ∈ Spectrum.syndromes p, c s := by
  simp only [ChartWalsh.sumFloors, List.sum_ofFn, Spectrum.syndromes, Finset.sum_filter]

def Offer.valid (r k : ℕ) (o : Offer) :=
  shape r (ChartPackedColumns.columns r k) o.price && ChartWalsh.paid r (profit o.price) o.images

structure Row where
  lower : ℕ
  offers : List Offer

def Row.test (r k : ℕ) (row : Row) : Bool :=
  decide (row.lower ≤ lookupCost (Archive.basis r k) 0) &&
  row.offers.all (Offer.valid r k) &&
  (List.finRange 67).all fun p =>
    !allowed r row.lower (FourSubspaces.basis p).length ||
      row.offers.any (fun o => o.images.testBit p.val)

theorem Row.checked {r k : ℕ} (rank : Archive.rankTest r k = true) (row : Row)
    (ok : row.test r k = true) : Checked (Archive.basis r k) := by
  obtain ⟨first,all⟩ := Bool.and_eq_true_iff.mp ok
  obtain ⟨cost,valid⟩ := Bool.and_eq_true_iff.mp first
  have hcost := of_decide_eq_true cost
  rw [lookup_eq, ← SpaceCensus.Packed.cost_value] at hcost
  have lower : (row.lower : ℤ) ≤ mass (decode (Archive.basis r k)) := by
    rw [PhysicalLeaderMass.packed_mass rank]
    exact_mod_cast hcost
  intro n i j distinct odd image f high
  have dim := Archive.dim_of_rank rank
  obtain ⟨p, hp, allowed⟩ := admissible_image distinct odd image dim _ lower high
  have hit := List.all_eq_true.mp all p (List.mem_finRange p)
  simp only [allowed, Bool.not_true, Bool.false_or] at hit
  obtain ⟨o,mem,covered⟩ := List.any_eq_true.mp hit
  obtain ⟨shapeOk,paid⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp valid o mem)
  have enough := ChartWalsh.pays paid p covered
  rw [sumFloors_eq] at enough
  exact (rejects image dim p hp o.price _ (ChartPackedColumns.columns_read r k) shapeOk enough f high).elim

end Levine.ChartWalshPrice
