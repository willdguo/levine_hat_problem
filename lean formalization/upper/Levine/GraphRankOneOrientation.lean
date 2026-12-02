import Levine.GraphRankOneUnsigned

/-! Adding one formal character to all labels and optionally reversing
every edge sets five selected orientation bits to zero. The remaining ten
bits retain all possible signed diagrams. -/

namespace Levine.GraphPrice

open Anchor CutSpace QuotientBridge FiniteGame GraphRelabel

def pivot : Fin 5 → Slot := ![0,1,2,3,7]
def freeSlot : Fin 10 → Slot := ![4,5,6,8,9,10,11,12,13,14]
def freeIndex : Slot → Option (Fin 10) :=
  ![none,none,none,none,some 0,some 1,some 2,none,some 3,some 4,some 5,some 6,some 7,some 8,some 9]

def orientation (w : ℕ) (v : Slot) : Bool :=
  match freeIndex v with
  | some j => w.testBit j.val
  | none => false

theorem normalize_orientation {k n : ℕ} (R : Row k) (e : Fin k ↪ Fin n) (i j : Point → Fin n)
    (o : Slot → Bool) (he : R.realized e i j o) (f : Word n → Four →ₗ[Bit] Bit)
    (hh : High i j f) : ∃ (w : Fin 1024) (a b : Point → Fin n) (g : Word n → Four →ₗ[Bit] Bit),
      R.realized e a b (orientation w.val) ∧ High a b g := by
  obtain ⟨t,d,ht⟩ := (by decide : ∀ p : Fin 5 → Bool, ∃ (t : Four) (d : Bool), ∀ i,
    (member t (numbered (pivot i)) != d) = p i) (o ∘ pivot)
  let c : Change := ⟨LinearEquiv.refl Bit Four,t,d⟩
  let z : Slot → Bool := fun v ↦ o v != c.swap (numbered v)
  let w := visible 10 (z ∘ freeSlot)
  have hz (v : Slot) : orientation w.val v = z v := by
    cases h : freeIndex v with
    | none =>
      obtain ⟨m,rfl⟩ := (by decide : ∀ v : Slot, freeIndex v = none → ∃ i, pivot i = v) v h
      simp only [orientation,h,z,Change.swap,c,ht,Function.comp_apply]
      cases o (pivot m) <;> decide
    | some a =>
      obtain rfl := (by decide : ∀ v j, freeIndex v = some j → freeSlot j = v) v a h
      simpa only [orientation,h,w,visible,Equiv.coe_fn_mk,Function.comp_apply] using
        binary_bit (z ∘ freeSlot) a
  refine ⟨w,c.head i j,c.head j i,c.selector f,?_,high_change c i j f hh⟩
  intro v
  rw [hz]
  have hp := he v
  have hpoint : QuotientSymmetry.points c.basis (numbered v) = numbered v := rfl
  simp only [Change.head,hpoint]
  cases h₁ : o v <;> cases h₂ : c.swap (numbered v) <;>
    simp only [z,h₁,h₂,Bool.false_eq_true,if_false,if_true,Prod.mk.injEq] at hp ⊢ <;> simp [hp]

end Levine.GraphPrice
