import Levine.ObservedHats
import Levine.QuotientCoding
import Levine.SevenHat

/-! Applying the exceptional seven-hat certificate to a strategy with any
number of additional hats. The hypothesis identifies the ordered edges
of its chart. The selected four-bit label may use the entire word. -/

namespace Levine.SevenPhysical

open Anchor Certificate CutSpace Finset QuotientBridge
open scoped BigOperators

set_option maxRecDepth 16384
set_option maxHeartbeats 2000000

private def encodeWord (x : FiniteGame.Word 7) : ℕ := ∑ j, if x j then 2^j.val else 0

def visible : FiniteGame.Word 7 ≃ SevenHat.Word where
  toFun x := ⟨encodeWord x, (by decide : ∀ x : FiniteGame.Word 7, encodeWord x < 128) x⟩
  invFun w j := w.val.testBit j.val
  left_inv := by decide
  right_inv := by decide

theorem visible_bit (x : FiniteGame.Word 7) (j : Fin 7) :
    SevenHat.bit (visible x) j = indicator (x j) := by
  have h : (visible x).val.testBit j.val = x j := congrFun (visible.symm_apply_apply x) j
  simp [SevenHat.bit, indicator, h]

private theorem exists_label (f : Four →ₗ[Bit] Bit) :
    ∃ r : SevenHat.Label, ∀ v : SevenHat.Slot,
    SevenHat.oddDot r.val (v.val+1) = decide (f (numbered v).1 ≠ 0) := by
  obtain ⟨t, ht⟩ := represent f
  obtain ⟨r, rfl⟩ := (by decide : ∀ t : Four, ∃ r : Fin 16, pointOfNat r.val = t) t
  have he : ∀ (r : Fin 16) (v : Fin 15), SevenHat.oddDot r.val (v.val+1) =
      member (pointOfNat r.val) (numbered v) := by decide
  exact ⟨r, fun v ↦ (he r v).trans (by simp only [member, ht])⟩

noncomputable def label (f : Four →ₗ[Bit] Bit) : SevenHat.Label := (exists_label f).choose

theorem label_sign (f : Four →ₗ[Bit] Bit) (v : SevenHat.Slot) :
    (if SevenHat.oddDot (label f).val (v.val+1) then (-1:ℤ) else 1) =
      hatCharacter (f (numbered v).1) := by
  unfold label
  rw [(exists_label f).choose_spec v]
  exact (by decide : ∀ b : Bit, (if decide (b ≠ 0) then (-1:ℤ) else 1) = hatCharacter b) _

def Realizes {n : ℕ} (e : Fin 7 ↪ Fin n) (i j : Point → Fin n) : Prop :=
  ∀ v : SevenHat.Slot, i (numbered v) = e (SevenHat.edge v).1 ∧
    j (numbered v) = e (SevenHat.edge v).2

theorem physical_cost {n : ℕ} (e : Fin 7 ↪ Fin n) {i j : Point → Fin n}
    (he : Realizes e i j) (f : FiniteGame.Word n → Four →ₗ[Bit] Bit)
    (x : FiniteGame.Word n) (v : SevenHat.Slot) :
    SevenHat.cost (visible (fun k ↦ x (e k))) (label (f x)) v = value i j f x (numbered v) := by
  simp only [SevenHat.cost, value, visible_bit, label_sign, (he v).1, (he v).2]

noncomputable def law {n : ℕ} (e : Fin 7 ↪ Fin n)
    (f : FiniteGame.Word n → Four →ₗ[Bit] Bit) : SevenHat.Law :=
  let p := ObservedHats.law e (fun x ↦ label (f x))
  { mass := fun w r ↦ p.mass (visible.symm w) r
    nonneg := fun w r ↦ p.nonneg (visible.symm w) r
    total := fun w ↦ p.total (visible.symm w) }

theorem expectation_actual {n : ℕ} (e : Fin 7 ↪ Fin n)
    (f : FiniteGame.Word n → Four →ₗ[Bit] Bit) (cost : SevenHat.Word → SevenHat.Label → ℚ) :
    expectation SevenHat.uniform (law e f) cost =
      (wordCount n : ℚ)⁻¹ * ∑ x, cost (visible (fun k ↦ x (e k))) (label (f x)) := by
  rw [← ObservedHats.expectation_law e (fun x ↦ label (f x)) (fun a r ↦ cost (visible a) r)]
  have hc : wordCount 7 = 128 := by norm_num [wordCount, FiniteGame.Word, Fintype.card_fun]
  unfold expectation
  rw [← visible.sum_comp (fun w ↦ SevenHat.uniform w * ∑ r, (law e f).mass w r * cost w r)]
  simp only [law, Equiv.symm_apply_apply, SevenHat.uniform, hc, one_div, Nat.cast_ofNat]

