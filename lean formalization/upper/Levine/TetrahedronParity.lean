import Levine.Tetrahedron
import Levine.WeightedCuts

/-! In a physical tetrahedron at least one two-against-two cut has
negative crossing parity. Every formal label has positive parity
there. Consequently a paired score loses two at one of its four
crossing edges whenever the formal exterior has that same split. -/

namespace Levine.Tetrahedron

open FiniteGame WeightedCuts

set_option maxHeartbeats 2000000
set_option maxRecDepth 16384

def splitMask (s : Fin 3) (v : Fin 6) : Bool :=
  (![30,45,51] s : ℕ).testBit v.val

private def oriented (rev : Fin 6 → Bool) (v : Fin 6) : Fin 4 × Fin 4 :=
  if rev v then (simplex v).swap else simplex v

private def crosses (x : Fin 4 → Bool) (v : Fin 6) := x (simplex v).1 != x (simplex v).2

private def pointsForward (x : Fin 4 → Bool) (rev : Fin 6 → Bool) (v : Fin 6) :=
  x (oriented rev v).1

/-- On the specified split, no linear label can make every crossing
edge positive. This finite check has only six orientation bits. -/
private theorem negative_split : ∀ rev : Fin 6 → Bool, ∃ s : Fin 3,
    ∀ x : Fin 4 → Bool, (∀ v, crosses x v=splitMask s v) →
    ∀ a : Fin 6 → Bool, evenTriangles a →
      ∃ v, splitMask s v=true ∧ pointsForward x rev v=a v := by
  unfold evenTriangles
  decide +kernel

/-- The split depends only on the directed graph. The physical input
and both label masks may then be chosen arbitrarily. -/
theorem loss_on_split {n : ℕ} (edges : Fin 6 → Fin n × Fin n)
    (placed : Placed simplex edges) :
    ∃ s : Fin 3, ∀ x : Word n, (∀ v, (x (edges v).1 != x (edges v).2)=splitMask s v) →
    ∀ a b : Fin 6 → Bool, evenTriangles a → (∀ v, (a v != b v)=splitMask s v) →
      ∃ v, splitMask s v=true ∧
        positiveHit (x (edges v).1) (x (edges v).2) (a v) -
          positiveHit (x (edges v).1) (x (edges v).2) (b v) = -1 := by
  obtain ⟨h,he⟩ := placed
  have order (v : Fin 6) : ∃ r : Bool, edges v =
      ((if r then (simplex v).swap else simplex v).map h h) := by
    rcases he v with f|r
    · exact ⟨false,f⟩
    · exact ⟨true,r⟩
  choose rev hrev using order
  obtain ⟨s,hs⟩ := negative_split rev
  refine ⟨s,fun x cut a b valid outer => ?_⟩
  let y : Fin 4 → Bool := x ∘ h
  have same (v : Fin 6) : crosses y v=splitMask s v := by
    rw [←cut v,hrev]
    cases rev v
    · rfl
    · exact (by decide : ∀ p q : Bool,(p != q)=(q != p)) _ _
  obtain ⟨v,hv,bad⟩ := hs y same a valid
  refine ⟨v,hv,?_⟩
  have forward : x (edges v).1=a v := by
    rw [hrev]
    exact bad
  have check : ∀ p q a b : Bool, (p != q)=true → (a != b)=true → p=a →
      positiveHit p q a-positiveHit p q b = -1 := by decide
  exact check _ _ _ _ ((cut v).trans hv) ((outer v).trans hv) forward

end Levine.Tetrahedron
