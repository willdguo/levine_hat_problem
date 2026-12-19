import Levine.BookPairPriceSearch

/-! Uniform pricing under changes of diagram coordinates.

A prefix is solved if every placement realizing that prefix admits a
price. A permutation preserving the core scores and slot signs carries
this statement between prefixes. The comparison uses only singleton
words because each raw score is linear in the bit indicators. -/

namespace Levine.BookPair.PriceSearch.Symmetry
open Anchor CutSpace FiniteGame SevenProduct Finset Books.EdgeSearch
open scoped BigOperators Classical
set_option maxHeartbeats 1000000

def impulse {m : ℕ} (i : Fin m) : Word m := fun j => decide (j = i)

private def Expands {m : ℕ} (f : Word m → ℤ) : Prop :=
  ∀ w, f w = ∑ j, indicator (w j) * f (impulse j)

private theorem coordinate {m : ℕ} (a : Fin m) : Expands (fun w => indicator (w a)) := by
  intro w
  rw [Finset.sum_eq_single a]
  · simp [indicator, impulse]
  · intro j _ ne
    simp [indicator, impulse, Ne.symm ne]
  · simp

private theorem plus {m : ℕ} {f g : Word m → ℤ} (a : Expands f) (b : Expands g) :
    Expands (fun w => f w + g w) := by
  intro w
  simp only [mul_add, Finset.sum_add_distrib]
  exact congrArg₂ (· + ·) (a w) (b w)

private theorem minus {m : ℕ} {f g : Word m → ℤ} (a : Expands f) (b : Expands g) :
    Expands (fun w => f w - g w) := by
  intro w
  simp only [mul_sub, Finset.sum_sub_distrib]
  exact congrArg₂ (· - ·) (a w) (b w)

private theorem scale {m : ℕ} (k : ℤ) {f : Word m → ℤ} (a : Expands f) :
    Expands (fun w => k * f w) := by
  intro w
  dsimp only
  rw [a w, Finset.mul_sum]
  exact Finset.sum_congr rfl (fun _ _ => mul_left_comm _ _ _)

private theorem chart {m : ℕ} (C : Chart) (r : Code) :
    Expands (fun w : Word (m+1) => C.score w r) := by
  let summand := fun (t : Fin 7) (w : Word (m+1)) =>
    C.weight t * (
      (indicator (w (C.hat m 1)) - indicator (w (C.hat m (2*(t.val+1))))) * character r (dir t false) +
      (indicator (w (C.hat m 0)) - indicator (w (C.hat m (2*(t.val+1)+1)))) * character r (dir t true))
  have terms (t : Fin 7) : Expands (summand t) := by
    dsimp only [summand]
    apply scale
    apply plus
    · simp_rw [mul_comm _ (character _ _)]
      exact scale _ (minus (coordinate _) (coordinate _))
    · simp_rw [mul_comm _ (character _ _)]
      exact scale _ (minus (coordinate _) (coordinate _))
  intro w
  change (∑ t, summand t w) = ∑ j, indicator (w j) * ∑ t, summand t (impulse j)
  simp only [Finset.mul_sum]
  rw [Finset.sum_comm (s := (univ : Finset (Fin (m+1))))]
  exact Finset.sum_congr rfl (fun t _ => terms t w)

theorem raw_expansion (D : Diagram) (w : Word D.count) (i : State) :
    D.raw w i = ∑ j, indicator (w j) * D.raw (impulse j) i :=
  plus (chart D.left (leftLabel i)) (chart D.right (rightLabel D.axis i)) w

structure Action (D : Diagram) where
  hats : Equiv.Perm (Fin D.count)
  slots : Equiv.Perm Square
  states : State → State

namespace Action
variable {D : Diagram}

def check (A : Action D) : Bool :=
  (List.finRange 32).all fun i =>
    (List.finRange 8).all (fun u => decide (sign D.axis u i = sign D.axis (A.slots u) (A.states i))) &&
    (List.finRange D.count).all (fun j =>
      decide (D.raw (impulse j) i = D.raw (impulse (A.hats j)) (A.states i)))

theorem signs {A : Action D} (ok : A.check = true) (u : Square) (i : State) :
    sign D.axis u i = sign D.axis (A.slots u) (A.states i) := by
  have both := List.all_eq_true.mp ok i (List.mem_finRange i)
  exact of_decide_eq_true (List.all_eq_true.mp (Bool.and_eq_true_iff.mp both).1 u (List.mem_finRange u))

theorem raw {A : Action D} (ok : A.check = true) (w : Word D.count) (i : State) :
    D.raw w i = D.raw (fun j => w (A.hats.symm j)) (A.states i) := by
  have both := List.all_eq_true.mp ok i (List.mem_finRange i)
  have values (j : Fin D.count) : D.raw (impulse j) i = D.raw (impulse (A.hats j)) (A.states i) :=
    of_decide_eq_true (List.all_eq_true.mp (Bool.and_eq_true_iff.mp both).2 j (List.mem_finRange j))
  rw [raw_expansion, raw_expansion D (fun j => w (A.hats.symm j))]
  conv_rhs => rw [← Equiv.sum_comp A.hats]
  exact Finset.sum_congr rfl (fun j _ => by simp only [A.hats.symm_apply_apply, values j])

