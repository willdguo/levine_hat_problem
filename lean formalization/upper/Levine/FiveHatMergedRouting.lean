import Levine.FiveHatMergedBins

/-! On a fixed physical partition, a shared output hat always routes to
the heavier reference cell and uses its actual fourth-bit sign. -/

namespace Levine.FiveHats.Joint.MergedBins

open Anchor CutSpace FiniteGame Finset GraphRelabel HiddenSigns
open Distinct (Label)
open DistinctBins (Key chartKey physicalKey)
open scoped BigOperators Classical

def hit (s : Bool) (a : Fin 5) (side : Bool) (r : Label) (j : Head) : Prop :=
  (r = Paired.rawLabel s j ∨ r.val ^^^ (Paired.rawLabel s j).val = (Paired.mergedNormal a).val) ∧
    j ≠ Paired.low s a side

instance (s : Bool) (a : Fin 5) (side : Bool) (r : Label) (j : Head) :
    Decidable (hit s a side r j) := inferInstanceAs (Decidable ((_ ∨ _) ∧ _))

private theorem mode_hit : ∀ (s : Bool) (a : Fin 5) (side : Bool) (r : Label) (u : Bool) (j : Head),
    hit s a side r j → Paired.mode s a side r u = FirstCycle.headMode j (decide (r=Paired.rawLabel s j)) :=
  by decide +kernel

private theorem mode_miss : ∀ (s : Bool) (a : Fin 5) (side : Bool) (r : Label) (u : Bool),
    (∀ j, ¬ hit s a side r j) → Paired.mode s a side r u = (5,u) := by decide +kernel

variable {n : ℕ} {hn : 0<n} {g : Strategy n} {T : Three →ₗ[Bit] Observations n}
    {y z : Observations n} {s t : Bool}

noncomputable def partition (A : CycleChart hn g T y s) (a : Fin 5) (l : Fin n) : Bin :=
  assign A.change s a (physicalKey T l) (rootSide A a l)

