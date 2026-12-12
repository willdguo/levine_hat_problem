import Levine.PhysicalMinorPacked
import Levine.GraphRelabel
import Levine.GraphicSystematic

/-! A certificate can supply the same systematic binary basis for many
labels of a cut space. Check the rows on actual cuts and verify that
the pivots determine the entire cut space. The action on the fifteen
positions must be induced by an invertible linear map of all four bits. -/
namespace Levine.PhysicalBasis

open Anchor CutSpace FiniteGame QuotientBridge QuotientSymmetry
open GraphRelabel GradientMask PhysicalCutMasks SpaceCensus
open scoped BigOperators

structure Form (d : ℕ) where
  pivots : Fin d → Fin 15
  rows : Fin d → ℕ

def Form.edge {d : ℕ} (b : Form d) (j : Fin d) := numbered (b.pivots j)

def Form.valid {d : ℕ} (b : Form d) :=
  decide (∀ i j, (b.rows i).testBit (b.pivots j).val = decide (i = j))

def Form.Safe {d : ℕ} (a : Form d) : Prop :=
  ∀ {n : ℕ} (i j : Point → Fin n) (b : Module.Basis (Fin d) Bit (LinearMap.range (cutMap i j))),
    (∀ t k, (b t).val (a.edge k) = if t=k then 1 else 0) →
    (∀ t, signBits (a.rows t) = (b t).val) →
    ∀ f : Word n → Four →ₗ[Bit] Bit, ¬ High i j f

theorem Form.rejects {d n : ℕ} (a : Form d) (valid : a.valid = true) (safe : a.Safe)
    (i j : Point → Fin n) (real : ∀ t, signBits (a.rows t) ∈ LinearMap.range (cutMap i j))
    (det : GraphicMinor.Determines i j a.edge) (f : Word n → Four →ₗ[Bit] Bit) :
    ¬ High i j f := by
  let S := LinearMap.range (cutMap i j)
  let read : S →ₗ[Bit] (Fin d → Bit) :=
    LinearMap.pi fun t => (LinearMap.proj (a.edge t)).comp S.subtype
  let row : Fin d → S := fun t => ⟨_,real t⟩
  have inj : Function.Injective read := by
    apply LinearMap.ker_eq_bot.mp
    apply eq_bot_iff.mpr
    intro x hx
    exact Subtype.ext (det x.val x.property fun t => congrFun (show read x = 0 from hx) t)
  have sys (t k : Fin d) : (row t).val (a.edge k) = if t=k then 1 else 0 := by
    have bit := of_decide_eq_true valid t k
    simp [row, Form.edge, signBits, cutBits, bit]
  have coord (t : Fin d) : read (row t) = Pi.basisFun Bit (Fin d) t := by
    rw [Pi.basisFun_apply]
    funext k
    change (row t).val (a.edge k) = _
    rw [sys, Pi.single_apply]
    simp [eq_comm]
  have top : LinearMap.range read = ⊤ := by
    apply top_unique
    rw [← (Pi.basisFun Bit (Fin d)).span_eq]
    apply Submodule.span_le.mpr
    rintro _ ⟨t,rfl⟩
    exact ⟨row t,coord t⟩
  let e := LinearEquiv.ofBijective read ⟨inj,LinearMap.range_eq_top.mp top⟩
  let b := (Pi.basisFun Bit (Fin d)).map e.symm
  have same (t : Fin d) : b t = row t := by
    change e.symm (Pi.basisFun Bit (Fin d) t) = row t
    rw [← coord]
    exact e.symm_apply_apply _
  apply safe i j b _ _ f
  · intro t k
    rw [same]
    exact sys t k
  · intro t
    rw [same]

abbrev Move := Fin 15 → Fin 15

def send (p : Move) (v : Four) : Four :=
  if h : v = 0 then 0 else (numbered (p (numbered.symm ⟨v,h⟩))).val

def linear (p : Move) : Bool := decide (∀ u v, send p (u+v) = send p u + send p v)

theorem realize (p : Move) (ok : linear p = true) :
    ∃ e : Four ≃ₗ[Bit] Four, ∀ x, points e (numbered x) = numbered (p x) := by
  let L : Four →ₗ[Bit] Four := {
    toFun := send p
    map_add' := of_decide_eq_true ok
    map_smul' := by
      intro t x
      rcases (by decide : ∀ t : Bit, t=0 ∨ t=1) t with rfl | rfl
      · simp [send]
      · simp }
  have inj : Function.Injective L := by
    apply LinearMap.ker_eq_bot.mp
    apply eq_bot_iff.mpr
    intro x hx
    change send p x = 0 at hx
    by_cases h : x = 0
    · exact h
    · rw [send, dif_neg h] at hx
      exact ((numbered (p (numbered.symm ⟨x,h⟩))).property hx).elim
  let e := LinearEquiv.ofBijective L ⟨inj,Finite.surjective_of_injective inj⟩
  refine ⟨e,fun x => Subtype.ext ?_⟩
  change send p (numbered x).val = _
  rw [send, dif_neg (numbered x).property]
  simp

theorem moved_high {n : ℕ} (e : Four ≃ₗ[Bit] Four)
    {i j : Point → Fin n} {f : Word n → Four →ₗ[Bit] Bit} (high : High i j f) :
    ∃ g, High (i ∘ points e) (j ∘ points e) g := by
  let c : Change := ⟨e,0,false⟩
  refine ⟨c.selector f,?_⟩
  have eq (i j : Point → Fin n) : c.head i j = i ∘ points e := by
    funext v
    simp [Change.head, Change.swap, c, member, dot]
  rw [← eq i j, ← eq j i]
  exact high_change c i j f high

end Levine.PhysicalBasis
