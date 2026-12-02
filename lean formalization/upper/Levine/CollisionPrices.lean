import Levine.CollisionEdges

/-! The two finite prices used when a seven-hat graph and a repeated
triangle have the same old edges. -/

namespace Levine.Collision

open FiniteGame Anchor CutSpace QuotientBridge GraphRelabel Terminal Finset
open scoped BigOperators Classical

theorem seven_placement {n : ℕ} {i j : Point → Fin n} (h : OldProfile.seven.Realizes i j) :
    ∃ e : Fin 7 ↪ Fin n, SevenPhysical.Realizes e i j := by
  obtain ⟨place,inj,hedge⟩ := h
  let e : Fin 7 ↪ Fin n := ⟨fun k => place k.val,
    fun a b he => Fin.ext (inj (show a.val < 7 from a.isLt) (show b.val < 7 from b.isLt) he)⟩
  have decoded : ∀ v : Slot, GraphRecord.ends OldProfile.seven.orientation OldProfile.seven.stars (v.val+1) =
      [(SevenHat.edge v).1.val,(SevenHat.edge v).2.val] := by decide
  refine ⟨e,fun v => ?_⟩
  specialize hedge v
  rw [decoded] at hedge
  simp only [List.map_cons,List.map_nil,List.cons.injEq,and_true] at hedge
  exact ⟨hedge.1.symm,hedge.2.symm⟩

theorem seven_low_of_rows {n : ℕ} (i j : Point → Fin n) (f : Word n → Four →ₗ[Bit] Bit)
    (e : Fin 7 ↪ Fin n) (he : SevenPhysical.Realizes e i j) {B : ℝ} (rows : Bounds B i j f)
    (small : SevenHat.errorMass (SevenPhysical.law e f) ≤ 3/80) : B < 16/5 := by
  let row (t : Slot) := Certificate.expectation SevenHat.uniform (SevenPhysical.law e f)
    (fun x r => (SevenHat.exterior t x r : ℚ))
  let K := univ.inf' univ_nonempty row
  have hK : SevenHat.BoundsAllExteriors (SevenPhysical.law e f) K := fun t => inf'_le _ (mem_univ t)
  have hl := (SevenHat.triangle_incompatible _ hK small).2
  obtain ⟨t,_,ht⟩ := Finset.exists_mem_eq_inf' univ_nonempty row
  change K = row t at ht
  rw [ht] at hl
  change Certificate.expectation _ _ _ < 16/5 at hl
  rw [SevenPhysical.realized_row e he f t] at hl
  apply (rows (numbered t)).trans_lt
  change (↑(∑ v : Point, if member (numbered t).1 v then ∑ x, value i j f x v else 0) : ℝ) /
    wordCount n < 16/5
  simpa only [Rat.cast_div,Rat.cast_intCast,Rat.cast_natCast,Rat.cast_ofNat]
    using (Rat.cast_lt (K := ℝ)).mpr hl

theorem mistake_mass {n : ℕ} {hn : 0<n} {g : Strategy n} {T : Three →ₗ[Bit] Observations n}
    {y : Observations n} (R : Triangle.RepeatedRealization hn g T y) (hT : Maximizes (halfRange hn g) T)
    (hy : 16/5 < exterior (halfRange hn g) T y) : Triangle.Price.mass (mistake R) ≤ 3/80 := by
  let i := OrderedChart.head hn g (extend T y)
  let j := OrderedChart.tail hn g (extend T y)
  let f := fun x => selectedLabel (extend T y) (g x)
  let t := Triangle.Price.normal (Triangle.oldSlot R.change)
  let h := Triangle.Price.hats R.heads
  let r := fun x => SevenPhysical.label (read g T y R.change x)
  have hb := bounds_change R.change i j f (physical_bounds hn g hT y i j f (OrderedChart.range_eq hn g _)).1
  have hl := (R.record.local_errors_of_rows _ _ _ _ hb R.place R.edges t (R.admissible hT hy) hy).1
  change Triangle.Price.bitErrors h r t + Triangle.Price.groupErrors h r t ≤
    (3/4)*(13/4-exterior (halfRange hn g) T y) at hl
  have eq : Triangle.Price.mass (mistake R) = Triangle.Price.bitErrors h r t + Triangle.Price.groupErrors h r t := by
    unfold Triangle.Price.bitErrors Triangle.Price.groupErrors Triangle.Price.mass
    rw [← add_div,← sum_add_distrib]
    congr 1
    apply sum_congr rfl
    intro x _
    change (if Triangle.Price.wrong (h x) (r x) then (1:ℝ) else 0) = _
    by_cases err : Triangle.Price.wrong (h x) (r x) <;>
      by_cases a : Triangle.Price.difference (h x) (r x) = t.val <;> simp [err,a]
  rw [eq]
  linarith

private theorem mass_reindex {n : ℕ} (c : Change) (P : Word n → Prop) :
    Triangle.Price.mass (P ∘ c.word)=Triangle.Price.mass P := by
  unfold Triangle.Price.mass
  cases b : c.reverseAll
  · simp [Function.comp,Change.word,b]
  · have E := (flipEquiv n).sum_comp (fun x => if P x then (1:ℝ) else 0)
    dsimp only [flipEquiv,Equiv.coe_fn_mk] at E
    simp only [Function.comp_apply,Change.word,b,if_true,E]

theorem seven_error_le {n : ℕ} (e : Fin 7 ↪ Fin n) (f : Word n → Four →ₗ[Bit] Bit)
    (P : Word n → Prop) (d c : Change)
    (h : ∀ x, SevenHat.bad (SevenPhysical.visible (fun k => x (e k))) (SevenPhysical.label (f x)) = 1 →
      P (c.word (d.word x))) :
    (SevenHat.errorMass (SevenPhysical.law e f) : ℝ) ≤ Triangle.Price.mass P := by
  let Q := (P ∘ c.word) ∘ d.word
  have hh : Triangle.Price.mass Q=Triangle.Price.mass P := (mass_reindex d _).trans (mass_reindex c P)
  rw [← hh,SevenHat.errorMass,SevenPhysical.expectation_actual,← div_eq_inv_mul]
  push_cast
  unfold Triangle.Price.mass
  apply div_le_div_of_nonneg_right _ (Nat.cast_nonneg _)
  apply sum_le_sum
  intro x _
  let w := SevenPhysical.visible (fun k => x (e k))
  let r := SevenPhysical.label (f x)
  change (SevenHat.bad w r : ℝ) ≤ if Q x then 1 else 0
  by_cases hb : SevenHat.bad w r=1
  · simp [hb,show Q x from h x hb]
  · have hz : SevenHat.bad w r=0 := by unfold SevenHat.bad at hb ⊢; split <;> simp_all
    rw [hz]
    split <;> norm_num

end Levine.Collision