theorem bin_spec {A : CycleChart hn g T y s} {B : CycleChart hn g T z t} (a b : Fin 5)
    (normalA : Triangle.oldNormal A.change = Paired.mergedNormal a)
    (normalB : Triangle.oldNormal B.change = Paired.mergedNormal b) (h : CellAgreement A B)
    (order : Bool ≃ Bool) (lo : ∀ v, h.cells (Paired.low s a v) = Paired.low t b (order v))
    (u : Bin ≃ Head ⊕ Fin 4) (named : ∀ j, u (name A.change s a j) = .inl (h.cells j))
    (l : Fin n) (j : Head) : u (partition A a l) = .inl j ↔
    hit t b (order (rootSide A a l)) (siteCode B.change (extend T z) l) j := by
  let i := h.cells.symm j
  have ij : h.cells i = j := h.cells.apply_symm_apply j
  have named' : u (name A.change s a i) = .inl j := (named i).trans (congrArg Sum.inl ij)
  have kk : key A.change s i = key B.change t j := (h.key i).trans (congrArg (key B.change t) ij)
  have ll : i ≠ Paired.low s a (rootSide A a l) ↔ j ≠ Paired.low t b (order (rootSide A a l)) := by
    rw [← lo, ←ij, h.cells.injective.ne_iff]
  rw [←named',u.injective.eq_iff]
  change assign A.change s a _ _ = name A.change s a i ↔ _
  rw [assign_eq _ _ _ normalA,kk,ll]
  change _ = chartKey B.change _ ∧ _ ↔ (_ ∨ _) ∧ _
  rw [←DistinctBins.key_site B.change T z l,DistinctBins.key_eq,Triangle.old_coordinate_fiber,normalB]

theorem actual_mode (B : CycleChart hn g T z t) (b : Fin 5)
    (normal : Triangle.oldNormal B.change = Paired.mergedNormal b)
    (side : Fin n → Bool) (bin : Fin n → Head ⊕ Fin 4)
    (route : ∀ l j, bin l = .inl j ↔ hit t b (side l) (siteCode B.change (extend T z) l) j)
    (v : Three) (rest : Fin 4 → Bit) (l : Fin n) :
    let tw := fun j => seedBit B.change v (Paired.rawLabel t j)
    let fixed := (z + T v) + Flips.binShift bin (tw,0)
    let m := Flips.modeAt bin fixed rest l
    Paired.mode t b (side l) (siteCode B.change (extend T z) l) m.2 = m := by
  let r := siteCode B.change (extend T z) l
  let tw := fun j => seedBit B.change v (Paired.rawLabel t j)
  let fixed := (z + T v) + Flips.binShift bin (tw,0)
  change Paired.mode t b (side l) r (Flips.modeAt bin fixed rest l).2 = Flips.modeAt bin fixed rest l
  cases hb : bin l with
  | inl j =>
    have hits := (route l j).mp hb
    have key : Triangle.oldCoordinate B.change r = Triangle.oldCoordinate B.change (Paired.rawLabel t j) :=
      (Triangle.old_coordinate_fiber B.change r _).mpr (normal ▸ hits.1)
    have sign := physical_bin_sign B.change T z v l (Paired.rawLabel t j) key
    have fixed_sign : fixed l = (z+T v) l + tw j := by
      change (z+T v) l + (bin l).elim tw 0 = _
      rw [hb]
      rfl
    rw [mode_hit _ _ _ _ _ _ hits]
    change bitToHat ((z+T v) l + tw j) = decide (r=Paired.rawLabel t j) at sign
    simp only [Flips.modeAt,hb,fixed_sign,sign]
    rfl
  | inr k =>
    have miss (j : Head) : ¬ hit t b (side l) r j := fun hm => by simpa [hb] using (route l j).mpr hm
    rw [mode_miss _ _ _ _ _ miss]
    simp only [Flips.modeAt,hb]

private theorem local_upper (B : CycleChart hn g T z t) (b : Fin 5)
    (normal : Triangle.oldNormal B.change = Paired.mergedNormal b)
    (hT : Maximizes (halfRange hn g) T) (hz : 16/5 < exterior (halfRange hn g) T z)
    {m : ℕ} (e : Hat m ≃ Fin n) (place : ∀ j : Head, e (.inl (Joint.order t j)) = B.hats j)
    (side : Fin n → Bool) (heavy : (B.physicalInputs e b).Heavier side)
    (os : FlipPattern → Word m → Bool) :
    Distinct.actualMeanHalfRange ((B.physicalInputs e b).chosenRule side
      (siteCode B.change (extend T z)) os) ≤ 2/5 := by
  obtain ⟨cuts,least⟩ := B.local_bounds hT hz e place
  cases t
  · apply Paired.First.upper_with_ties b _ _ _ side heavy
    intro j
    exact cuts (Paired.First.cut j)
  · have slot : Triangle.oldSlot B.change = Paired.Second.oldCut b := by
      apply (by decide : Function.Injective Triangle.Price.normal)
      rw [Triangle.oldSlot_normal,normal]
      exact (by decide : ∀ a : Fin 5, Paired.mergedNormal a = Triangle.Price.normal (Paired.Second.oldCut a)) b
    rw [slot] at least
    exact Paired.Second.upper_with_ties b _ _ _ side heavy (cuts _) least

/-- The single fixed root partition supplies the true slice bound for
each second high chart whose two physical cells agree with the root. -/
theorem slices {A : CycleChart hn g T y s} (B : CycleChart hn g T z t) (a b : Fin 5)
    (normalA : Triangle.oldNormal A.change = Paired.mergedNormal a)
    (normalB : Triangle.oldNormal B.change = Paired.mergedNormal b) (h : CellAgreement A B)
    (hT : Maximizes (halfRange hn g) T) (hz : 16/5 < exterior (halfRange hn g) T z) :
    ∃ u : Bin ≃ Head ⊕ Fin 4, ∀ v rest, ∃ (twist : Head → Bit) (rev : Bool) (m : ℕ)
      (e : Hat m ≃ Fin n) (f : Distinct.Rule m), (∀ x hidden, (f x hidden).2 =
      Flips.modeAt (fun l => u (partition A a l)) ((z+T v)+Flips.binShift (fun l => u (partition A a l))
        (twist,0)) rest (Flips.chartStrategy rev g (Flips.inputs e (x,hidden)))) ∧
        Distinct.actualMeanHalfRange f ≤ 2/5 := by
  obtain ⟨u0,names⟩ := relabel A.change s a normalA
  let u := u0.trans (Equiv.sumCongr h.cells (Equiv.refl (Fin 4)))
  have names' (j : Head) : u (name A.change s a j) = .inl (h.cells j) := by simp [u,names]
  obtain ⟨orient,low,high⟩ := order_pair a b normalA normalB h
  let side := fun l => orient (rootSide A a l)
  let bin := fun l => u (partition A a l)
  obtain ⟨m,e,place⟩ := B.input_equiv
  let p := B.physicalInputs e b
  have heavy : p.Heavier side := by
    intro l
    change (∑ q, (B.physicalInputs e b).mass l _ q) ≤ ∑ q, (B.physicalInputs e b).mass l _ q
    rw [B.local_mass b e place,B.local_mass b e place]
    change B.physicalMass l (Paired.low t b (orient (rootSide A a l))) ≤
      B.physicalMass l (Paired.high t b (orient (rootSide A a l)))
    rw [←low,←high,←h.mass,←h.mass]
    exact prefer_root A a l
  refine ⟨u,fun v rest => ?_⟩
  let twist := fun j => seedBit B.change v (Paired.rawLabel t j)
  let fixed := (z+T v)+Flips.binShift bin (twist,0)
  let os := fun x w => (Flips.modeAt bin fixed rest (p.choose x w)).2
  refine ⟨twist,B.change.reverseAll,m,e,p.chosenRule side (siteCode B.change (extend T z)) os,?_,
    local_upper B b normalB hT hz e place side heavy os⟩
  intro x w
  exact actual_mode B b normalB side bin (bin_spec a b normalA normalB h orient low u names') v rest (p.choose x w)

end Levine.FiveHats.Joint.MergedBins
