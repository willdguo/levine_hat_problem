import Levine.FiveHatThirdPrices
import Levine.FiveHatThirdMoves
import Levine.FiveHatThirdChart

/-! The nine prices act on the output of the physical strategy. On a
merged fiber each physical output gets its own heavier-cell choice. All
hidden hats are retained when computing that choice and its orbit mean. -/

namespace Levine.FiveHats.Third

open Anchor CutSpace FiniteGame Finset GraphRelabel HiddenSigns Joint
open Distinct (Label Mode Rule)
open scoped BigOperators Classical

def rule {m : ℕ} {L : Type*} (a : Normal) (choose : FlipPattern → Word m → L)
    (label : L → Label) (side : L → Bool) (os : FlipPattern → Word m → Bool) : Rule m :=
  fun x h => (label (choose x h),routed a (side (choose x h)) (label (choose x h)) (os x h))

theorem upper_for_every_decoder {m : ℕ} {L : Type*} [Fintype L] [DecidableEq L] (a : Normal)
    (axes : ∀ x, AxisRow (template a) x) (prices : PriceChecks a)
    (choose : FlipPattern → Word m → L) (label : L → Label) (side : L → Bool)
    (heavy : Heavier a choose side) (os : FlipPattern → Word m → Bool)
    (rows : ∀ v, 16/5 ≤ exteriorMean (fun x h => label (choose x h)) v) :
    Distinct.actualMeanHalfRange (rule a choose label side os) ≤ 2/5 :=
  bound_of_cost _ _ axes (paid a prices choose label side heavy os rows)

def binFor (a : Normal) (side : Bool) (r : Label) : Option Head :=
  if picksBin a side r 0 then some 0 else if picksBin a side r 1 then some 1
  else if picksBin a side r 2 then some 2 else if picksBin a side r 3 then some 3
  else if picksBin a side r 4 then some 4 else none

theorem routed_eq (a : Normal) (side : Bool) (r : Label) (os : Bool) :
    routed a side r os = match binFor a side r with
      | some j => FirstCycle.headMode j (decide (r=labels j))
      | none => (5,os) := by
  unfold routed binFor
  split_ifs <;> rfl

theorem bin_fiber : ∀ a side r j, binFor a side r=some j →
    r=labels j ∨ r.val ^^^ (labels j).val=(normal a).val := by decide +kernel

variable {n : ℕ} {hn : 0<n} {g : Strategy n} {T : Three →ₗ[Bit] Observations n} {y : Observations n}

theorem Chart.physical_mode {O : Type*} (C : Chart hn g T y) (a : Normal)
    (old : Triangle.oldNormal C.change = normal a) (side : Fin n → Bool) (bin : Fin n → Head ⊕ O)
    (route : ∀ l j, bin l = .inl j ↔ binFor a (side l) (siteCode C.change (extend T y) l) = some j)
    (v : Three) (rest : O → Bit) (l : Fin n) :
    let tw := fun j => seedBit C.change v (labels j)
    let fixed := (y+T v) + Flips.binShift bin (tw,0)
    let m := Flips.modeAt bin fixed rest l
    routed a (side l) (siteCode C.change (extend T y) l) m.2 = m := by
  let r := siteCode C.change (extend T y) l
  let tw := fun j => seedBit C.change v (labels j)
  let fixed := (y+T v) + Flips.binShift bin (tw,0)
  change routed a (side l) r (Flips.modeAt bin fixed rest l).2 = Flips.modeAt bin fixed rest l
  rw [routed_eq]
  cases hb : bin l with
  | inl j =>
    have hit := (route l j).mp hb
    have key : Triangle.oldCoordinate C.change r = Triangle.oldCoordinate C.change (labels j) :=
      (Triangle.old_coordinate_fiber C.change r _).mpr (old ▸ bin_fiber a (side l) r j hit)
    have sign := physical_bin_sign C.change T y v l (labels j) key
    have fixed_sign : fixed l = (y+T v) l + tw j := by
      change (y+T v) l + (bin l).elim tw 0 = _
      rw [hb]
      rfl
    change bitToHat ((y+T v) l+tw j) = decide (r=labels j) at sign
    change binFor a (side l) r=some j at hit
    simp only [hit,Flips.modeAt,hb,fixed_sign,sign]
  | inr k =>
    have miss : binFor a (side l) r = none := by
      cases h : binFor a (side l) r with
      | none => rfl
      | some j => simpa [hb] using (route l j).mpr h
    simp only [miss,Flips.modeAt,hb]

