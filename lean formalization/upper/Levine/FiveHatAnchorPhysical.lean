import Levine.FiveHatAnchor
import Levine.Ordered
import Levine.SevenPhysical

/-! The five-hat endpoint exclusion applied to an actual maximizing
chart. Other hats may affect Bob's decision on every visible input. -/

namespace Levine.FiveHatAnchor

open Anchor CutSpace Certificate Finset QuotientBridge
open scoped BigOperators Classical

private def bitsToNat (x : FiniteGame.Word 5) : ℕ := ∑ j, if x j then 2^j.val else 0

def code : FiniteGame.Word 5 ≃ Word where
  toFun x := ⟨bitsToNat x, (by decide : ∀ x : FiniteGame.Word 5, bitsToNat x < 32) x⟩
  invFun x j := x.val.testBit j.val
  left_inv := by decide
  right_inv := by decide

theorem bit_code (x : FiniteGame.Word 5) (j : Head) : bit (code x) j = indicator (x j) := by
  have h : (code x).val.testBit j.val = x j := congrFun (code.symm_apply_apply x) j
  simp [bit,indicator,h]

noncomputable def decoded {n : ℕ} (e : Head ↪ Fin n)
    (f : FiniteGame.Word n → Four →ₗ[Bit] Bit) : Decoder Word Label ℚ :=
  let p := ObservedHats.law e (fun x => SevenPhysical.label (f x))
  { mass := fun x r => p.mass (code.symm x) r
    nonneg := fun x r => p.nonneg (code.symm x) r
    total := fun x => p.total (code.symm x) }

theorem decoded_expectation {n : ℕ} (e : Head ↪ Fin n)
    (f : FiniteGame.Word n → Four →ₗ[Bit] Bit) (z : Word → Label → ℚ) :
    expectation uniform (decoded e f) z = (wordCount n : ℚ)⁻¹ *
      ∑ x, z (code (fun k => x (e k))) (SevenPhysical.label (f x)) := by
  rw [← ObservedHats.expectation_law e (fun x => SevenPhysical.label (f x)) (fun w r => z (code w) r)]
  have hc : wordCount 5 = 32 := by norm_num [wordCount, FiniteGame.Word, Fintype.card_fun]
  unfold expectation
  rw [← code.sum_comp (fun w => uniform w * ∑ r, (decoded e f).mass w r * z w r)]
  simp only [decoded, Equiv.symm_apply_apply, uniform, hc, one_div, Nat.cast_ofNat]

def Realizes {n : ℕ} (e : Head ↪ Fin n) (i j : Point → Fin n) : Prop :=
  ∀ v : Slot, i (numbered v) = e (edge v).1 ∧ j (numbered v) = e (edge v).2

theorem decoded_row {n : ℕ} (e : Head ↪ Fin n) (i j : Point → Fin n)
    (he : Realizes e i j) (f : FiniteGame.Word n → Four →ₗ[Bit] Bit) (t : Slot) :
    expectation uniform (decoded e f) (fun x r => (exterior t x r : ℚ)) =
      (↑(∑ v : Point, if member (numbered t).1 v then ∑ x, value i j f x v else 0) : ℚ) / wordCount n := by
  have hcut : ∀ t v : Slot, SevenHat.inside t v = member (numbered t).1 (numbered v) := by decide
  have hcost (x : FiniteGame.Word n) (v : Slot) :
      cost (code (fun k => x (e k))) (SevenPhysical.label (f x)) v = value i j f x (numbered v) := by
    simp only [cost, sign, value, bit_code, SevenPhysical.label_sign, (he v).1, (he v).2]
  rw [decoded_expectation, div_eq_inv_mul]
  congr 1
  rw [← numbered.sum_comp (fun v => if member (numbered t).1 v then ∑ x, value i j f x v else 0)]
  simp only [exterior, Int.cast_sum, hcut, hcost]
  rw [sum_comm]
  apply sum_congr rfl
  intro v _
  split <;> simp_all

