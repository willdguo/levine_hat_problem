import Levine.FiveHatSeedCells
import Levine.FiveHatTieChoices

/-! Count the two candidate cells using the selector's actual output hat.
The counts transport across a cell equivalence on complete physical inputs. -/

namespace Levine.FiveHats.Joint

open Anchor CutSpace FiniteGame Finset HiddenSigns
open Distinct (Label)
open scoped BigOperators Classical

variable {n : ℕ} {hn : 0<n} {g : Strategy n} {T : Three →ₗ[Bit] Observations n}
    {y z : Observations n} {s t : Bool}

noncomputable def CycleChart.physicalMass (C : CycleChart hn g T y s) (l : Fin n) (i : Head) : ℚ :=
  𝔼 w : Word n, if C.physicalCell w = some i ∧ g w = l then (1:ℚ) else 0

theorem CellAgreement.mass {A : CycleChart hn g T y s} {B : CycleChart hn g T z t}
    (h : CellAgreement A B) (l : Fin n) (i : Head) :
    A.physicalMass l i = B.physicalMass l (h.cells i) := by
  unfold CycleChart.physicalMass
  apply Finset.expect_congr rfl
  intro w _
  have hc : A.physicalCell w = some i ↔ B.physicalCell w = some (h.cells i) := by
    rw [← h.physical]
    cases he : A.physicalCell w <;> simp [h.cells.injective.eq_iff]
  simp only [hc]

private theorem invert_word : ∀ (s : Bool) (x : FlipPattern), cyclicWord s (graphWord s x) = x := by decide +kernel

noncomputable def CycleChart.physicalInputs {m : ℕ} (C : CycleChart hn g T y s) (e : Hat m ≃ Fin n)
    (a : Fin 5) : Paired.Inputs m (Fin n) :=
  ⟨s,a,fun x h => Flips.chartStrategy C.change.reverseAll g (Flips.inputs e (x,h))⟩

theorem CycleChart.local_mass {m : ℕ} (C : CycleChart hn g T y s) (a : Fin 5)
    (e : Hat m ≃ Fin n) (place : ∀ i : Head, e (.inl (order s i)) = C.hats i) (l : Fin n) (i : Head) :
    (∑ q, (C.physicalInputs e a).mass l i q) = C.physicalMass l i := by
  let p := C.physicalInputs e a
  let atom (x : FlipPattern) (h : Word m) : ℚ := if referenceCell s x = i.val ∧ p.choose x h = l then 1 else 0
  have total : (∑ q, p.mass l i q) = Distinct.average atom := by
    rw [Fintype.sum_prod_type]
    unfold Distinct.average
    apply sum_congr rfl
    intro x _
    rw [Finset.mul_sum]
    apply sum_congr rfl
    intro h _
    by_cases eq : referenceCell s x = i.val ∧ p.choose x h = l
    · change (if referenceCell s x = i.val ∧ p.choose x h = l then _ else 0) = _
      simp [atom,eq,Distinct.uniform]
    · change (if referenceCell s x = i.val ∧ p.choose x h = l then _ else 0) = _
      simp [atom,eq]
  rw [total,average_pair]
  apply Fintype.expect_equiv ((Flips.inputs e).trans (flipChoice n C.change.reverseAll))
  intro q
  let w := (flipChoice n C.change.reverseAll) (Flips.inputs e q)
  have inputs (j : Head) : Flips.inputs e q (C.hats j) = Flips.visible q.1 (order s j) := by
    rw [←place]
    change Sum.elim (Flips.visible q.1) q.2 (e.symm (e (.inl (order s j)))) = _
    rw [e.symm_apply_apply]
    rfl
  have word : C.observedWord w = graphWord s q.1 := by
    rw [graph_code]
    change FiveHatAnchor.code _ = FiveHatAnchor.code _
    apply congrArg FiveHatAnchor.code
    funext j
    exact (flip_choice_bit C.change.reverseAll (Flips.inputs e q) (C.hats j)).trans (inputs j)
  have cell : C.physicalCell w = some i ↔ referenceCell s q.1 = i.val := by
    rw [CycleChart.physicalCell,word,invert_word,cellOn_eq]
  have site : p.choose q.1 q.2 = g w := by
    change Flips.chartStrategy C.change.reverseAll g (Flips.inputs e q) =
      g (flipChoice n C.change.reverseAll (Flips.inputs e q))
    cases C.change.reverseAll <;> rfl
  change atom q.1 q.2 = if C.physicalCell w = some i ∧ g w = l then _ else _
  simp only [atom,cell,site]

end Levine.FiveHats.Joint
