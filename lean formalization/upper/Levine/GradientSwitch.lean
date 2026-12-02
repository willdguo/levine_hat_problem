import Levine.GradientCycle

/-! Switching the sign of a row or a column adds its vertex bit to the
sign bit on every incident cell. A family of cycle equations determines
a sign matrix up to switching once those equations span the annihilator
of the switching map. Both the equations and the rank condition depend
only on the binary support. -/

namespace Levine.GradientSwitch

open Anchor
open scoped BigOperators Classical

def character (b : Bit) : ℤ := if b = 0 then 1 else -1

theorem character_add : ∀ a b : Bit, character (a+b) = character a * character b := by decide

theorem character_injective : Function.Injective character := by decide

theorem character_sum {I : Type*} (s : Finset I) (f : I → Bit) :
    character (∑ t ∈ s, f t) = ∏ t ∈ s, character (f t) := by
  classical
  induction s using Finset.induction_on with
  | empty => rfl
  | insert i s hi ih => simp only [Finset.sum_insert hi, Finset.prod_insert hi, character_add, ih]

def exponent (a : ℤ) : Bit := if a < 0 then 1 else 0

theorem character_exponent {a : ℤ} (h : |a| = 1) : character (exponent a) = a := by
  by_cases ha : a < 0
  · rw [abs_of_neg ha] at h
    have e : a = -1 := by omega
    subst a
    decide
  · rw [abs_of_nonneg (le_of_not_gt ha)] at h
    subst a
    decide

def switch {R C E : Type*} (left : E → R) (right : E → C) :
    ((R ⊕ C) → Bit) →ₗ[Bit] (E → Bit) :=
  LinearMap.pi fun e => (LinearMap.proj (.inl (left e)) : ((R ⊕ C) → Bit) →ₗ[Bit] Bit) +
    LinearMap.proj (.inr (right e))

def equation {E : Type*} {k : ℕ} (u v : Fin k → E) : Module.Dual Bit (E → Bit) :=
  ∑ t, ((LinearMap.proj (u t) : Module.Dual Bit (E → Bit)) + LinearMap.proj (v t))

theorem equation_apply {E : Type*} {k : ℕ} (u v : Fin k → E) (x : E → Bit) :
    equation u v x = ∑ t, (x (u t) + x (v t)) := by simp [equation, LinearMap.sum_apply]

theorem equation_of_products {E : Type*} {k : ℕ} (u v : Fin k → E) (A B : E → ℤ)
    (hA : ∀ e, |A e| = 1) (hB : ∀ e, |B e| = 1)
    (equal : (∏ t, A (u t) * A (v t)) = ∏ t, B (u t) * B (v t)) :
    equation u v (exponent ∘ A) = equation u v (exponent ∘ B) := by
  apply character_injective
  simp only [equation_apply, character_sum, character_add, Function.comp_apply,
    character_exponent (hA _), character_exponent (hB _), equal]

/-- Each vertex is assigned a list of cells on a path to a root. The
sum of their signs will be the vertex switch. -/
def path {E : Type*} (cells : List E) : Module.Dual Bit (E → Bit) :=
  (cells.map fun e => (LinearMap.proj e : Module.Dual Bit (E → Bit))).sum

def fundamental {R C E : Type*} (left : E → R) (right : E → C)
    (rows : R → List E) (cols : C → List E) (e : E) : Module.Dual Bit (E → Bit) :=
  LinearMap.proj e + path (rows (left e)) + path (cols (right e))

/-- To check the spanning condition, one can provide a decomposition of
each fundamental cycle into the chosen induced cycles. These identities
alone verify the proposed paths, including in disconnected supports. -/
theorem spans_of_paths {R C E I : Type*} [Finite E] (left : E → R) (right : E → C)
    (rows : R → List E) (cols : C → List E) (q : I → Module.Dual Bit (E → Bit))
    (splits : E → List I)
    (verify : ∀ e, fundamental left right rows cols e = ((splits e).map q).sum) :
    (LinearMap.range (switch left right)).dualAnnihilator ≤ Submodule.span Bit (Set.range q) := by
  classical
  letI := Fintype.ofFinite E
  let V := LinearMap.range (switch left right)
  let W := Submodule.span Bit (Set.range q)
  have sums (l : List I) : (l.map q).sum ∈ W := by
    induction l with
    | nil => exact W.zero_mem
    | cons a l ih => exact W.add_mem (Submodule.subset_span ⟨a, rfl⟩) ih
  have includes : W.dualCoannihilator ≤ V := by
    intro x hx
    let f : R ⊕ C → Bit := Sum.elim (fun r => path (rows r) x) (fun c => path (cols c) x)
    refine ⟨f, ?_⟩
    funext e
    have mem : fundamental left right rows cols e ∈ W := (verify e) ▸ sums (splits e)
    have zero := (Submodule.mem_dualCoannihilator x).mp hx _ mem
    change (x e + path (rows (left e)) x) + path (cols (right e)) x = 0 at zero
    change path (rows (left e)) x + path (cols (right e)) x = x e
    exact (by decide : ∀ a b c : Bit, a+b+c=0 → b+c=a) _ _ _ zero
  intro f hf
  change f ∈ W
  rw [← Subspace.dualCoannihilator_dualAnnihilator_eq (W := W)]
  exact (W.dualCoannihilator.mem_dualAnnihilator f).mpr fun x hx => (V.mem_dualAnnihilator f).mp hf x (includes hx)