/-- The raw chart of value 205/64 on five hats cannot give a high
extension. The nonnegative endpoint comparison is derived from the actual
maximizing physical index on slot 5. -/
theorem physical_excludes {n : ℕ} (hn : 2 ≤ n) (g : FiniteGame.Strategy n)
    {T : Three →ₗ[Bit] Observations n} (hT : Maximizes (halfRange (by omega) g) T)
    (y : Observations n) (e : Head ↪ Fin n)
    (he : Realizes e (fun v => Ordered.firstHat hn g (extend T y v.1))
      (fun v => Ordered.secondHat hn g (extend T y v.1))) :
    Anchor.exterior (halfRange (by omega) g) T y ≤ 16/5 := by
  let S := extend T y
  let i := fun v : Point => Ordered.firstHat hn g (S v.1)
  let j := fun v : Point => Ordered.secondHat hn g (S v.1)
  let f := fun x : FiniteGame.Word n => selectedLabel S (g x)
  let row := fun t => expectation uniform (decoded e f) (fun x r => (exterior t x r : ℚ))
  let B := univ.inf' univ_nonempty row
  by_contra! hh
  have hbudget := exterior_budget_of_range_eq (by omega) g hT y hh i j f (Ordered.range_eq hn g S)
  have hhead : 0 ≤ expectation uniform (decoded e f) (fun x r => (comparison x r : ℚ)) := by
    let v := numbered (4 : Slot)
    let y₅ := physicalWord n (S v.1)
    have h0 : i v = e 0 := (he (4 : Slot)).1
    have hm := FiniteGame.score_le_maxScore (by omega) g y₅ (e 3)
    change FiniteGame.score g y₅ (e 3) ≤ FiniteGame.score g y₅ (i v) at hm
    rw [h0] at hm
    let d (x : FiniteGame.Word n) := (indicator (x (e 0))-indicator (x (e 3))) *
      hatCharacter (f x v.1)
    have hd : 2 * ∑ x, d x = FiniteGame.score g y₅ (e 0) - FiniteGame.score g y₅ (e 3) := by
      have hb : ∀ a b : Bool, 2*(indicator a - indicator b) = FiniteGame.signed a - FiniteGame.signed b := by decide
      rw [Finset.mul_sum, FiniteGame.score, FiniteGame.score, ← Finset.sum_sub_distrib]
      apply sum_congr rfl
      intro x _
      dsimp only [d]
      rw [← mul_assoc, hb, sub_mul]
      rfl
    have hd₀ : 0 ≤ ∑ x, d x := by omega
    have hslot (x : FiniteGame.Word n) : sign (SevenPhysical.label (f x)) 5 =
        hatCharacter (f x v.1) := SevenPhysical.label_sign (f x) 4
    rw [decoded_expectation]
    apply mul_nonneg (by positivity)
    simp only [comparison, bit_code, hslot, ← Int.cast_sum]
    exact_mod_cast hd₀
  have hup := excludes (decoded e f) B (fun t => inf'_le _ (mem_univ t)) hhead
  obtain ⟨t,_,ht⟩ := exists_mem_eq_inf' univ_nonempty row
  have htB : B = row t := ht
  rw [htB] at hup
  change expectation uniform _ _ ≤ _ at hup
  rw [decoded_row e i j he f t] at hup
  have hpos : (0 : ℚ) < wordCount n := Nat.cast_pos.mpr Fintype.card_pos
  have hq := (div_le_iff₀ hpos).mp hup
  let v : ℤ := ∑ z : Point, if member (numbered t).1 z then ∑ x, value i j f x z else 0
  have hq' : (16 : ℚ) * wordCount n < 5 * (v : ℚ) := by exact_mod_cast hbudget (numbered t)
  change (v : ℚ) ≤ _ at hq
  linarith

end Levine.FiveHatAnchor
