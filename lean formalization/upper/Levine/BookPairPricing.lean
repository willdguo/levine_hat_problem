import Levine.BookPairTransport
import Levine.SevenProductOldEdges

/-! The normalized book calculation uses integer scores in units of one
ninety-sixth. A change of coordinates permutes the eight test arrows,
possibly reverses individual arrows, and may complement all input bits.
These operations preserve the total price inequality. -/

namespace Levine.BookPair

open Anchor CutSpace FiniteGame SevenProduct Finset
open scoped BigOperators Classical

set_option maxRecDepth 8192
set_option maxHeartbeats 1500000

def Diagram.groupAmount (D : Diagram) {m : ℕ} (v : Pricing m)
    (j : Fin v.groups) (w : Word m) (i : State) : ℤ :=
  ∑ u, if v.part u=j then
    (indicator (w (v.edges u).1)-indicator (w (v.edges u).2))*sign D.axis u i else 0

def Diagram.groupScore (D : Diagram) {m : ℕ} (e : Fin D.count ↪ Fin m) (v : Pricing m)
    (j : Fin v.groups) (w : Word m) (i : State) : ℤ :=
  96*D.groupAmount v j w i+(v.price j:ℤ)*D.raw (restrict e w) i

def Diagram.groupSupport (D : Diagram) {m : ℕ} (e : Fin D.count ↪ Fin m) (v : Pricing m)
    (j : Fin v.groups) (w : Word m) : ℤ :=
  univ.sup' univ_nonempty (D.groupScore e v j w)

def Diagram.priceBudget (D : Diagram) {m : ℕ} (e : Fin D.count ↪ Fin m) (v : Pricing m) : Prop :=
  2 ≤ ∑ j,v.price j ∧
  (∑ j,(5*(∑ w,D.groupSupport e v j w)-1344*(v.price j:ℤ)*inputCount m)) ≤
    1536*(inputCount m:ℤ)

/-- The test arrows may use any of the input hats. Only their two
endpoints must differ. -/
def Diagram.Priced (D : Diagram) : Prop :=
  ∀ m (e : Fin D.count ↪ Fin m) (ed : Square → Fin m × Fin m),
    (∀ u,(ed u).1≠(ed u).2) → ∃ v : Pricing m,v.edges=ed ∧ D.priceBudget e v

private theorem edge_difference {I : Type*} (w : I → Bool) (edge : I × I) (r b : Bool) :
    indicator (flipped b (w (swapEnds (r != b) edge).1)) -
      indicator (flipped b (w (swapEnds (r != b) edge).2)) =
    (if r then (-1:ℤ) else 1)*(indicator (w edge.1)-indicator (w edge.2)) := by
  cases r <;> cases b <;> cases h : w edge.1 <;> cases k : w edge.2 <;>
    simp [swapEnds,flipped,indicator,h,k]

private theorem ends_differ {I : Type*} {e : I × I} (h : e.1≠e.2) (b : Bool) :
    (swapEnds b e).1≠(swapEnds b e).2 := by
  cases b
  · exact h
  · exact Ne.symm h

private def Realizes.edges {D : Diagram} {d m : ℕ} {p q : Word m → Code → ℤ}
    (R : Realizes D d p q) (ed : Square → Fin m × Fin m) (u : Square) : Fin m × Fin m :=
  swapEnds (R.reversed u != R.complement) (ed (R.slots u))

private def Realizes.undo {D : Diagram} {d m : ℕ} {p q : Word m → Code → ℤ}
    (R : Realizes D d p q) (ed : Square → Fin m × Fin m) (v : Pricing m) : Pricing m where
  groups := v.groups
  part u := v.part (R.slots.symm u)
  price := v.price
  edges := ed

private theorem Realizes.amount_eq {D : Diagram} {d m : ℕ} {p q : Word m → Code → ℤ}
    (R : Realizes D d p q) (ed : Square → Fin m × Fin m) (v : Pricing m)
    (same : v.edges=R.edges ed) (j : Fin v.groups) (w : Word m) (i : State) :
    (R.undo ed v).amount j w i =
      D.groupAmount v j (fun t => flipped R.complement (w t)) (R.frequency i) := by
  unfold Pricing.amount Diagram.groupAmount
  rw [←R.slots.sum_comp]
  apply Finset.sum_congr rfl
  intro u _
  simp only [undo,Equiv.symm_apply_apply,same,edges,R.sign_eq,edge_difference]
  split
  · ring
  · rfl

