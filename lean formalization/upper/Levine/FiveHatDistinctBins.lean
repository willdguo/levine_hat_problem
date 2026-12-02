import Levine.FiveHatCycleInputs
import Levine.FiveHatOldVertices

/-! The physical old-frequency partition for distinct cycle normals.
Each old frequency is its three values on a fixed basis of the
physical anchor, so the eight bins are independent of the seed. -/

namespace Levine.FiveHats.Joint.DistinctBins

open Anchor CutSpace FiniteGame Finset HiddenSigns
open Distinct (Label Mode)
open Exclusions (Slot)
open scoped BigOperators Classical

abbrev Key := Fin 3 → Bit

def axis (i : Fin 3) : Three := fun j => if i = j then 1 else 0

def physicalKey {n : ℕ} (T : Three →ₗ[Bit] Observations n) (l : Fin n) : Key := fun i => T (axis i) l

def chartKey (c : GraphRelabel.Change) (r : Label) : Key := fun i => Triangle.oldCoordinate c r (axis i)

theorem key_site {n : ℕ} (c : GraphRelabel.Change) (T : Three →ₗ[Bit] Observations n)
    (y : Observations n) (l : Fin n) : chartKey c (siteCode c (extend T y) l) = physicalKey T l := by
  funext i
  exact congrFun (site_old c T y l) (axis i)

private def oldForm (c : GraphRelabel.Change) (r : Label) : Three →ₗ[Bit] Bit :=
  (Triangle.undoLabel c r).comp (LinearMap.inl Bit Three Bit)

theorem key_eq (c : GraphRelabel.Change) (r v : Label) :
    chartKey c r = chartKey c v ↔ Triangle.oldCoordinate c r = Triangle.oldCoordinate c v := by
  constructor
  · intro h
    have coord (i : Fin 3) : oldForm c r (axis i) = oldForm c v (axis i) := congrFun h i
    have basis : ∀ w : Three, (∑ i, w i • axis i) = w := by decide +kernel
    funext w
    change oldForm c r w = oldForm c v w
    rw [← basis w, map_sum, map_sum]
    simp only [map_smul,coord]
  · intro h
    funext i
    exact congrFun h (axis i)

def hit (s : Bool) (a : Fin 5) (r : Label) (j : Head) : Bool :=
  decide (r = Paired.rawLabel s j ∨ r.val ^^^ (Paired.rawLabel s j).val = (distinctNormal s a).val)

def cellFor (s : Bool) (a : Fin 5) (r : Label) : Option Head :=
  if hit s a r 0 then some 0 else if hit s a r 1 then some 1 else if hit s a r 2 then some 2
  else if hit s a r 3 then some 3 else if hit s a r 4 then some 4 else none

theorem cell_spec : ∀ s a r j, cellFor s a r = some j ↔
    r = Paired.rawLabel s j ∨ r.val ^^^ (Paired.rawLabel s j).val = (distinctNormal s a).val := by decide +kernel

def routed (s : Bool) (a : Fin 5) (r : Label) (os : Bool) : Mode :=
  match cellFor s a r with
  | some j => FirstCycle.headMode j (decide (r = Paired.rawLabel s j))
  | none => (5,os)

private theorem ref_injective (c : GraphRelabel.Change) (s : Bool) (a : Fin 5)
    (normal : Triangle.oldNormal c = distinctNormal s a) :
    Function.Injective (fun j => chartKey c (Paired.rawLabel s j)) := by
  intro i j h
  have h' := (Triangle.old_coordinate_fiber c _ _).mp ((key_eq c _ _).mp h)
  rw [normal] at h'
  exact (by decide +kernel : ∀ (s : Bool) (a : Fin 5) (i j : Head),
    Paired.rawLabel s i = Paired.rawLabel s j ∨
      (Paired.rawLabel s i).val ^^^ (Paired.rawLabel s j).val = (distinctNormal s a).val → i = j) s a i j h'

