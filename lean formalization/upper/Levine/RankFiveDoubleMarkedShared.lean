import Levine.RankFiveDoubleMarkedCache
import Levine.LocalDoubleReuse

/-! The matrix for pairs of marked edges agrees with the one used in
the local minor tests. This lets both calculations share the same fast
price formula and reuse columns with equal prefixes. -/
namespace Levine.RankFiveDoubleMarked
open SpaceCensus PhysicalCutMasks LocalDoubleCut
open private cachedBudget from Levine.LocalDoubleCached
open private lookupCost from Levine.RankFiveMass
open private lower from Levine.RankFiveDoubleMarkedBounds

set_option maxRecDepth 65536
set_option maxHeartbeats 0

private theorem columns : Fast.matrix (r:=5) = SingleCutMatrix5.matrix := by
  funext x
  revert x
  decide +kernel

theorem budget_eq (k : ℕ) (e : Fin 16) :
    Reuse.budget (r:=5) k (.marked e) =
    DoubleMarkedCharts.price SingleCutMatrix5.matrix (cachedField (r:=5) k) e := by
  rw [Reuse.budget_eq, cachedBudget, columns]
  rfl

def shared (k : ℕ) := !selected k ||
  (decide (108 ≤ lookupCost (Archive.basis 5 k) 0) &&
    (tables k).all (fun t => t.2 == Reuse.budget (r:=5) k (.marked t.1)) &&
    DoubleMarkedBounds.packedTest 5 (tables k) (lower k))

theorem shared_eq : shared = accept := by
  rw [← cached_eq]
  funext k
  simp only [shared, cached, budget_eq]

end Levine.RankFiveDoubleMarked
