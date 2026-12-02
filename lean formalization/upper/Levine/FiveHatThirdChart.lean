import Levine.FiveHatThirdData
import Levine.FiveHatPhysicalCuts

/-! The third five-hat record and its physical graph rows, including
the old row's minimizing property used to discard six normals. -/

namespace Levine.FiveHats.Third

open Anchor CutSpace FiniteGame Finset GraphRelabel HiddenSigns Joint QuotientBridge
open Distinct (Label)
open Exclusions (Slot)
open scoped BigOperators Classical

def signature : Terminal.Signature := ⟨464,[21841,10945,6174,24614,1960]⟩

theorem core_one : Terminal.Catalogue.cores[1] = signature := by decide

structure Chart {n : ℕ} (hn : 0<n) (g : Strategy n) (T : Three →ₗ[Bit] Observations n)
    (y : Observations n) where
  change : GraphRelabel.Change
  hats : Head ↪ Fin n
  placed : let i := OrderedChart.head hn g (extend T y)
           let j := OrderedChart.tail hn g (extend T y)
           Exclusions.Realizes 2 hats (change.head i j) (change.head j i)

variable {n : ℕ} {hn : 0<n} {g : Strategy n} {T : Three →ₗ[Bit] Observations n} {y : Observations n}

theorem Chart.of_occurs (o : OccursOnChart hn g T y signature) : Nonempty (Chart hn g T y) := by
  obtain ⟨c,f,inj,edge⟩ := o
  have small (i : Head) : i.val ∈ {k | k < signature.stars.length} := i.isLt
  let e : Head ↪ Fin n := ⟨fun k => f k.val,fun i j h => Fin.ext (inj (small i) (small j) h)⟩
  have literal : ∀ v : Slot, GraphRecord.ends signature.orientation signature.stars (v.val+1) =
      [(Exclusions.edge 2 v).1.val,(Exclusions.edge 2 v).2.val] := by decide +kernel
  refine ⟨⟨c,e,fun v => ?_⟩⟩
  have h := edge v
  rw [literal] at h
  simp only [List.map_cons,List.map_nil,List.cons.injEq,and_true] at h
  exact ⟨h.1.symm,h.2.symm⟩

private theorem row_expect (e : Head ↪ Fin n) {i j : Point → Fin n}
    (placed : Exclusions.Realizes (2 : Fin 3) e i j) (f : Word n → Four →ₗ[Bit] Bit) (t : Slot) :
    rowMean i j f (numbered t) = 𝔼 x : Word n,
      (Exclusions.exterior (2 : Fin 3) t (FiveHatAnchor.code (fun k => x (e k)))
        (SevenPhysical.label (f x)) : ℝ) := by
  have inside : ∀ t v : Slot, SevenHat.oddDot (t.val+1) (v.val+1) =
      member (numbered t).1 (numbered v) := by decide +kernel
  have hc (x : Word n) (v : Slot) :
      (Exclusions.bit (FiveHatAnchor.code (fun k => x (e k))) (Exclusions.edge (2 : Fin 3) v).1 -
        Exclusions.bit (FiveHatAnchor.code (fun k => x (e k))) (Exclusions.edge (2 : Fin 3) v).2) *
        Exclusions.phase (SevenPhysical.label (f x)) v = CutSpace.value i j f x (numbered v) := by
    change (FiveHatAnchor.bit _ _ - FiveHatAnchor.bit _ _) * _ = _
    simp only [Exclusions.phase, CutSpace.value, FiveHatAnchor.bit_code, SevenPhysical.label_sign,
      (placed v).1, (placed v).2]
  rw [Fintype.expect_eq_sum_div_card,rowMean]
  congr 1
  simp only [rowSum,Exclusions.exterior,inside,hc,← Int.cast_sum]
  rw [← numbered.sum_comp (fun v => if member (numbered t).val v then ∑ x,CutSpace.value i j f x v else 0)]
  rw [Finset.sum_comm (f:=fun (x : Word n) (v : Slot) => _)]
  congr 1
  apply Finset.sum_congr rfl
  intro v _
  split <;> simp_all

noncomputable def Chart.raw (C : Chart hn g T y) (t : Slot) (x : Word n) : ℤ :=
  Exclusions.exterior (2 : Fin 3) t
    (FiveHatAnchor.code (fun i => (x (C.hats i)).xor C.change.reverseAll))
    (siteCode C.change (extend T y) (g x))

