import Levine.PhysicalRemainder
import Levine.RankSevenRowTwoWheel

namespace Levine.PhysicalRemainder

open Anchor CutSpace FiniteGame ArchivePhysical GraphRelabel QuotientBridge SpaceCensus

/-- The ordinary physical classification, with the five-vertex wheel restriction
available whenever the row is the second zero-based index of the rank-seven archive. -/
def WheelRequired : Prop :=
  ∀ r, 3 ≤ r → r ≤ 7 → ∀ k : Fin (Archive.count r), remaining r k.val = true →
  ∀ {n : ℕ} (i j : Point → Fin n) (distinct : ∀ v, i v ≠ j v), IsOdd i j →
    LinearMap.range (projected i j) = decode (Archive.basis r k.val) →
    (r = 7 → k.val = 2 → RankSeven.RowTwoWheel.HasWheel ⟨i,j,distinct⟩) →
    ∀ f : Word n → Four →ₗ[Bit] Bit, High i j f → VisibleCensus.Listed i j

theorem of_wheel_required (rest : WheelRequired) : Required := by
  intro r lo hi k keep n i j distinct odd image f high
  apply rest r lo hi k keep i j distinct odd image _ f high
  intro hr hk
  subst r
  exact RankSeven.RowTwoWheel.high_hasWheel ⟨i,j,distinct⟩ (by simpa only [hk] using image) f high

end Levine.PhysicalRemainder
