import Levine.RankSixSigned.HubData
import Levine.FixedSpaceRoutes

/-! Each possible pair of hubs gives one ordered list of vertex stars.
When the two sums fail to bound an orientation, check its transport to
a verified signed layout. -/
namespace Levine.RankSixSigned.HubRoutes

open Anchor CutSpace FiniteGame GraphRankOne GraphRelabel FixedSpaces

def pattern (d a : ℕ) := a :: (a ^^^ 32765) :: hubLeaves d

def Covered (d : ℕ) (paid : ℕ → Bool) : Prop :=
  ∀ a ∈ hubChoices d, paid a ≠ true → ∀ {n : ℕ} {i j : Point → Fin n},
    Carries (pattern d a) i j → ∀ f : Word n → Four →ₗ[Bit] Bit,
      High i j f → VisibleCensus.Listed i j

def valid (d : ℕ) (paid : ℕ → Bool) (links : Array Route) (lookup : ℕ → Destination) : Bool :=
  (hubChoices d).zipIdx.all fun item =>
    let t := links[item.2]?.getD default
    paid item.1 || PhysicalWideMoves.test t.turns 4 t.names (pattern d item.1) (lookup t.target).stars

theorem covered_of_valid (d : ℕ) (paid : ℕ → Bool) (links : Array Route) (lookup : ℕ → Destination)
    (ok : valid d paid links lookup = true) : Covered d paid := by
  intro a ha unpaid n i j carried f high
  obtain ⟨q,hq⟩ := List.mem_iff_get.mp ha
  have mem : (a,q.val) ∈ (hubChoices d).zipIdx := by
    exact List.mem_zipIdx_iff_getElem?.mpr ((List.getElem?_eq_getElem q.isLt).trans (congrArg some hq))
  let t := links[q.val]?.getD default
  have tested := List.all_eq_true.mp ok _ mem
  have move := (Bool.or_eq_true_iff.mp tested).resolve_left unpaid
  exact (lookup t.target).listed (PhysicalWideMoves.transport move) carried f high

end Levine.RankSixSigned.HubRoutes
