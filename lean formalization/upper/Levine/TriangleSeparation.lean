import Levine.CollisionPrices
import Levine.ProfileData
import Levine.Atlas

/-! A single high repeated triangle forces every other listed high graph
on that anchor to be another repeated triangle. The exceptional seven-hat
graph shares six old positions, whose negative signs force a triangle error. -/

namespace Levine.Collision

open FiniteGame Anchor CutSpace QuotientBridge GraphRelabel Terminal
open scoped BigOperators Classical

private theorem shared_copy : ∀ v ∈ SevenHat.shared, ∃ w : Slot,
    v≠w ∧ OldProfile.old 5 v ∧ OldProfile.old 5 w ∧ SevenHat.edge v=SevenHat.edge w := by decide

private theorem bad_witness (x : SevenHat.Word) (r : SevenHat.Label) (h : SevenHat.bad x r=1) :
    ∃ v ∈ SevenHat.shared, SevenHat.cost x r v < 0 := by
  have ht : SevenHat.shared.any (fun v => decide (SevenHat.cost x r v < 0))=true := by
    by_contra! no
    simp [SevenHat.bad,no] at h
  simpa only [List.any_eq_true,decide_eq_true_eq] using ht

theorem seven_error_forces_mistake {n : ℕ} {hn : 0<n} {g : Strategy n} {T : Three →ₗ[Bit] Observations n}
    {y : Observations n} (R : Triangle.RepeatedRealization hn g T y) (hT : Maximizes (halfRange hn g) T)
    (hy : 16/5 < exterior (halfRange hn g) T y) (z : Observations n) (d : Change)
    (s₆ : (Triangle.oldSlot d).val=5) (e : Fin 7 ↪ Fin n)
    (he : let i := OrderedChart.head hn g (extend T z)
          let j := OrderedChart.tail hn g (extend T z)
          SevenPhysical.Realizes e (d.head i j) (d.head j i)) (x : Word n)
    (bad : SevenHat.bad (SevenPhysical.visible (fun k => x (e k)))
      (SevenPhysical.label (read g T z d x))=1) : mistake R (R.change.word (d.word x)) := by
  obtain ⟨v,hv,neg⟩ := bad_witness _ _ bad
  obtain ⟨w,ne,ov,ow,copy⟩ := shared_copy v hv
  have slot : Triangle.oldSlot d = 5 := Fin.ext s₆
  rw [←slot] at ov ow
  have ee (u : Slot) : edge hn g T z d u=(e (SevenHat.edge u).1,e (SevenHat.edge u).2) :=
    Prod.ext (he u).1 (he u).2
  have same : edge hn g T z d v=edge hn g T z d w := by rw [ee v,ee w,copy]
  have recognized (k : Fin n) (hk : Triangle.Price.incident k (edge hn g T z d v)) :
      k∈Set.range R.heads := by
    rw [R.heads_fixed hT hy,←old_heads hn g T z d]
    exact ⟨v,w,ne,ov,ow,hk,same ▸ hk⟩
  let t := (point R.change).symm (point d v)
  have pt : point R.change t = point d v := Equiv.apply_symm_apply ..
  have ho : OldProfile.old (Triangle.oldSlot R.change) t := (Triangle.oldSlot_old R.change t).mpr
    (show (point R.change t).val.2=0 from pt ▸ (Triangle.oldSlot_old d v).mp ov)
  have in_triangle (k : Fin n) (ht : Triangle.Price.incident k (edge hn g T y R.change t)) :
      k∈Set.range R.heads := by
    have tail := (incidence hn g T y R.change ho k).mp ht
    rw [pt] at tail
    exact recognized k ((incidence hn g T z d ov k).mpr tail)
  have value₇ : cost hn g T z d x v < 0 := by
    rwa [SevenPhysical.physical_cost e he (read g T z d) x v] at neg
  by_contra good
  have nonneg := good_cost R t _ (in_triangle _ (Or.inl rfl)) (in_triangle _ (Or.inr rfl)) good
  rw [old_cost hn g T z d x ov] at value₇
  rw [old_cost hn g T y R.change _ ho,pt,word_word] at nonneg
  exact (not_lt_of_ge nonneg) value₇

theorem seven_impossible {n : ℕ} {hn : 0<n} {g : Strategy n} {T : Three →ₗ[Bit] Observations n}
    {y : Observations n} (R : Triangle.RepeatedRealization hn g T y) (hT : Maximizes (halfRange hn g) T)
    (hy : 16/5 < exterior (halfRange hn g) T y) (z : Observations n) (d : Change)
    (s₆ : (Triangle.oldSlot d).val=5)
    (occ : let i := OrderedChart.head hn g (extend T z)
           let j := OrderedChart.tail hn g (extend T z)
           OldProfile.seven.Realizes (d.head i j) (d.head j i)) :
    exterior (halfRange hn g) T z < 16/5 := by
  let i := OrderedChart.head hn g (extend T z)
  let j := OrderedChart.tail hn g (extend T z)
  let f := fun x => selectedLabel (extend T z) (g x)
  obtain ⟨e,he⟩ := seven_placement occ
  have herr := seven_error_le e (read g T z d) (mistake R) d R.change
    (seven_error_forces_mistake R hT hy z d s₆ e he)
  have realBound := herr.trans (mistake_mass R hT hy)
  have small : SevenHat.errorMass (SevenPhysical.law e (read g T z d)) ≤ 3/80 := by
    apply (Rat.cast_le (K := ℝ)).mp
    simpa only [Rat.cast_div,Rat.cast_ofNat] using realBound
  exact seven_low_of_rows _ _ _ e he
    (bounds_change d _ _ f (physical_bounds hn g hT z i j f (OrderedChart.range_eq hn g _)).1) small

/-- One realized high triangle suffices to classify all high observations
at this anchor, provided every high chart has a published terminal record. -/
theorem all_triangles_of_one {n : ℕ} (hn : 0<n) (g : Strategy n) (T : Three →ₗ[Bit] Observations n)
    (hT : Maximizes (halfRange hn g) T)
    (listed : ∀ z, 16/5 < exterior (halfRange hn g) T z →
      ∃ s ∈ Catalogue.published, OccursOnChart hn g T z s)
    {y : Observations n} (hy : 16/5 < exterior (halfRange hn g) T y)
    (R : Triangle.RepeatedRealization hn g T y) :
    ∀ z, 16/5 < exterior (halfRange hn g) T z → ∃ r ∈ Triangle.Roster.records,
       OccursOnChart hn g T z (Catalogue.triangleSignature r) := by
  intro z hz
  obtain ⟨s,listed',occ⟩ := listed z hz
  rcases remaining_record_of_published hn g hT z hz listed' occ with ht|other
  · obtain ⟨r,hr,rfl⟩ := ht
    exact ⟨r,hr,occ⟩
  · obtain ⟨d,hd⟩ := occ
    obtain ⟨rfl,s₆⟩ := OldProfile.only_seven_on_same_anchor hn g T y z hT hy R other d hd
    exact ((not_lt_of_ge hz.le) (seven_impossible R hT hy z d s₆ hd)).elim

end Levine.Collision