/-- Equality of two path or cycle equations reduces to their evaluations
on the individual support cells. -/
theorem equal_on_cells {E : Type*} [Fintype E] [DecidableEq E] (p q : Module.Dual Bit (E → Bit))
    (cells : ∀ e, p (Pi.single e 1) = q (Pi.single e 1)) : p=q := by
  apply (Pi.basisFun Bit E).ext
  simpa only [Pi.basisFun_apply] using cells

/-- Once the specified equations span the cycle relations of a support,
matching those equations gives one simultaneous switch for all cells. -/
theorem recover {R C E : Type*} (left : E → R) (right : E → C)
    (relations : Set (Module.Dual Bit (E → Bit)))
    (complete : (LinearMap.range (switch left right)).dualAnnihilator ≤ Submodule.span Bit relations)
    (a b : E → Bit) (agree : ∀ f ∈ relations, f a = f b) :
    ∃ (s : R → Bit) (t : C → Bit), ∀ e, a e = b e + s (left e) + t (right e) := by
  let V := LinearMap.range (switch left right)
  let D := LinearMap.ker (Module.Dual.eval Bit (E → Bit) (a+b))
  have double (x : Bit) : x+x = 0 := (by decide : ∀ y : Bit, y+y=0) x
  have gen : Submodule.span Bit relations ≤ D := by
    apply Submodule.span_le.mpr
    intro f hf
    change f (a+b) = 0
    rw [map_add, agree f hf, double]
  have image : a+b ∈ V := by
    apply (Subspace.forall_mem_dualAnnihilator_apply_eq_zero_iff V _).mp
    intro f hf
    exact gen (complete hf)
  obtain ⟨z, hz⟩ := image
  refine ⟨fun r => z (.inl r), fun c => z (.inr c), fun e => ?_⟩
  have h := congrFun hz e
  change z (.inl (left e)) + z (.inr (right e)) = a e + b e at h
  rw [add_assoc, h]
  calc
    a e = a e + (b e + b e) := by rw [double, add_zero]
    _ = b e + (a e + b e) := by abel

/-- Two unit-valued matrices with matching signed cycle products differ
only by independent row and column signs on the entire support. -/
theorem signs {R C E I : Type*} (left : E → R) (right : E → C)
    (size : I → ℕ) (u v : ∀ i, Fin (size i) → E) (A B : E → ℤ)
    (hA : ∀ e, |A e| = 1) (hB : ∀ e, |B e| = 1)
    (complete : (LinearMap.range (switch left right)).dualAnnihilator ≤
      Submodule.span Bit (Set.range fun i => equation (u i) (v i)))
    (equal : ∀ i, (∏ t, A (u i t) * A (v i t)) = ∏ t, B (u i t) * B (v i t)) :
    ∃ (s : R → Bit) (t : C → Bit), ∀ e, A e = character (s (left e)) * B e * character (t (right e)) := by
  have same (f : Module.Dual Bit (E → Bit)) (hf : f ∈ Set.range fun i => equation (u i) (v i)) :
      f (exponent ∘ A) = f (exponent ∘ B) := by
    obtain ⟨i, rfl⟩ := hf
    exact equation_of_products _ _ _ _ hA hB (equal i)
  obtain ⟨s, t, h⟩ := recover left right _ complete _ _ same
  refine ⟨s, t, fun e => ?_⟩
  have hh := congrArg character (h e)
  simp only [Function.comp_apply, character_add, character_exponent (hA _), character_exponent (hB _)] at hh
  rw [hh, mul_comm (B e)]

end Levine.GradientSwitch
