import Levine.Quotient.Descent
import Levine.Quotient.Symmetry
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

/-! Hyperplane descent for arbitrary subspaces of the eleven-dimensional
quotient. A layer certificate only needs to consider the 2048 possible
one-vector extensions of each stored representative. -/

namespace Levine.SpaceCensus

open Anchor Quotient QuotientSymmetry Finset
open scoped BigOperators Classical

abbrev Space := Submodule Bit Q
abbrev BasisChange := Four ≃ₗ[Bit] Four

noncomputable def mass (W : Space) : ℤ := ∑ q : W, leader q.val
def Admissible (W : Space) : Prop := 2*mass W < 7*(Nat.card W : ℤ)

def extend (U : Space) (v : Q) : Space := U ⊔ Submodule.span Bit {v}

theorem mem_extend (U : Space) (v x : Q) : x ∈ extend U v ↔ x∈U ∨ ∃ a∈U, x=a+v := by
  constructor
  · rintro h
    obtain ⟨a,ha,b,hb,rfl⟩ := Submodule.mem_sup.mp h
    obtain ⟨s,rfl⟩ := Submodule.mem_span_singleton.mp hb
    rcases bit_cases s with rfl | rfl <;> simp [ha]
  · rintro (h | ⟨a,ha,rfl⟩)
    · exact (le_sup_left : U ≤ extend U v) h
    · exact Submodule.mem_sup.mpr ⟨a,ha,v,Submodule.mem_span_singleton_self v,rfl⟩

theorem rank_extend (U : Space) (v : Q) (hv : v∉U) :
    Module.finrank Bit (extend U v) = Module.finrank Bit U + 1 := by
  have hn : v ≠ 0 := fun h => hv (h ▸ U.zero_mem)
  have hd : U ⊓ Submodule.span Bit {v} = ⊥ := by
    apply eq_bot_iff.mpr
    intro x hx
    obtain ⟨s,rfl⟩ := Submodule.mem_span_singleton.mp hx.2
    rcases bit_cases s with rfl | rfl
    · simp
    · exact False.elim (hv (by simpa using hx.1))
  have h := Submodule.finrank_sup_add_finrank_inf_eq U (Submodule.span Bit {v})
  have hz : Module.finrank Bit ↥(U ⊓ Submodule.span Bit {v}) = 0 := Submodule.finrank_eq_zero.mpr hd
  rw [hz,add_zero,finrank_span_singleton hn] at h
  exact h

private def functional {d : ℕ} (a : Cube d) : Cube d →ₗ[Bit] Bit :=
  ∑ i, a i • LinearMap.proj i

private theorem functional_apply {d : ℕ} (a x : Cube d) : functional a x = dot a x := by
  simp [functional,dot,smul_eq_mul]

private theorem functional_ne {d : ℕ} {a : Cube d} (ha : a ≠ 0) : functional a ≠ 0 := by
  intro hz
  apply ha
  funext i
  let b : Cube d := fun j => if j=i then 1 else 0
  have h := DFunLike.congr_fun hz b
  simpa [functional_apply,dot,b,mul_ite] using h

private theorem sum_kernel {d : ℕ} (a : Cube d) (f : Cube d → ℤ) :
    (∑ x, if dot a x=0 then f x else 0) = ∑ z : LinearMap.ker (functional a), f z.val := by
  rw [← sum_filter]
  apply Finset.sum_subtype
  intro x
  simp [LinearMap.mem_ker,functional_apply]

/-- Every admissible space of dimension one higher really is an extension
of an admissible predecessor. The witness belongs to the actual space. -/
theorem admissible_parent (W : Space) (d : ℕ) (hr : Module.finrank Bit W=d+1) (hW : Admissible W) :
    ∃ (U : Space) (v : Q), Module.finrank Bit U=d ∧ Admissible U ∧ v∉U ∧ extend U v=W := by
  let e := LinearEquiv.ofFinrankEq (R := Bit) (Cube (d+1)) W (by simp [Cube,hr])
  let E := W.subtype.comp e.toLinearMap
  let w (x : Cube (d+1)) := leader (E x)
  have hm : 2*(∑ x, w x) < 7*(Fintype.card (Cube (d+1)) : ℤ) := by
    have hs : (∑ x, w x) = mass W := e.toEquiv.sum_comp (fun q : W => leader q.val)
    rw [hs,Fintype.card_congr e.toEquiv]
    simpa only [Admissible,Nat.card_eq_fintype_card] using hW
  obtain ⟨a,ha,h⟩ := below_cutoff_hyperplane w (by simp [w,show leader 0 = 0 by decide]) hm
  let K := LinearMap.ker (functional a)
  let U := K.map E
  have hE : Function.Injective E := Subtype.val_injective.comp e.injective
  let ek := Submodule.equivMapOfInjective E hE K
  have hd : Module.finrank Bit U=d := by
    have hk := Module.Dual.finrank_ker_add_one_of_ne_zero (functional_ne ha)
    change Module.finrank Bit K + 1 = _ at hk
    rw [show Module.finrank Bit (Cube (d+1)) = d+1 by simp [Cube]] at hk
    rw [← ek.finrank_eq]
    omega
  have hU : Admissible U := by
    rw [sum_kernel,sum_kernel] at h
    have hs : (∑ z : K, w z.val) = mass U := ek.toEquiv.sum_comp (fun q : U => leader q.val)
    rw [hs] at h
    have hc : Fintype.card K = Fintype.card U := Fintype.card_congr ek.toEquiv
    unfold Admissible
    rw [Nat.card_eq_fintype_card,← hc]
    simpa only [sum_const,card_univ,nsmul_eq_mul,mul_one] using h
  have sub : U≤W := by rintro _ ⟨x,_,rfl⟩; exact (e x).2
  have hnot : ¬W≤U := by intro hh; have he := le_antisymm hh sub; rw [he,hd] at hr; omega
  obtain ⟨v,hvW,hv⟩ := Set.not_subset.mp hnot
  refine ⟨U,v,hd,hU,hv,Submodule.eq_of_le_of_finrank_eq ?_ ?_⟩
  · exact sup_le sub (Submodule.span_le.mpr (by simpa using hvW))
  · rw [rank_extend U v hv,hd,hr]

