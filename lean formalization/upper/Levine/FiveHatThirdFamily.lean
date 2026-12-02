import Levine.FiveHatThirdAgreement
import Levine.FiveHatThirdMergedSlices
import Levine.FiveHatThirdDistinct
import Levine.FiveHatMergedFamily

/-! If a high third-graph seed has a merged normal, use it as root.
The same physical partition then controls all the high local slices,
including observations having either of the other two graph records. -/

namespace Levine.FiveHats.Third.Mixed

open Anchor CutSpace FiniteGame Finset GraphRelabel Joint
open scoped BigOperators Classical

variable {n : ℕ} {hn : 0<n} {g : Strategy n} {T : Three →ₗ[Bit] Observations n}

private theorem high_seed (hT : Maximizes (halfRange hn g) T) (all : HighFive hn g T)
    (few : oldHatCount hn g T≠5) (y : Observations n) (hy : 16/5 < exterior (halfRange hn g) T y) :
    (∃ s a, Nonempty (Seed hn g T y (oldKind s a))) ∨ ∃ b,Nonempty (Seed hn g T y (newKind b)) := by
  rcases all y hy with ⟨s,occurs⟩|occurs
  · obtain ⟨C⟩ := CycleChart.of_occurs occurs
    rcases C.normal_cases hT hy with ⟨a,ha⟩|⟨a,ha⟩
    · exact Or.inl ⟨s,a,⟨Seed.fromCycle C a ha hT hy⟩⟩
    · exact (few (card_distinct_cycle C a ha)).elim
  · obtain ⟨C⟩ := Third.Chart.of_occurs occurs
    obtain ⟨a,ha⟩ := C.normal_cases hT hy
    have merged : (Third.pair a).isSome := by
      cases hp : Third.pair a with
      | some p => rfl
      | none =>
        have h := C.card_normal a ha
        exact (few (by simpa [hp] using h)).elim
    obtain ⟨b,eb⟩ := new_merged a merged
    exact Or.inr ⟨b,⟨Seed.fromThird C b (eb.symm ▸ ha) hT hy⟩⟩

theorem upper_with_third_root (cert : Checked.Checks) (roster : Roster.Checks)
    (axes : ∀ t x,AxisRow t x) (prices : ∀ a,PriceChecks a) (hT : Maximizes (halfRange hn g) T)
    (all : HighFive hn g T) (few : oldHatCount hn g T≠5) {z : Observations n} (b : Roster.Base)
    (A : Seed hn g T z (newKind b)) : bestValue hn g ≤ 2/5 := by
  have h := Flips.exterior_from_relabelled_slices (O := Fin 4) (halfRange hn g) T (partition A) (fun y hy => by
    rcases high_seed hT all few y hy with ⟨s,a,⟨B⟩⟩|⟨v,⟨B⟩⟩
    · obtain ⟨eq⟩ := agree_with_third cert roster b A B
      obtain ⟨f,hf⟩ := relabel eq
      exact ⟨f,cycle_slices a B hT hy (fun l=>(prefer A l).xor eq.swap) (transferred_heavy eq)
        (fun l=>f (partition A l)) hf⟩
    · obtain ⟨eq⟩ := agree_with_third cert roster b A B
      obtain ⟨f,hf⟩ := relabel eq
      exact ⟨f,third_slices v B (axes _) (prices _) hT hy (fun l=>(prefer A l).xor eq.swap) (transferred_heavy eq)
        (fun l=>f (partition A l)) hf⟩)
  rw [sum_physical_exterior,observation_count] at h
  have hg := le_of_mul_le_mul_left h (wordCount_pos n)
  linarith

theorem upper_of_three (cert : Checked.Checks) (roster : Roster.Checks)
    (axes : ∀ t x,AxisRow t x) (prices : ∀ a,PriceChecks a) (hT : Maximizes (halfRange hn g) T)
    (all : HighFive hn g T) : bestValue hn g ≤ 2/5 := by
  by_cases five : oldHatCount hn g T=5
  · exact upper_of_five_old_hats hn g T hT all five axes prices
  · by_cases root : ∃ y,16/5<exterior (halfRange hn g) T y ∧ OccursOnChart hn g T y Third.signature
    · obtain ⟨y,hy,occurs⟩ := root
      obtain ⟨C⟩ := Third.Chart.of_occurs occurs
      obtain ⟨a,old⟩ := C.normal_cases hT hy
      have merged : (Third.pair a).isSome := by
        cases hp : Third.pair a with
        | some p => rfl
        | none =>
          have h := C.card_normal a old
          exact (five (by simpa [hp] using h)).elim
      obtain ⟨b,eb⟩ := new_merged a merged
      exact upper_with_third_root cert roster axes prices hT all five b (Seed.fromThird C b (eb.symm ▸ old) hT hy)
    · apply Joint.upper_of_two_cycles hT
      intro y hy
      rcases all y hy with h|h
      · exact h
      · exact (root ⟨y,hy,h⟩).elim

end Levine.FiveHats.Third.Mixed
