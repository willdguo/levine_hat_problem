import Levine.Terminal.Model
import Levine.SevenPhysical

/-! Transfer a verified terminal price to actual strategies using the
same conditional distribution for every slot. -/

namespace Levine.Terminal

open Finset Anchor CutSpace QuotientBridge Certificate FiniteGame
open scoped BigOperators Classical

def Model.realizes {k n : ℕ} (m : Model k) (e : Fin k ↪ Fin n) (i j : Point → Fin n) : Prop :=
  ∀ v : Slot, i (numbered v) = e (m.edge v).1 ∧ j (numbered v) = e (m.edge v).2

theorem row_on_physical {k n : ℕ} (m : Model k) (e : Fin k ↪ Fin n)
    (i j : Point → Fin n) (he : m.realizes e i j) (f : Word n → Four →ₗ[Bit] Bit) (t : Slot) :
    expectation (fun _ => (wordCount k : ℚ)⁻¹) (ObservedHats.law e (fun x => SevenPhysical.label (f x)))
        (fun x r => (m.exterior t x r : ℚ)) =
      (↑(∑ v : Point, if member (numbered t).1 v then ∑ x, value i j f x v else 0) : ℚ) / wordCount n := by
  have hcut : ∀ a v : Slot, SevenHat.inside a v = member (numbered a).1 (numbered v) := by decide
  have hp (x : Word n) (v : Slot) :
      m.cost (fun k => x (e k)) (SevenPhysical.label (f x)) v = value i j f x (numbered v) := by
    simp only [Model.cost, phase, value, SevenPhysical.label_sign, (he v).1, (he v).2]
  rw [ObservedHats.expectation_law, div_eq_inv_mul]
  congr 1
  rw [← numbered.sum_comp (fun v => if member (numbered t).1 v then ∑ x, value i j f x v else 0)]
  simp only [Model.exterior, Int.cast_sum, hcut, hp]
  rw [sum_comm]
  apply sum_congr rfl
  intro v _
  split <;> simp_all

/-- Every extension realizing one of the priced terminal records has
exterior at most 16/5, with arbitrary use of input hats outside the graph. -/
theorem Verified.physical_excludes {n : ℕ} (v : Verified) (hn : 0 < n) (g : Strategy n)
    {T : Three →ₗ[Bit] Observations n} (hT : Maximizes (halfRange hn g) T) (y : Observations n)
    (i j : Point → Fin n) (f : Word n → Four →ₗ[Bit] Bit)
    (hr : ∀ w : Point, halfRange hn g ((extend T y) w.1) =
      (↑(∑ x, value i j f x w) : ℝ) / (wordCount n : ℝ))
    (e : Fin v.hats ↪ Fin n) (he : v.model.realizes e i j) :
    Anchor.exterior (halfRange hn g) T y ≤ 16/5 := by
  by_contra! hh
  let p := ObservedHats.law e (fun x => SevenPhysical.label (f x))
  let row := fun t => expectation (fun _ => (wordCount v.hats : ℚ)⁻¹) p
    (fun x r => (v.model.exterior t x r : ℚ))
  let B := univ.inf' univ_nonempty row
  have hup := v.excludes p B (fun t => inf'_le _ (mem_univ t))
  obtain ⟨t,_,ht⟩ := exists_mem_eq_inf' univ_nonempty row
  have htB : B = row t := ht
  rw [htB] at hup
  change expectation _ _ _ ≤ _ at hup
  rw [row_on_physical v.model e i j he f t] at hup
  have hx := exterior_budget_of_range_eq hn g hT y hh i j f hr (numbered t)
  let total : ℤ := ∑ u, if member (numbered t).1 u then ∑ x, value i j f x u else 0
  have hx' : (16 : ℚ) * wordCount n < 5 * (total : ℚ) := by exact_mod_cast hx
  have hq := (div_le_iff₀ (show (0:ℚ) < wordCount n from Nat.cast_pos.mpr Fintype.card_pos)).mp hup
  change (total : ℚ) ≤ _ at hq
  linarith

end Levine.Terminal