def pulled {n : ℕ} (A : Action D) (ed : Square → Fin n × Fin n) (v : Pricing n) : Pricing n where
  groups := v.groups
  price := v.price
  part u := v.part (A.slots u)
  edges := ed

theorem budget {A : Action D} (ok : A.check = true) {n : ℕ} (c : Fin D.count ↪ Fin n)
    (ed : Square → Fin n × Fin n) (v : Pricing n) (same : v.edges = fun u => ed (A.slots.symm u))
    (paid : D.priceBudget (A.hats.symm.toEmbedding.trans c) v) : D.priceBudget c (A.pulled ed v) := by
  have amount (j : Fin v.groups) (w : Word n) (i : State) :
      D.groupAmount (A.pulled ed v) j w i = D.groupAmount v j w (A.states i) := by
    unfold Diagram.groupAmount
    conv_rhs => rw [← Equiv.sum_comp A.slots]
    apply Finset.sum_congr rfl
    intro u _
    simp only [pulled, same, A.slots.symm_apply_apply, signs ok u i]
  refine ⟨paid.1, le_trans (Finset.sum_le_sum ?_) paid.2⟩
  intro j _
  apply sub_le_sub _ le_rfl
  apply mul_le_mul_of_nonneg_left _ (by decide : (0:ℤ) ≤ 5)
  apply Finset.sum_le_sum
  intro w _
  apply Finset.sup'_le
  intro i _
  refine le_trans ?_ (Finset.le_sup' (f := D.groupScore (A.hats.symm.toEmbedding.trans c) v j w)
    (mem_univ (A.states i)))
  unfold Diagram.groupScore
  rw [amount, raw ok (SevenProduct.restrict c w) i]
  exact le_rfl

end Action

/-- The price conclusion depends solely on the currently located edges.
No assertion about the order of future slot choices is needed. -/
def Solved (D : Diagram) (m : ℕ) (pre : List PrefixEdge) : Prop :=
  ∀ n (c : Fin D.count ↪ Fin n) (e : Fin m ↪ Fin n) (ed : Square → Fin n × Fin n),
    (∀ u, (ed u).1 ≠ (ed u).2) → Located c e ed pre →
    ∃ v : Pricing n, v.edges = ed ∧ D.priceBudget c v

theorem priced {D : Diagram} (root : Solved D D.count []) : D.Priced :=
  fun n c ed different => root n c c ed different (start c ed)

variable {D : Diagram} {m : ℕ}

def name (s : Equiv.Perm (Fin m)) (a : ℕ) : ℕ :=
  if h : a < m then (s ⟨a,h⟩).val else a

def image (A : Action D) (s : Equiv.Perm (Fin m)) (t : PrefixEdge) : PrefixEdge :=
  ⟨A.slots t.slot, name s t.head, name s t.tail⟩

def Extends (A : Action D) (s : Equiv.Perm (Fin m)) : Prop :=
  ∀ (i : Fin D.count) (j : Fin m), j.val = i.val → (s j).val = (A.hats i).val

theorem transport {A : Action D} (ok : A.check = true) (s : Equiv.Perm (Fin m))
    (extendsCore : Extends A s) (pre : List PrefixEdge)
    (solved : Solved D m (pre.map (image A s))) : Solved D m pre := by
  intro n c e ed different loc
  let c' := A.hats.symm.toEmbedding.trans c
  let e' := s.symm.toEmbedding.trans e
  let ed' := fun u => ed (A.slots.symm u)
  have places : Located c' e' ed' (pre.map (image A s)) := by
    constructor
    · intro i
      obtain ⟨j,hj,eq⟩ := loc.1 (A.hats.symm i)
      exact ⟨s j, by simpa using extendsCore _ j hj, by simpa [e', c'] using eq⟩
    · intro t ht
      obtain ⟨v,hv,rfl⟩ := List.mem_map.mp ht
      obtain ⟨i,j,hi,hj,ei,ej⟩ := loc.2 v hv
      refine ⟨s i,s j,?_,?_,?_,?_⟩
      · simp [image, name, ← hi, i.isLt]
      · simp [image, name, ← hj, j.isLt]
      · simpa [e', ed', image] using ei
      · simpa [e', ed', image] using ej
  obtain ⟨v,same,paid⟩ := solved n c' e' ed' (fun u => different _) places
  exact ⟨A.pulled ed v, rfl, Action.budget ok c ed v same paid⟩

/-- The stabilizer may permute unused slots and fresh hats. Only the
prefix and the next slot must be fixed for this single step. -/
theorem stabilize {A : Action D} (ok : A.check = true) (s : Equiv.Perm (Fin m))
    (extendsCore : Extends A s) {pre : List PrefixEdge} (fixed : pre.map (image A s) = pre)
    {u : Square} (next : A.slots u = u) {a b : ℕ}
    (solved : Solved D m (pre ++ [⟨u,name s a,name s b⟩])) :
    Solved D m (pre ++ [⟨u,a,b⟩]) := by
  apply transport ok s extendsCore
  simpa only [List.map_append, List.map_cons, List.map_nil, fixed, image, next] using solved

end Levine.BookPair.PriceSearch.Symmetry
