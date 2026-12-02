import Levine.FiveHatDistinctBins

/-! A physical finite game whose high seeds all have distinct-cycle
normals has best-response correlation at most 2/5. The common bins
are the eight actual three-bit frequencies of its anchor. -/

namespace Levine.FiveHats.Joint.DistinctBins

open Anchor CutSpace FiniteGame Finset HiddenSigns
open Distinct (Label Mode)
open scoped BigOperators Classical

private theorem physical_mode {n : ℕ} (T : Three →ₗ[Bit] Observations n) (y : Observations n)
    (c : GraphRelabel.Change) (s : Bool) (a : Fin 5) (hn : Triangle.oldNormal c = distinctNormal s a)
    (b : Key ≃ Head ⊕ Fin 3) (named : ∀ j : Head, b (chartKey c (Paired.rawLabel s j)) = .inl j)
    (u : Three) (rest : Fin 3 → Bit) (l : Fin n) :
    let bin := fun i => b (physicalKey T i)
    let tw := fun j => seedBit c u (Paired.rawLabel s j)
    let fixed := (y + T u) + Flips.binShift bin (tw,0)
    let bs := Flips.modeAt bin fixed rest l
    routed s a (siteCode c (extend T y) l) bs.2 = bs := by
  let bin := fun i => b (physicalKey T i)
  let tw := fun j => seedBit c u (Paired.rawLabel s j)
  let fixed := (y + T u) + Flips.binShift bin (tw,0)
  let r := siteCode c (extend T y) l
  have cell_key (j : Head) : cellFor s a r = some j ↔ chartKey c r = chartKey c (Paired.rawLabel s j) := by
    rw [cell_spec, key_eq,Triangle.old_coordinate_fiber,hn]
  have atBin (j : Head) : cellFor s a r = some j ↔ bin l = .inl j := by
    rw [cell_key,← named j]
    change chartKey c r = _ ↔ b (physicalKey T l) = _
    rw [← key_site c T y l]
    exact b.injective.eq_iff.symm
  change routed s a r (Flips.modeAt bin fixed rest l).2 = Flips.modeAt bin fixed rest l
  cases hb : bin l with
  | inl j =>
    have he := (atBin j).mpr hb
    have hk := (key_eq c r _).mp ((cell_key j).mp he)
    have hh := physical_bin_sign c T y u l (Paired.rawLabel s j) hk
    have bit : fixed l = (y+T u) l + tw j := by
      change (y+T u) l + (bin l).elim tw 0 = _
      rw [hb]
      rfl
    change bitToHat ((y+T u) l + tw j) = decide (r=Paired.rawLabel s j) at hh
    simp only [routed,he,Flips.modeAt,hb,bit,hh]
  | inr j =>
    have he : cellFor s a r = none := by
      cases h : cellFor s a r with
      | none => rfl
      | some k => simpa [hb] using (atBin k).mp h
    simp only [routed,he,Flips.modeAt,hb]

/-- The only family hypothesis is the occurrence of one of the two
registered labeled cycles with a distinct old normal at each high
seed. The chart, normal, five active bins, and input orientation can
all vary from seed to seed. -/
theorem upper_of_distinct_cycles {n : ℕ} (hn : 0<n) (g : Strategy n)
    (T : Three →ₗ[Bit] Observations n) (hT : Maximizes (halfRange hn g) T)
    (cycles : ∀ y, 16/5 < exterior (halfRange hn g) T y →
      ∃ (s : Bool) (C : CycleChart hn g T y s) (a : Fin 5), Triangle.oldNormal C.change = distinctNormal s a) :
    bestValue hn g ≤ 2/5 := by
  apply Flips.physical_upper_of_oriented_slices (O := Fin 3) hn g T (physicalKey T)
  intro y hy
  obtain ⟨s,C,a,hc⟩ := cycles y hy
  obtain ⟨b,hb⟩ := relabel C.change s a hc
  obtain ⟨m,e,place⟩ := C.input_equiv
  have hcuts := (C.local_bounds hT hy e place).1
  refine ⟨b,fun u rest => ?_⟩
  let tw := fun j => seedBit C.change u (Paired.rawLabel s j)
  let bin := fun i => b (physicalKey T i)
  let fixed := (y+T u) + Flips.binShift bin (tw,0)
  let site := fun x h => Flips.chartStrategy C.change.reverseAll g (Flips.inputs e (x,h))
  let os := fun x h => (Flips.modeAt bin fixed rest (site x h)).2
  refine ⟨tw,C.change.reverseAll,m,e,rule s a (C.decoder e) os,?_,bound s a (C.decoder e) os hcuts⟩
  intro x h
  exact physical_mode T y C.change s a hc b hb u rest (site x h)

end Levine.FiveHats.Joint.DistinctBins