theorem realized_row {n : ℕ} (e : Fin 7 ↪ Fin n) {i j : Point → Fin n}
    (he : Realizes e i j) (f : FiniteGame.Word n → Four →ₗ[Bit] Bit) (t : SevenHat.Slot) :
    expectation SevenHat.uniform (law e f) (fun a r ↦ (SevenHat.exterior t a r : ℚ)) =
      (↑(∑ v : Point, if member (numbered t).1 v then ∑ x, value i j f x v else 0) : ℚ) /
        (wordCount n : ℚ) := by
  have hi : ∀ t v : SevenHat.Slot, SevenHat.inside t v = member (numbered t).1 (numbered v) := by decide
  rw [expectation_actual, div_eq_inv_mul]
  congr 1
  rw [← Equiv.sum_comp numbered
    (fun v ↦ if member (numbered t).1 v then ∑ x, value i j f x v else 0)]
  simp only [SevenHat.exterior, Int.cast_sum, hi, physical_cost e he f]
  rw [sum_comm]
  apply sum_congr rfl
  intro v _
  split <;> simp_all

/-- On a realized chart the physical exterior is bounded by every one of
the fifteen rational rows in the seven-hat LP. -/
theorem physical_le_row {n : ℕ} (hn : 0 < n) (g : FiniteGame.Strategy n)
    {T : Three →ₗ[Bit] Observations n} (hT : Maximizes (halfRange hn g) T) (y : Observations n)
    {i j : Point → Fin n} (f : FiniteGame.Word n → Four →ₗ[Bit] Bit)
    (hr : ∀ v : Point, halfRange hn g ((extend T y) v.1) =
      (↑(∑ x, value i j f x v) : ℝ) / (wordCount n : ℝ))
    (e : Fin 7 ↪ Fin n) (he : Realizes e i j) (t : SevenHat.Slot) :
    Anchor.exterior (halfRange hn g) T y ≤
      (↑(expectation SevenHat.uniform (law e f) (fun a r ↦ (SevenHat.exterior t a r : ℚ)) : ℚ) : ℝ) := by
  have hne : linear (numbered t).1 ≠ 0 := by
    obtain ⟨v,hv⟩ := (by decide : ∀ s : Point, ∃ v : Four, dot s.1 v ≠ 0) (numbered t)
    intro h
    exact hv (by simpa using DFunLike.congr_fun h v)
  rw [realized_row e he f t]
  apply (exterior_le_cut (halfRange hn g) hT y (linear (numbered t).1) hne).trans_eq
  rw [cut_eq_sum]
  push_cast
  rw [Finset.sum_div]
  apply sum_congr rfl
  intro v _
  split
  · push_cast
    simpa only [Int.cast_sum] using hr v
  · simp

theorem physical_upper {n : ℕ} (hn : 0 < n) (g : FiniteGame.Strategy n)
    {T : Three →ₗ[Bit] Observations n} (hT : Maximizes (halfRange hn g) T) (y : Observations n)
    {i j : Point → Fin n} (f : FiniteGame.Word n → Four →ₗ[Bit] Bit)
    (hr : ∀ v : Point, halfRange hn g ((extend T y) v.1) =
      (↑(∑ x, value i j f x v) : ℝ) / (wordCount n : ℝ))
    (e : Fin 7 ↪ Fin n) (he : Realizes e i j) :
    Anchor.exterior (halfRange hn g) T y ≤ 205 / 64 ∧
    (SevenHat.errorMass (law e f) ≤ 3/80 → Anchor.exterior (halfRange hn g) T y ≤ 2041 / 640) := by
  let row := fun t ↦ expectation SevenHat.uniform (law e f) (fun a r ↦ (SevenHat.exterior t a r : ℚ))
  let B := univ.inf' univ_nonempty row
  have hB : SevenHat.BoundsAllExteriors (law e f) B := fun t ↦ inf'_le _ (mem_univ t)
  obtain ⟨t,_,ht⟩ := Finset.exists_mem_eq_inf' univ_nonempty row
  have hphys : Anchor.exterior (halfRange hn g) T y ≤ (B : ℝ) := by
    have htB : B = row t := ht
    rw [htB]
    exact physical_le_row hn g hT y f hr e he t
  constructor
  · have h : (B : ℝ) ≤ ((205/64 : ℚ) : ℝ) := Rat.cast_le.mpr (SevenHat.raw_upper _ hB)
    push_cast at h
    exact hphys.trans h
  · intro herr
    have h : (B : ℝ) ≤ ((2041/640 : ℚ) : ℝ) :=
      Rat.cast_le.mpr (SevenHat.triangle_incompatible _ hB herr).1
    push_cast at h
    exact hphys.trans h

end Levine.SevenPhysical
