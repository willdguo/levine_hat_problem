import Batteries.Tactic.OpenPrivate
import Levine.BookPairDiagramSymmetry

/-! One ticket yields every ticket obtained by a verified symmetry of
the diagram and a permutation of the terms. The two endpoint labels can
be fresh. All fresh labels are fixed by the action on the named hats. -/

namespace Levine.BookPair.PriceSearch.Symmetry
open Anchor CutSpace FiniteGame SevenProduct Finset Books.EdgeSearch
open private sizes from Levine.BookPairGroup
open scoped BigOperators Classical
set_option maxHeartbeats 1200000

variable {k m n : ℕ}

theorem name_lt (s : Equiv.Perm (Fin k)) (h : k ≤ m) {a : ℕ} (ha : a < m) :
    name s a < m := by
  by_cases small : a < k
  · simp only [name, dif_pos small]
    exact (s _).isLt.trans_le h
  · simp only [name, dif_neg small, ha]

private theorem inverse (s : Equiv.Perm (Fin k)) (a : ℕ) :
    name s.symm (name s a) = a := by
  by_cases small : a < k
  · simp only [name, dif_pos small, dif_pos (s ⟨a,small⟩).isLt,
      Fin.eta, Equiv.symm_apply_apply]
  · simp only [name, dif_neg small]

/-- Extend a relabeling of the core by leaving the fresh coordinates fixed. -/
def enlarge (s : Equiv.Perm (Fin k)) (h : k ≤ m) (same : m = n) : Fin m ≃ Fin n where
  toFun i := ⟨name s i.val, same ▸ name_lt s h i.isLt⟩
  invFun j := ⟨name s.symm j.val, name_lt s.symm h (j.isLt.trans_le same.ge)⟩
  left_inv i := Fin.ext (inverse s i.val)
  right_inv j := Fin.ext (inverse s.symm j.val)

variable {D : Diagram} {A : Action D} {ts us : List PrefixEdge}

/-- The source and target tickets may have different term orders. -/
def Linked (A : Action D) (ts us : List PrefixEdge) : Prop :=
  width D ts = width D us ∧ (ts.map (image A A.hats)).Perm us

private theorem score (ok : A.check = true) (link : Linked A ts us)
    (p : ℕ) (w : Word (width D ts)) (i : State) :
    localScore D ts p w i =
      localScore D us p (fun x => w ((enlarge A.hats (core_le D ts) link.1).symm x)) (A.states i) := by
  let e := enlarge A.hats (core_le D ts) link.1
  let v : Word (width D us) := fun x => w (e.symm x)
  have core_eq : SevenProduct.restrict (core D us) v =
      fun j => SevenProduct.restrict (core D ts) w (A.hats.symm j) := by
    funext j
    change w (e.symm (core D us j)) = w (core D ts (A.hats.symm j))
    apply congrArg w
    apply Fin.ext
    change name A.hats.symm j.val = _
    simp [name, j.isLt, core]
  have hit (a : ℕ) (ha : a < width D ts) :
      v (position D us (name A.hats a)) = w (position D ts a) := by
    have hb : name A.hats a < width D us := link.1 ▸ name_lt A.hats (core_le D ts) ha
    have eq : e (position D ts a) = position D us (name A.hats a) := by
      apply Fin.ext
      change name A.hats (a % width D ts) = name A.hats a % width D us
      rw [Nat.mod_eq_of_lt ha, Nat.mod_eq_of_lt hb]
    simp only [v, ← eq, Equiv.symm_apply_apply]
  unfold localScore
  rw [Action.raw ok (SevenProduct.restrict (core D ts) w) i, ← core_eq]
  congr 2
  rw [← (link.2.map _).sum_eq, List.map_map]
  apply congrArg List.sum
  apply List.map_congr_left
  intro t ht
  obtain ⟨l,r⟩ := sizes (D:=D) ht
  simp only [Function.comp_apply, image, Action.signs ok t.slot i]
  change _ = (indicator (v (position D us (name A.hats t.head))) -
    indicator (v (position D us (name A.hats t.tail)))) * _
  rw [hit _ l, hit _ r]

theorem transfer (ok : A.check = true) (link : Linked A ts us)
    {p : ℕ} {cap : ℤ} (paid : Supported D us p cap) :
    Supported D ts p cap := by
  let e := enlarge A.hats (core_le D ts) link.1
  let E : Word (width D ts) ≃ Word (width D us) := Equiv.arrowCongr e (Equiv.refl _)
  have upper : (∑ w, localSupport D ts p w) ≤ ∑ v, localSupport D us p v := by
    rw [← Equiv.sum_comp E]
    apply Finset.sum_le_sum
    intro w _
    apply Finset.sup'_le
    intro i _
    rw [score ok link p w i]
    exact Finset.le_sup' (f := localScore D us p (E w)) (mem_univ (A.states i))
  refine ⟨paid.1, ?_⟩
  have q := congrArg inputCount link.1
  rw [q]
  apply le_trans _ paid.2
  exact mul_le_mul_of_nonneg_left (sub_le_sub (mul_le_mul_of_nonneg_left upper (by decide)) le_rfl)
    (by decide : (0:ℤ) ≤ unit)

end Levine.BookPair.PriceSearch.Symmetry
