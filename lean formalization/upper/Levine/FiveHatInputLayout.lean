import Levine.FiveHatJoint
import Mathlib.Algebra.BigOperators.Expect

/-! Sampling a six-hat union inside an arbitrary finite game. Unused
union slots receive independent fair bits. Swapping the used slots
with their physical hats preserves the joint uniform distribution. -/

namespace Levine.FiveHats.Joint

open FiniteGame Finset
open scoped BigOperators Classical

structure Layout (n : ℕ) where
  site : Vertex → Option (Fin n)
  unique : ∀ u v i, site u = some i → site v = some i → u = v

namespace Layout

variable {n : ℕ} (u : Layout n)

noncomputable def locate (i : Fin n) : Option Vertex :=
  if h : ∃ j, u.site j = some i then some h.choose else none

theorem locate_iff (i : Fin n) (j : Vertex) : u.locate i = some j ↔ u.site j = some i := by
  unfold locate
  split
  next h =>
    simp only [Option.some.injEq]
    exact ⟨fun hj => hj ▸ h.choose_spec,fun he => u.unique _ _ _ h.choose_spec he⟩
  next h =>
    simp only [reduceCtorEq, false_iff]
    exact fun e => h ⟨j,e⟩

noncomputable def mix (x : Word 6) (h : Word n) (i : Fin n) : Bool :=
  (u.locate i).elim (h i) x

noncomputable def rest (x : Word 6) (h : Word n) (j : Vertex) : Bool :=
  (u.site j).elim (x j) h

noncomputable def swap : Word 6 × Word n ≃ Word 6 × Word n :=
  Function.Involutive.toPerm (fun p => (u.rest p.1 p.2,u.mix p.1 p.2)) (by
    intro p
    apply Prod.ext
    · funext j
      cases e : u.site j with
      | none => simp [rest,e]
      | some i => simp [rest,mix,e,(u.locate_iff i j).mpr e]
    · funext i
      cases e : u.locate i with
      | none => simp [mix,e]
      | some j => simp [mix,rest,e,(u.locate_iff i j).mp e])

def orient (r : Bool) (x : Word n) : Word n := if r then FiniteGame.flip x else x

theorem orient_bit (r : Bool) (x : Word n) (i : Fin n) : orient r x i = (x i).xor r := by
  cases r <;> simp [orient,FiniteGame.flip]

noncomputable def sample (r : Bool) (x : Word 6) (h : Word n) : Word n := orient r (u.mix x h)

theorem sample_bit (r : Bool) (x : Word 6) (h : Word n) (j : Vertex) (i : Fin n)
    (hi : u.site j = some i) : u.sample r x h i = (x j).xor r := by
  simp [sample,orient_bit,mix,(u.locate_iff i j).mpr hi]

/-- All the physical words have their original uniform distribution,
even when the fifth hat is shared or there are only five physical hats. -/
theorem average (r : Bool) (f : Word n → ℚ) :
    (∑ x : Word 6, (1/64 : ℚ) * ∑ h : Word n, (Fintype.card (Word n) : ℚ)⁻¹ * f (u.sample r x h)) =
      𝔼 w : Word n, f w := by
  have hc : Fintype.card (Word 6) = 64 := by simp [Word]
  have hn : (Fintype.card (Word n) : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr Fintype.card_ne_zero
  calc
    _ = 𝔼 q : Word 6 × Word n, f (u.sample r q.1 q.2) := by
      rw [Fintype.expect_eq_sum_div_card,Fintype.sum_prod_type,Fintype.card_prod,hc]
      simp only [← Finset.mul_sum, Nat.cast_mul, Nat.cast_ofNat]
      field_simp
    _ = 𝔼 q : Word 6 × Word n, f (orient r q.2) := Fintype.expect_equiv u.swap _ _ (fun _ => rfl)
    _ = 𝔼 w : Word n, f (orient r w) := by
      simp only [Fintype.expect_eq_sum_div_card,Fintype.sum_prod_type,Finset.sum_const,
        Finset.card_univ,nsmul_eq_mul,hc,Fintype.card_prod,Nat.cast_mul,Nat.cast_ofNat]
      field_simp
    _ = _ := by
      cases r
      · rfl
      · exact Fintype.expect_equiv (FiniteGame.flipEquiv n) _ _ (fun _ => rfl)

end Layout
end Levine.FiveHats.Joint
