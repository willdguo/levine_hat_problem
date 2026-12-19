import Levine.ChartWalshBank
import Levine.ChartWalshBranch

/-! A certificate can use a different exterior price after learning each bit
of a lift. The path does not specify a physical graph. It specifies a family
of annihilators, and stopping at a path proves the bound for that whole family. -/
namespace Levine.ChartWalshPrice.Adaptive

open Anchor CutSpace FiniteGame QuotientBridge SpaceCensus PhysicalChartRanks
open PhysicalCutMasks.Exterior RankSeven ChartWalsh
open private lookupCost lookup_eq from Levine.RankFiveMass
open scoped BigOperators

structure Plan where
  lower : ℕ
  prices : List Certificate

def valid (r k : ℕ) (w : Plan) :=
  decide (w.lower ≤ lookupCost (Archive.basis r k) 0) &&
    w.prices.all (shape r (ChartPackedColumns.columns r k))

def pays (r : ℕ) (w : Plan) (p : FourSubspaces.Index) (path : List ℕ) : Bool :=
  w.prices.any fun c =>
    decide (0 ≤ sumFloors (floorAt r (ChartWalsh.spectrum r (profit c)) path) p)

def test (r : ℕ) (w : Plan) (p : FourSubspaces.Index) : Bool :=
  !allowed r w.lower (FourSubspaces.basis p).length || visit p (pays r w p) r []

def complete (r : ℕ) (w : Plan) := (List.finRange 67).all (test r w)

theorem checked_of_tests {r k : ℕ} (rank : Archive.rankTest r k = true) (w : Plan)
    (hv : valid r k w = true) (ht : ∀ p, test r w p = true) :
    Checked (Archive.basis r k) := by
  obtain ⟨cost, shapes⟩ := Bool.and_eq_true_iff.mp hv
  have bound := of_decide_eq_true cost
  rw [lookup_eq, ← SpaceCensus.Packed.cost_value] at bound
  have lower : (w.lower : ℤ) ≤ mass (decode (Archive.basis r k)) := by
    rw [PhysicalLeaderMass.packed_mass rank]
    exact_mod_cast bound
  intro n i j distinct odd image f high
  have dim := Archive.dim_of_rank rank
  obtain ⟨p, hp, admissible⟩ := admissible_image distinct odd image dim _ lower high
  have search := ht p
  simp only [test, admissible, Bool.not_true, Bool.false_or] at search
  let T := Ambient.physicalSpace (r:=r) (k:=k) (LinearMap.range (cutMap i j))
  have full := Ambient.covers i j image dim
  obtain ⟨path, hit, good⟩ := visit_sound r p (pays r w p) (Matches T) (empty_matches T)
    (fun path h lt => extend T full p hp path h lt) search
  obtain ⟨c, mem, paid⟩ := List.any_eq_true.mp good
  have enough := of_decide_eq_true paid
  rw [sumFloors_eq] at enough
  have total := nonnegative_at T full p hp path hit (profit c) enough
  exact (rejects_of_sum image dim c _ (ChartPackedColumns.columns_read r k)
    (List.all_eq_true.mp shapes c mem) total f high).elim

theorem checked {r k : ℕ} (rank : Archive.rankTest r k = true) (w : Plan)
    (hv : valid r k w = true) (ht : complete r w = true) : Checked (Archive.basis r k) :=
  checked_of_tests rank w hv (fun p => List.all_eq_true.mp ht p (List.mem_finRange p))

end Levine.ChartWalshPrice.Adaptive
