import Levine.FiveHatPhysicalCuts
import Levine.FiveHatOrientedSlices

/-! Represent the original physical input in cyclic order, with every
remaining physical hat recorded separately. The local exterior means
are then the physical exterior means in the registered cycle. -/

namespace Levine.FiveHats.Joint

open Anchor CutSpace FiniteGame Finset HiddenSigns
open Distinct (Label)
open Exclusions (Slot)
open scoped BigOperators Classical

variable {n : ℕ} {hn : 0<n} {g : Strategy n} {T : Three →ₗ[Bit] Observations n}
    {y : Observations n} {s : Bool}

def order (s : Bool) : Head → Head := if s then Distinct.originalToCycle else FirstCycle.originalToCycle
noncomputable def orderEquiv (s : Bool) : Head ≃ Head :=
  Equiv.ofBijective (order s) ((by decide : ∀ s, Function.Bijective (order s)) s)

def graphWord (s : Bool) : FlipPattern → FlipPattern := if s then Distinct.graphWord else FirstCycle.graphWord

theorem graph_code : ∀ s x, graphWord s x = FiveHatAnchor.code (fun i => Flips.visible x (order s i)) :=
  by decide +kernel

/-- Complete a physical vertex embedding by the individual outside hats. -/
noncomputable def completion {X : Type*} [Fintype X] (e : Head ↪ X) (m : ℕ)
    (hm : Fintype.card (↥((Set.range e)ᶜ : Set X)) = m) : Head ⊕ Fin m ≃ X :=
  ((Equiv.ofInjective e e.injective).sumCongr (Fintype.equivFinOfCardEq hm).symm).trans
    (Equiv.Set.sumCompl (Set.range e))

theorem completion_left {X : Type*} [Fintype X] (e : Head ↪ X) (m : ℕ)
    (hm : Fintype.card (↥((Set.range e)ᶜ : Set X)) = m) (j : Head) : completion e m hm (.inl j) = e j := rfl

noncomputable def outsideCount {X : Type*} [Fintype X] (e : Head ↪ X) : ℕ :=
  Fintype.card (↥((Set.range e)ᶜ : Set X))

noncomputable def completeInput {X : Type*} [Fintype X] (e : Head ↪ X) : Hat (outsideCount e) ≃ X :=
  completion e _ rfl

theorem CycleChart.input_equiv (C : CycleChart hn g T y s) :
    ∃ (m : ℕ) (e : Hat m ≃ Fin n), ∀ i : Head, e (.inl (order s i)) = C.hats i := by
  let hats := (orderEquiv s).symm.toEmbedding.trans C.hats
  refine ⟨outsideCount hats,completeInput hats,fun i => ?_⟩
  change C.hats ((orderEquiv s).symm ((orderEquiv s) i)) = C.hats i
  rw [Equiv.symm_apply_apply]

noncomputable def CycleChart.decoder {m : ℕ} (C : CycleChart hn g T y s) (e : Hat m ≃ Fin n)
    (x : FlipPattern) (h : Word m) : Label :=
  siteCode C.change (extend T y) (Flips.chartStrategy C.change.reverseAll g (Flips.inputs e (x,h)))

theorem average_pair {m : ℕ} (f : FlipPattern → Word m → ℚ) :
    Distinct.average f = 𝔼 q : FlipPattern × Word m, f q.1 q.2 := by
  have hn : (Fintype.card (Word m) : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr Fintype.card_ne_zero
  rw [Fintype.expect_eq_sum_div_card,Fintype.sum_prod_type,Fintype.card_prod]
  simp only [Distinct.average,Distinct.uniform,weight,← Finset.mul_sum,Fintype.card_fin,Nat.cast_mul,Nat.cast_ofNat]
  field_simp

def flipChoice (n : ℕ) (r : Bool) : Word n ≃ Word n :=
  if r then FiniteGame.flipEquiv n else Equiv.refl _

theorem flip_choice_bit (r : Bool) (w : Word n) (i : Fin n) :
    ((flipChoice n r w) i).xor r = w i := by cases r <;> simp [flipChoice,FiniteGame.flipEquiv,FiniteGame.flip]

theorem CycleChart.local_row {m : ℕ} (C : CycleChart hn g T y s) (e : Hat m ≃ Fin n)
    (place : ∀ i : Head, e (.inl (order s i)) = C.hats i) (t : Slot) :
    Distinct.average (fun x h => (Exclusions.exterior (cycleShape s) t (graphWord s x)
      (C.decoder e x h) : ℚ)) = 𝔼 w : Word n, (C.raw t w : ℚ) := by
  rw [average_pair]
  apply Fintype.expect_equiv ((Flips.inputs e).trans (flipChoice n C.change.reverseAll))
  intro q
  have samples (k : Head) : Flips.inputs e q (C.hats k) = Flips.visible q.1 (order s k) := by
    rw [← place]
    change Sum.elim (Flips.visible q.1) q.2 (e.symm (e (.inl (order s k)))) = _
    rw [e.symm_apply_apply]
    rfl
  have word : graphWord s q.1 = FiveHatAnchor.code (fun k =>
      ((flipChoice n C.change.reverseAll (Flips.inputs e q)) (C.hats k)).xor C.change.reverseAll) := by
    rw [graph_code]
    simp only [flip_choice_bit,samples]
  have reads : Flips.chartStrategy C.change.reverseAll g (Flips.inputs e q) =
      g (flipChoice n C.change.reverseAll (Flips.inputs e q)) := by
    cases b : C.change.reverseAll <;> rfl
  simp only [Equiv.trans_apply,CycleChart.raw,CycleChart.decoder,word,reads]

theorem CycleChart.local_bounds {m : ℕ} (C : CycleChart hn g T y s) (hT : Maximizes (halfRange hn g) T)
    (hy : 16/5 < exterior (halfRange hn g) T y) (e : Hat m ≃ Fin n)
    (place : ∀ i : Head, e (.inl (order s i)) = C.hats i) :
    let w := fun t => Distinct.average (fun x h => (Exclusions.exterior (cycleShape s) t
      (graphWord s x) (C.decoder e x h) : ℚ))
    (∀ t, 16/5 ≤ w t) ∧ (∀ t, w (Triangle.oldSlot C.change) ≤ w t) := by
  dsimp only
  simp only [C.local_row e place]
  let mean (k : Slot) : ℚ := 𝔼 w : Word n, (C.raw k w : ℚ)
  change (∀ k, 16/5 ≤ mean k) ∧ (∀ k, mean (Triangle.oldSlot C.change) ≤ mean k)
  have cast (k : Slot) : (mean k : ℝ) = 𝔼 w : Word n, (C.raw k w : ℝ) := by
    simp only [mean,Fintype.expect_eq_sum_div_card,Rat.cast_div,Rat.cast_sum,Rat.cast_intCast,Rat.cast_natCast]
  obtain ⟨lo,eq⟩ := C.rows hT
  constructor
  · intro k
    have h : (((16/5 : ℚ) : ℝ)) ≤ (mean k : ℝ) := by
      rw [cast]
      exact (by norm_num : ((16/5 : ℚ) : ℝ) = 16/5) |>.trans_le (hy.le.trans (lo k))
    exact Rat.cast_le.mp h
  · intro k
    have h : (mean (Triangle.oldSlot C.change) : ℝ) ≤ (mean k : ℝ) := by rw [cast,cast,eq]; exact lo k
    exact Rat.cast_le.mp h

end Levine.FiveHats.Joint