theorem outside_count {X : Type*} [Fintype X] (e : Head ↪ X) :
    outsideCount e = Fintype.card X - 5 := by
  unfold outsideCount
  rw [Fintype.card_compl_set,Fintype.card_range]
  rfl

noncomputable def completeOfCount {X : Type*} [Fintype X] (e : Head ↪ X) (m : ℕ)
    (hm : outsideCount e = m) : Head ⊕ Fin m ≃ X := hm ▸ completeInput e

theorem completeOfCount_left {X : Type*} [Fintype X] (e : Head ↪ X) (m : ℕ) (hm : outsideCount e = m)
    (j : Head) : completeOfCount e m hm (.inl j) = e j := by subst m; rfl

/-- Each high seed may choose its five named old frequencies as the active
bins. The underlying physical key on output hats stays fixed. -/
theorem relabel (c : GraphRelabel.Change) (s : Bool) (a : Fin 5)
    (normal : Triangle.oldNormal c = distinctNormal s a) :
    ∃ b : Key ≃ Head ⊕ Fin 3, ∀ j : Head, b (chartKey c (Paired.rawLabel s j)) = .inl j := by
  let e : Head ↪ Key := ⟨fun j => chartKey c (Paired.rawLabel s j), ref_injective c s a normal⟩
  have hc : outsideCount e = 3 := by
    rw [outside_count]
    decide
  refine ⟨(completeOfCount e 3 hc).symm, fun j => ?_⟩
  exact (completeOfCount e 3 hc).symm_apply_eq.mpr (completeOfCount_left e 3 hc j).symm

private theorem first_mode : ∀ a r os, routed false a r os = FirstCycle.decodeMode a r os := by decide +kernel

private theorem second_mode (a : Fin 5) (r : Label) (os : Bool) :
    routed true a r os = Distinct.decodeMode a r os := by
  classical
  unfold Distinct.decodeMode
  split
  next hp =>
    exact (by decide +kernel : ∀ a r os (j : Head), r = Distinct.labels j →
      routed true a r os = FirstCycle.headMode j true) a r os hp.choose hp.choose_spec
  next hp =>
    split
    next hn =>
      exact (by decide +kernel : ∀ a r os (j : Head), r = Distinct.pairedLabel j a →
        routed true a r os = FirstCycle.headMode j false) a r os hn.choose hn.choose_spec
    next hn =>
      exact (by decide +kernel : ∀ a r os, (¬ ∃ i : Head, r = Distinct.labels i) →
        (¬ ∃ i : Head, r = Distinct.pairedLabel i a) → routed true a r os = (5,os)) a r os hp hn

def rule {m : ℕ} (s : Bool) (a : Fin 5) (choose : FlipPattern → Word m → Label)
    (os : FlipPattern → Word m → Bool) : Distinct.Rule m :=
  fun x h => (choose x h,routed s a (choose x h) (os x h))

theorem bound {m : ℕ} (s : Bool) (a : Fin 5) (choose : FlipPattern → Word m → Label)
    (os : FlipPattern → Word m → Bool) (cuts : ∀ t : Slot, 16/5 ≤ Distinct.average
      (fun x h => (Exclusions.exterior (cycleShape s) t (graphWord s x) (choose x h) : ℚ))) :
    Distinct.actualMeanHalfRange (rule s a choose os) ≤ 2/5 := by
  cases s
  · have hr : rule false a choose os = FirstCycle.ruleOfDecoder a choose os := by
      funext x h
      exact Prod.ext rfl (first_mode _ _ _)
    rw [hr]
    exact FirstCycle.upper_for_every_decoder a choose os (fun i => cuts (FirstCycle.cutSlot a i))
  · have hr : rule true a choose os = Distinct.ruleOfDecoder a choose os := by
      funext x h
      exact Prod.ext rfl (second_mode _ _ _)
    rw [hr]
    exact Distinct.upper_for_every_decoder a choose os (fun i => cuts (Distinct.chosenCut i))

end Levine.FiveHats.Joint.DistinctBins
