import Levine.FiveHatThirdPhysical
import Levine.FiveHatThirdOldHats
import Levine.FiveHatDistinctFamily

/-! In the distinct case all three graphs use one physical partition:
the eight old three-bit frequencies. Each new observation can relabel
its five active frequencies independently. -/

namespace Levine.FiveHats.Third

open Anchor CutSpace FiniteGame Finset HiddenSigns Joint
open Joint.DistinctBins (Key physicalKey chartKey)
open Distinct (Label)
open scoped BigOperators Classical

abbrev HighFive {n : ℕ} (hn : 0<n) (g : Strategy n) (T : Three →ₗ[Bit] Observations n) :=
  ∀ y, 16/5 < exterior (halfRange hn g) T y →
    (∃ s, OccursOnChart hn g T y (cycleSignature s)) ∨ OccursOnChart hn g T y signature

private theorem single_sides : ∀ a, pair a = none → ∀ (side : Bool) (r : Label) (i : Head),
    binFor a side r = some i ↔ r=labels i ∨ r.val ^^^ (labels i).val=(normal a).val := by
  decide +kernel

private theorem no_pair_inj : ∀ a, pair a = none → ∀ (i j : Head),
    labels i=labels j ∨ (labels i).val ^^^ (labels j).val=(normal a).val → i=j := by
  decide +kernel

private theorem distinct_relabel (c : GraphRelabel.Change) (a : Normal) (old : Triangle.oldNormal c=normal a)
    (single : pair a=none) : ∃ b : Key ≃ Head ⊕ Fin 3, ∀ j, b (chartKey c (labels j)) = .inl j := by
  let e : Head ↪ Key := ⟨fun j => chartKey c (labels j),fun i j he => by
    have h := (Triangle.old_coordinate_fiber c _ _).mp ((DistinctBins.key_eq c _ _).mp he)
    rw [old] at h
    exact no_pair_inj a single i j h⟩
  have hc : outsideCount e=3 := by rw [DistinctBins.outside_count]; decide
  refine ⟨(DistinctBins.completeOfCount e 3 hc).symm,fun j => ?_⟩
  exact (DistinctBins.completeOfCount e 3 hc).symm_apply_eq.mpr (DistinctBins.completeOfCount_left e 3 hc j).symm

private theorem new_slices {n : ℕ} {hn : 0<n} {g : Strategy n} {T : Three →ₗ[Bit] Observations n}
    {y : Observations n} (C : Chart hn g T y) (a : Normal) (old : Triangle.oldNormal C.change=normal a)
    (single : pair a=none) (hT : Maximizes (halfRange hn g) T) (hy : 16/5 < exterior (halfRange hn g) T y)
    (axes : ∀ x, AxisRow (template a) x) (prices : PriceChecks a) :
    ∃ b : Key ≃ Head ⊕ Fin 3, ∀ v rest, (∑ z : FlipPattern, halfRange hn g
      ((y+T v)+Flips.binShift (fun i => b (physicalKey T i)) (Flips.flipBits z,rest))) ≤ 32*(2/5) := by
  obtain ⟨b,named⟩ := distinct_relabel C.change a old single
  obtain ⟨m,e,place⟩ := C.input_equiv
  obtain ⟨side,heavy⟩ := exists_heavier a (C.site e)
  let bin := fun i => b (physicalKey T i)
  have route (l : Fin n) (j : Head) : bin l = .inl j ↔
      binFor a (side l) (siteCode C.change (extend T y) l)=some j := by
    rw [single_sides a single,←old,← Triangle.old_coordinate_fiber,←DistinctBins.key_eq,
      DistinctBins.key_site,←named]
    exact b.injective.eq_iff
  exact ⟨b,C.slices a old axes prices hT hy e place side heavy bin route⟩

namespace OldSlices

open Joint.DistinctBins
open private physical_mode from Levine.FiveHatDistinctFamily

private theorem slices {n : ℕ} {hn : 0<n} {g : Strategy n} {T : Three →ₗ[Bit] Observations n}
    {y : Observations n} {s : Bool} (C : CycleChart hn g T y s) (a : Fin 5)
    (normal : Triangle.oldNormal C.change=distinctNormal s a) (hT : Maximizes (halfRange hn g) T)
    (hy : 16/5 < exterior (halfRange hn g) T y) :
    ∃ b : Key ≃ Head ⊕ Fin 3, ∀ v rest, (∑ z : FlipPattern, halfRange hn g
      ((y+T v)+Flips.binShift (fun i => b (physicalKey T i)) (Flips.flipBits z,rest))) ≤ 32*(2/5) := by
  obtain ⟨b,named⟩ := DistinctBins.relabel C.change s a normal
  obtain ⟨m,e,place⟩ := C.input_equiv
  have cuts := (C.local_bounds hT hy e place).1
  refine ⟨b,fun u rest => ?_⟩
  let tw := fun j => seedBit C.change u (Paired.rawLabel s j)
  let bin := fun i => b (physicalKey T i)
  let fixed := (y+T u)+Flips.binShift bin (tw,0)
  let site := fun x h => Flips.chartStrategy C.change.reverseAll g (Flips.inputs e (x,h))
  let os := fun x h => (Flips.modeAt bin fixed rest (site x h)).2
  let f := DistinctBins.rule s a (C.decoder e) os
  have hu := DistinctBins.bound s a (C.decoder e) os cuts
  have hrat : (Distinct.actualMeanHalfRange f : ℝ) ≤ 2/5 := by
    exact (Rat.cast_le.mpr hu).trans_eq (by norm_num)
  have hm (x h) : (f x h).2 = Flips.modeAt bin fixed rest (site x h) :=
    physical_mode T y C.change s a normal b named u rest (site x h)
  rw [Flips.shift_reference_signs (halfRange hn g) _ _ _ tw]
  have hp := Flips.physical_slice hn e (Flips.chartStrategy C.change.reverseAll g) bin fixed rest f hm
  simp only [Flips.chart_halfRange] at hp
  exact hp.trans (mul_le_mul_of_nonneg_left hrat (by norm_num))

end OldSlices

theorem upper_of_five_old_hats {n : ℕ} (hn : 0<n) (g : Strategy n) (T : Three →ₗ[Bit] Observations n)
    (hT : Maximizes (halfRange hn g) T) (all : HighFive hn g T) (count : oldHatCount hn g T=5)
    (axes : ∀ t x, AxisRow t x) (prices : ∀ a, PriceChecks a) : bestValue hn g ≤ 2/5 := by
  have h := Flips.exterior_from_relabelled_slices (O := Fin 3) (halfRange hn g) T (physicalKey T) (fun y hy => by
    rcases all y hy with ⟨s,old⟩ | new
    · obtain ⟨C⟩ := CycleChart.of_occurs old
      rcases C.normal_cases hT hy with ⟨a,merged⟩ | ⟨a,distinct⟩
      · have eq := card_merged_cycle C a merged
        omega
      · exact OldSlices.slices C a distinct hT hy
    · obtain ⟨C⟩ := Chart.of_occurs new
      obtain ⟨a,old⟩ := C.normal_cases hT hy
      have hnum := C.card_normal a old
      have single : pair a=none := by
        cases hp : pair a with
        | none => rfl
        | some p => simp [hp,count] at hnum
      exact new_slices C a old single hT hy (axes _) (prices a))
  rw [sum_physical_exterior,observation_count] at h
  have norm := le_of_mul_le_mul_left h (wordCount_pos n)
  linarith

end Levine.FiveHats.Third