def move (e : BasisChange) (W : Space) : Space := W.map (action e)

def Orbit (U W : Space) : Prop := ∃ e : BasisChange, move e U=W

theorem move_mem (e : BasisChange) (W : Space) (q : Q) : action e q ∈ move e W ↔ q∈W := by
  constructor
  · rintro ⟨p,hp,he⟩
    exact (actionEquiv e).injective he ▸ hp
  · intro h; exact ⟨q,h,rfl⟩

theorem move_extend (e : BasisChange) (W : Space) (q : Q) :
    move e (extend W q) = extend (move e W) (action e q) := by
  simp [move,extend,Submodule.map_sup,Submodule.map_span]

theorem move_move (e f : BasisChange) (U : Space) : move f (move e U) = move (f.trans e) U := by
  ext q
  constructor
  · rintro ⟨y,⟨x,hx,rfl⟩,rfl⟩
    exact ⟨x,hx,(action_comp e f x).symm⟩
  · rintro ⟨x,hx,rfl⟩
    exact ⟨action e x,⟨x,hx,rfl⟩,action_comp e f x⟩

theorem orbit_refl (U : Space) : Orbit U U := by
  refine ⟨LinearEquiv.refl Bit Four,?_⟩
  have he : action (LinearEquiv.refl Bit Four) = LinearMap.id := LinearMap.ext action_refl
  simp [move,he]

theorem orbit_trans {U V W : Space} (a : Orbit U V) (b : Orbit V W) : Orbit U W := by
  obtain ⟨e,rfl⟩ := a
  obtain ⟨f,rfl⟩ := b
  exact ⟨f.trans e,(move_move e f U).symm⟩

theorem admissible_move (e : BasisChange) (W : Space) : Admissible (move e W) ↔ Admissible W := by
  let E := Submodule.equivMapOfInjective (action e) (actionEquiv e).injective W
  have hm : mass W = mass (move e W) := by
    have h := E.toEquiv.sum_comp (fun q : move e W => leader q.val)
    change (∑ q : W, leader (action e q.val)) = _ at h
    simpa only [mass,leader_action] using h
  have hc : Nat.card W = Nat.card (move e W) := Nat.card_congr E.toEquiv
  unfold Admissible
  rw [← hm,← hc]

def Covers (d : ℕ) (roster : List Space) : Prop :=
  ∀ W : Space, Module.finrank Bit W=d → Admissible W → ∃ V∈roster, Orbit V W

/-- One checked orbit among the candidates suffices for every extension
of every stored representative. -/
def Step (old next : List Space) : Prop :=
  ∀ U∈old, ∀ v : Q, v∉U → Admissible (extend U v) →
    ∃ V∈next, Orbit V (extend U v)

theorem layer_sound {d : ℕ} {old next : List Space} (hc : Covers d old) (hs : Step old next) :
    Covers (d+1) next := by
  intro W hr hw
  obtain ⟨U,v,hd,hu,hv,rfl⟩ := admissible_parent W d hr hw
  obtain ⟨T,ht,e,rfl⟩ := hc U hd hu
  let q := action e.symm v
  have he : action e q=v := (actionEquiv e).apply_symm_apply v
  have hq : q∉T := fun h => hv (he ▸ (move_mem e T q).mpr h)
  have hco : move e (extend T q) = extend (move e T) v := by rw [move_extend,he]
  obtain ⟨V,hV,hO⟩ := hs T ht q hq ((admissible_move e _).mp (hco ▸ hw))
  exact ⟨V,hV,orbit_trans hO ⟨e,hco⟩⟩

theorem base_cover : Covers 0 [⊥] := by
  intro W hr _
  have he : W=⊥ := Submodule.finrank_eq_zero.mp hr
  subst W
  exact ⟨⊥,by simp,orbit_refl _⟩

theorem sound (rosters : ℕ → List Space) (h0 : Covers 0 (rosters 0))
    (hstep : ∀ d, Step (rosters d) (rosters (d+1))) (d : ℕ) : Covers d (rosters d) := by
  induction d with
  | zero => exact h0
  | succ d ih => exact layer_sound ih (hstep d)

end Levine.SpaceCensus