private theorem Realizes.support_le {D : Diagram} {d m : ℕ} {p q : Word m → Code → ℤ}
    (R : Realizes D d p q) (ed : Square → Fin m × Fin m) (v : Pricing m)
    (same : v.edges=R.edges ed) (j : Fin v.groups) (w : Word m) :
    6*(R.undo ed v).support d p q j w ≤
      d*D.groupSupport R.hats v j (fun t => flipped R.complement (w t)) := by
  let v' := R.undo ed v
  let y : Word m := fun t => flipped R.complement (w t)
  obtain ⟨i,_,hi⟩ := Finset.exists_mem_eq_sup' univ_nonempty
    (fun i : State => 16*(d:ℤ)*v'.amount j w i+7*(v.price j:ℤ)*(p w (first i)+q w (second i)))
  change 6*(univ.sup' univ_nonempty (fun i : State =>
    16*(d:ℤ)*v'.amount j w i+7*(v.price j:ℤ)*(p w (first i)+q w (second i)))) ≤ _
  rw [hi]
  have a := R.amount_eq ed v same j w i
  change v'.amount j w i=D.groupAmount v j y (R.frequency i) at a
  rw [a]
  have raw := R.score_eq w i
  change 42*(p w (first i)+q w (second i))=d*D.raw (restrict R.hats y) (R.frequency i) at raw
  calc
    _ = (d:ℤ)*D.groupScore R.hats v j y (R.frequency i) := by
      unfold Diagram.groupScore
      linear_combination (v.price j:ℤ)*raw
    _ ≤ d*D.groupSupport R.hats v j y :=
      mul_le_mul_of_nonneg_left (Finset.le_sup' (f:=D.groupScore R.hats v j y)
        (mem_univ (R.frequency i))) (Int.natCast_nonneg d)

private theorem sum_flipped {m : ℕ} (b : Bool) (f : Word m → ℤ) :
    (∑ w : Word m,f (fun t => flipped b (w t))) = ∑ w,f w := by
  cases b
  · rfl
  · exact (flipEquiv m).sum_comp f

/-- A normalized partition supplies the physical price for each
assignment of the eight directed test arrows, including arrows on
hats outside both books. The physical and normalized scales differ
by a factor of six. -/
theorem Realizes.price_of_priced {D : Diagram} {d m : ℕ} {p q : Word m → Code → ℤ}
    (R : Realizes D d p q) (priced : D.Priced) (ed : Square → Fin m × Fin m)
    (distinct : ∀ u,(ed u).1≠(ed u).2) :
    ∃ v : Pricing m,v.edges=ed ∧ v.Passes d p q := by
  obtain ⟨v,same,mass,budget⟩ := priced m R.hats (R.edges ed)
    (fun u => ends_differ (distinct (R.slots u)) _)
  refine ⟨R.undo ed v,rfl,mass,?_⟩
  let v' := R.undo ed v
  have group (j : Fin v.groups) :
      6*(∑ w : Word m,v'.support d p q j w) ≤ d*∑ w : Word m,D.groupSupport R.hats v j w := by
    have h := Finset.sum_le_sum (s:=univ) (fun w _ => R.support_le ed v same j w)
    simpa only [←Finset.mul_sum,sum_flipped] using h
  have term (j : Fin v.groups) :
      6*(5*(∑ w,v'.support d p q j w)-224*(v.price j:ℤ)*d*inputCount m) ≤
        d*(5*(∑ w,D.groupSupport R.hats v j w)-1344*(v.price j:ℤ)*inputCount m) := by
    linarith only [group j]
  have total := Finset.sum_le_sum (s:=univ) (fun j _ => term j)
  simp only [←Finset.mul_sum] at total
  have checked := mul_le_mul_of_nonneg_left budget (Int.natCast_nonneg d)
  change (∑ j : Fin v.groups,(5*(∑ w,v'.support d p q j w)-224*(v.price j:ℤ)*d*inputCount m)) ≤ _
  apply (le_of_mul_le_mul_left ?_ (by decide : (0:ℤ)<6))
  exact (total.trans checked).trans_eq (by ring)

end Levine.BookPair