theorem Chart.slices {O : Type*} (C : Chart hn g T y) (a : Normal)
    (old : Triangle.oldNormal C.change = normal a) (axes : ∀ x, AxisRow (template a) x) (prices : PriceChecks a)
    (hT : Maximizes (halfRange hn g) T) (hy : 16/5 < exterior (halfRange hn g) T y)
    {m : ℕ} (e : Hat m ≃ Fin n) (place : ∀ i : Head, e (.inl i) = C.hats i)
    (side : Fin n → Bool) (heavy : Heavier a (C.site e) side) (bin : Fin n → Head ⊕ O)
    (route : ∀ l j, bin l = .inl j ↔ binFor a (side l) (siteCode C.change (extend T y) l) = some j)
    (v : Three) (rest : O → Bit) :
    (∑ z : FlipPattern, halfRange hn g ((y+T v)+Flips.binShift bin (Flips.flipBits z,rest))) ≤ 32*(2/5) := by
  let tw := fun j => seedBit C.change v (labels j)
  let fixed := (y+T v)+Flips.binShift bin (tw,0)
  let os := fun x w => (Flips.modeAt bin fixed rest (C.site e x w)).2
  let label := siteCode C.change (extend T y)
  let f := rule a (C.site e) label side os
  have hupper := upper_for_every_decoder a axes prices (C.site e) label side heavy os (C.local_high hT hy e place)
  have bound : (Distinct.actualMeanHalfRange f : ℝ) ≤ 2/5 := by
    exact (Rat.cast_le.mpr hupper).trans_eq (by norm_num)
  have hm (x w) : (f x w).2 = Flips.modeAt bin fixed rest
      (Flips.chartStrategy C.change.reverseAll g (Flips.inputs e (x,w))) :=
    C.physical_mode a old side bin route v rest (C.site e x w)
  rw [Flips.shift_reference_signs (halfRange hn g) _ _ _ tw]
  have hp := Flips.physical_slice hn e (Flips.chartStrategy C.change.reverseAll g) bin fixed rest f hm
  simp only [Flips.chart_halfRange] at hp
  exact hp.trans (mul_le_mul_of_nonneg_left bound (by norm_num))

def OrbitBound {O : Type*} [Fintype O] (hn : 0<n) (g : Strategy n) (T : Three →ₗ[Bit] Observations n)
    (y : Observations n) (bin : Fin n → Head ⊕ O) : Prop :=
  (∑ k : LinearMap.range (Flips.generators T bin), halfRange hn g (y+k.1)) ≤
    (Fintype.card (LinearMap.range (Flips.generators T bin)) : ℝ)*(2/5)

private theorem orbit_of_slices {O : Type*} [Fintype O] (hn : 0<n) (g : Strategy n) (T : Three →ₗ[Bit] Observations n)
    (y : Observations n) (bin : Fin n → Head ⊕ O)
    (sums : ∀ v rest, (∑ z : FlipPattern, halfRange hn g ((y+T v)+Flips.binShift bin (Flips.flipBits z,rest)))
      ≤ 32*(2/5)) : OrbitBound hn g T y bin :=
  Flips.coset_bound (halfRange hn g) T bin y (2/5) sums

set_option maxRecDepth 8192 in
theorem Chart.local_coset (C : Chart hn g T y) (hT : Maximizes (halfRange hn g) T)
    (hy : 16/5 < exterior (halfRange hn g) T y) (axes : ∀ t x, AxisRow t x) (prices : ∀ a, PriceChecks a) :
    ∃ bin : Fin n → Head ⊕ Unit, OrbitBound hn g T y bin := by
  obtain ⟨a,old⟩ := C.normal_cases hT hy
  obtain ⟨m,e,place⟩ := C.input_equiv
  obtain ⟨side,heavy⟩ := exists_heavier a (C.site e)
  let assigned := fun l => binFor a (side l) (siteCode C.change (extend T y) l)
  let bin := fun l => (assigned l).elim (.inr () : Head ⊕ Unit) Sum.inl
  have route (l j) : bin l = .inl j ↔ assigned l=some j := by
    cases h : assigned l <;> simp [bin,h]
  exact ⟨bin,orbit_of_slices hn g T y bin (C.slices a old (axes _) (prices _) hT hy e place side heavy bin route)⟩

end Levine.FiveHats.Third