private theorem Chart.changed_row (C : Chart hn g T y) (t : Slot) :
    let S := extend T y
    let i := OrderedChart.head hn g S
    let j := OrderedChart.tail hn g S
    let f := fun x => selectedLabel S (g x)
    rowMean (C.change.head i j) (C.change.head j i) (C.change.selector f) (numbered t) =
      𝔼 x : Word n, (C.raw t x : ℝ) := by
  dsimp only
  let f := fun x => selectedLabel (extend T y) (g x)
  let z := fun x : Word n => (Exclusions.exterior (2 : Fin 3) t
    (FiveHatAnchor.code (fun i => x (C.hats i))) (SevenPhysical.label (C.change.selector f x)) : ℝ)
  have r := row_expect C.hats C.placed (C.change.selector f) t
  change _ = 𝔼 x : Word n, z x at r
  rw [← AnchorPrice.word_expect C.change z] at r
  apply r.trans
  apply Finset.expect_congr rfl
  intro x _
  have inv : C.change.word (C.change.word x) = x := by
    cases h : C.change.reverseAll <;> simp [Change.word,h]
  have hat : (fun i => C.change.word x (C.hats i)) = fun i => (x (C.hats i)).xor C.change.reverseAll := by
    funext i
    cases h : C.change.reverseAll <;> simp [Change.word,h,FiniteGame.flip]
  simp only [z,Change.selector,inv,hat,Chart.raw,siteCode,f]

/-- Each of the fifteen physical expectations dominates the old exterior,
and its own old normal attains equality. -/
theorem Chart.rows (C : Chart hn g T y) (hT : Maximizes (halfRange hn g) T) :
    (∀ t, exterior (halfRange hn g) T y ≤ 𝔼 x : Word n, (C.raw t x : ℝ)) ∧
      (𝔼 x : Word n, (C.raw (Triangle.oldSlot C.change) x : ℝ)) = exterior (halfRange hn g) T y := by
  let S := extend T y
  let i := OrderedChart.head hn g S
  let j := OrderedChart.tail hn g S
  let f := fun x => selectedLabel S (g x)
  have h := bounds_change C.change i j f (physical_bounds hn g hT y i j f (OrderedChart.range_eq hn g S)).1
  exact ⟨fun t => (h (numbered t)).trans_eq (C.changed_row t),
    (C.changed_row _).symm.trans (Triangle.changed_old_mean hn g T y _)⟩

/-- Apply one of the six excluded-normal certificates after an arbitrary signed graph coordinate change. -/
private theorem Chart.not_rejected (C : Chart hn g T y) (hT : Maximizes (halfRange hn g) T)
    (hy : 16/5 < exterior (halfRange hn g) T y) (k : Fin 16)
    (hs : Exclusions.shape k = 2) (ha : Exclusions.anchor k = Triangle.oldSlot C.change) : False := by
  let S := extend T y
  let i := OrderedChart.head hn g S
  let j := OrderedChart.tail hn g S
  let c := C.change
  let f := c.selector fun x => selectedLabel S (g x)
  let a := fun t => Exclusions.actualCut (c.head i j) (c.head j i) f t
  have he (t : Slot) : (a t : ℝ) = 𝔼 x : Word n, (C.raw t x : ℝ) := by
    have eq : (a t : ℝ) = rowMean (c.head i j) (c.head j i) f (numbered t) := by
      change (((rowSum (c.head i j) (c.head j i) f (numbered t) : ℚ) / wordCount n : ℚ) : ℝ) = _
      simp only [Rat.cast_div, Rat.cast_intCast, Rat.cast_natCast, rowMean]
    exact eq.trans (C.changed_row t)
  obtain ⟨lower,atOld⟩ := C.rows hT
  have hmin (t : Slot) : a (Exclusions.anchor k) ≤ a t := by
    have hh : (a (Exclusions.anchor k) : ℝ) ≤ (a t : ℝ) := by
      rw [he,he,ha,atOld]
      exact lower t
    exact_mod_cast hh
  obtain ⟨t,ht⟩ := Exclusions.exists_low_physical_cut k C.hats (i := c.head i j) (j := c.head j i)
    (by rw [hs]; exact C.placed) f hmin
  change a t < 16/5 at ht
  have htr : (a t : ℝ) < ((16/5 : ℚ) : ℝ) := Rat.cast_lt.mpr ht
  rw [he] at htr
  norm_num at htr
  exact (not_lt_of_ge (lower t)) (htr.trans hy)

/-- Every high occurrence of the actual third graph has one of the nine priced normals. -/
theorem Chart.normal_cases (C : Chart hn g T y) (hT : Maximizes (halfRange hn g) T)
    (hy : 16/5 < exterior (halfRange hn g) T y) : ∃ a : Normal, Triangle.oldNormal C.change = normal a := by
  have list : ∀ v : Slot, (∃ k : Fin 16, Exclusions.shape k = 2 ∧ Exclusions.anchor k = v) ∨
      ∃ a : Normal, Triangle.Price.normal v = normal a := by decide +kernel
  rcases list (Triangle.oldSlot C.change) with ⟨k,sh,old⟩ | h
  · exact (C.not_rejected hT hy k sh old).elim
  · rwa [Triangle.oldSlot_normal] at h

theorem Chart.input_equiv (C : Chart hn g T y) :
    ∃ (m : ℕ) (e : Hat m ≃ Fin n), ∀ i : Head, e (.inl i) = C.hats i :=
  ⟨outsideCount C.hats,completeInput C.hats,fun _ => rfl⟩

noncomputable def Chart.site {m : ℕ} (C : Chart hn g T y) (e : Hat m ≃ Fin n)
    (x : FlipPattern) (h : Word m) : Fin n :=
  Flips.chartStrategy C.change.reverseAll g (Flips.inputs e (x,h))

theorem Chart.local_row {m : ℕ} (C : Chart hn g T y) (e : Hat m ≃ Fin n)
    (place : ∀ i : Head, e (.inl i) = C.hats i) (t : Slot) :
    Distinct.average (fun x h => (Exclusions.exterior 2 t (graphWord x)
      (siteCode C.change (extend T y) (C.site e x h)) : ℚ)) = 𝔼 w : Word n, (C.raw t w : ℚ) := by
  rw [average_pair]
  apply Fintype.expect_equiv ((Flips.inputs e).trans (flipChoice n C.change.reverseAll))
  intro q
  have samples (k : Head) : Flips.inputs e q (C.hats k) = Flips.visible q.1 k := by
    rw [← place]
    change Sum.elim (Flips.visible q.1) q.2 (e.symm (e (.inl k))) = _
    rw [e.symm_apply_apply]
    rfl
  have word : graphWord q.1 = FiveHatAnchor.code (fun k =>
      ((flipChoice n C.change.reverseAll (Flips.inputs e q)) (C.hats k)).xor C.change.reverseAll) := by
    simp only [flip_choice_bit,samples,graphWord]
  have reads : Flips.chartStrategy C.change.reverseAll g (Flips.inputs e q) =
      g (flipChoice n C.change.reverseAll (Flips.inputs e q)) := by cases C.change.reverseAll <;> rfl
  simp only [Equiv.trans_apply,Chart.raw,Chart.site,word,reads]

theorem Chart.local_high {m : ℕ} (C : Chart hn g T y) (hT : Maximizes (halfRange hn g) T)
    (hy : 16/5 < exterior (halfRange hn g) T y) (e : Hat m ≃ Fin n)
    (place : ∀ i : Head, e (.inl i) = C.hats i) (t : Slot) :
    16/5 ≤ Distinct.average (fun x h => (Exclusions.exterior 2 t (graphWord x)
      (siteCode C.change (extend T y) (C.site e x h)) : ℚ)) := by
  rw [C.local_row e place]
  let v : ℚ := 𝔼 w : Word n, (C.raw t w : ℚ)
  have cv : (v : ℝ) = 𝔼 w : Word n, (C.raw t w : ℝ) := by
    simp only [v,Fintype.expect_eq_sum_div_card,Rat.cast_div,Rat.cast_sum,Rat.cast_intCast,Rat.cast_natCast]
  have h : (((16/5 : ℚ) : ℝ)) ≤ (v : ℝ) := by
    rw [cv]
    exact (by norm_num : ((16/5 : ℚ) : ℝ) = 16/5) |>.trans_le (hy.le.trans ((C.rows hT).1 t))
  exact Rat.cast_le.mp h

end Levine.FiveHats.Third
