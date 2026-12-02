import Levine.BookPhysicalSigns

/-! The original book selector supplies both labels at once. Translating
the eight tests and reversing their fixed orientations gives exactly the
integer signs used by the book product price. -/

namespace Levine.Books.Signs

open Anchor CutSpace FiniteGame QuotientBridge SevenProduct
open scoped BigOperators Classical

noncomputable def orientationBit (k : Fin 15) (e f : Four) (p q : Label) (u : Square) : Bit :=
  p (liftFrame k e (AnchorPrice.threeEquiv u,1))+q f

/-- The two columns of the integer price correspond to equal lifts and
unequal lifts of one common old frequency. -/
theorem price_signs (k : Fin 15) (e f : Four) (he : Triangle.decode (normalCode k) e=1)
    (hf : Triangle.decode (normalCode k) f=1) (p q : Label)
    (offsets : CommonOld (Triangle.decode (normalCode k)) p q) (r s : Label) (same : Product.Compatible r s) :
    let l := SevenPhysical.label (read (liftFrame k e) p r)
    let j := SevenPhysical.label (read (liftFrame k f) q s)
    (l=j ∨ j=xor l (normalCode k)) ∧ ∀ u : Square, Product.productSign r s (AnchorPrice.threeEquiv u)=
      hatCharacter (orientationBit k e f p q u)*codeSign l j (priceSlots k e f he hf u).val := by
  dsimp only
  let L := liftFrame k e
  let R := liftFrame k f
  have co := readings_common _ L R (level k e) (common_old k e f) p q offsets r s same
  constructor
  · apply code_fiber _ _ _ _ e he
    simpa only [Triangle.decode_label] using co
  · intro u
    have ho : Triangle.decode (normalCode k) (R (0,1))=1 := by rw [last_lift k f hf];exact hf
    have h := physical_rh3 _ L R (level k e) (common_old k e f) ho p q offsets r s same u
    change Product.productSign r s _=hatCharacter (p (L (AnchorPrice.threeEquiv u,1))+q (R (0,1)))*
      zeta (read L p r) (read R q s) (L (AnchorPrice.threeEquiv u,0)+(L (0,1)+R (0,1))) at h
    rw [←zeta_code,Triangle.decode_label,Triangle.decode_label,priceSlots_value]
    change Product.productSign r s _=hatCharacter (p (L (AnchorPrice.threeEquiv u,1))+q f)*
      zeta (read L p r) (read R q s) (L (AnchorPrice.threeEquiv u,0)+(e+f))
    simpa only [L,R,last_lift k e he,last_lift k f hf] using h

private theorem undo_gauge (c : GraphRelabel.Change) (r : Code) :
    Triangle.undoLabel c ((Gauge.ofChange c).read r)=Triangle.decode r := by
  apply LinearMap.ext
  intro x
  simp only [Gauge.ofChange,encode_eq,Triangle.undoLabel,Triangle.decode_label,LinearMap.comp_apply,
    LinearMap.add_apply,LinearEquiv.coe_coe,LinearEquiv.apply_symm_apply]
  exact (by decide : ∀ a b : Bit,a+b+b=a) _ _

/-- The same identification applies directly to the thirty-two states
used in `CorePrices.DistinctPairChecks`, in both original chart gauges. -/
theorem state_rh3 (c d : GraphRelabel.Change) (k : Fin 15) (e f : Four)
    (he : Triangle.decode (normalCode k) e=1) (hf : Triangle.decode (normalCode k) f=1)
    (p q : Label) (offsets : CommonOld (Triangle.decode (normalCode k)) p q) (i : State) :
    let l := normalized c (liftFrame k e) p ((Gauge.ofChange c).read (first i))
    let j := normalized d (liftFrame k f) q ((Gauge.ofChange d).read (second i))
    (l=j ∨ j=xor l (normalCode k)) ∧ ∀ u : Square,phase u i=
      hatCharacter (orientationBit k e f p q u)*codeSign l j (priceSlots k e f he hf u).val := by
  dsimp only
  simp only [phase_eq,normalized,undo_gauge]
  exact price_signs k e f he hf p q offsets _ _ ((by decide : ∀ i : State,∀ t : Three,
    Triangle.decode (first i) (t,0)=Triangle.decode (second i) (t,0)) i)

private theorem read_inverse (L : Four ≃ₗ[Bit] Four) (offset r : Label) :
    read L offset ((r+offset).comp L.toLinearMap)=r := by
  apply LinearMap.ext
  intro w
  simp only [read,LinearMap.comp_apply,LinearMap.add_apply,LinearEquiv.coe_coe,LinearEquiv.apply_symm_apply]
  exact (by decide : ∀ a b : Bit,a+b+b=a) _ _

/-- Conversely, each compatible pair in the book table is represented
by the finite physical state model. This includes both full lifts in
each sign column. -/
theorem states_complete_for_book (c d : GraphRelabel.Change) (k : Fin 15) (e f : Four)
    (p q : Label) (offsets : CommonOld (Triangle.decode (normalCode k)) p q)
    (r s : Code) (allowed : r=s ∨ s=xor r (normalCode k)) : ∃ i : State,
    normalized c (liftFrame k e) p ((Gauge.ofChange c).read (first i))=r ∧
    normalized d (liftFrame k f) q ((Gauge.ofChange d).read (second i))=s := by
  have common : CommonOld (Triangle.decode (normalCode k)) (Triangle.decode r) (Triangle.decode s) := by
    rcases allowed with rfl|h
    · exact fun _ => rfl
    · intro v
      rw [h,←encode_add_code,encode_eq,Triangle.decode_label,LinearMap.add_apply,
        show Triangle.decode (normalCode k) v.val=0 from v.property,add_zero]
  let L := liftFrame k e
  let R := liftFrame k f
  let r' := (Triangle.decode r+p).comp L.toLinearMap
  let s' := (Triangle.decode s+q).comp R.toLinearMap
  have co : Product.Compatible r' s' := by
    intro u
    let v := oldEquiv _ L (level k e) u
    have h : L (u,0)=R (u,0) := common_old k e f u
    change Triangle.decode r (L (u,0))+p (L (u,0))=Triangle.decode s (R (u,0))+q (R (u,0))
    rw [←h]
    exact congrArg₂ (·+·) (common v) (offsets v)
  obtain ⟨i,hr,hs⟩ := states_complete r' s' co
  refine ⟨i,Triangle.decode_injective ?_,Triangle.decode_injective ?_⟩
  · rw [normalized,Triangle.decode_label,undo_gauge,hr]
    exact read_inverse L p _
  · rw [normalized,Triangle.decode_label,undo_gauge,hs]
    exact read_inverse R q _

/-- A fixed phase at a slot is absorbed by reversing its ordered endpoints. -/
def orient {I : Type*} (b : Bit) (e : I × I) : I × I := if b=0 then e else (e.2,e.1)

theorem orient_score {I : Type*} (b : Bit) (ed : I × I) (x : I → Bool) :
    indicator (x (orient b ed).1)-indicator (x (orient b ed).2) =
      hatCharacter b*(indicator (x ed.1)-indicator (x ed.2)) := by
  by_cases z : b=0
  · subst b
    simp only [orient,if_true,show hatCharacter 0=1 by decide,one_mul]
  · have hb : hatCharacter b = -1 := (by decide : ∀ a : Bit,a≠0 → hatCharacter a = -1) b z
    simp [orient,z,hb]

/-- Canonical endpoint assignment on the eight old slots. It depends on
the coordinate changes and the original test arrows, independently of
both the input word and the selected frequency. -/
noncomputable def priceEdges {I : Type*} (k : Fin 15) (e f : Four) (he : Triangle.decode (normalCode k) e=1)
    (hf : Triangle.decode (normalCode k) f=1) (p q : Label) (ed : Square → I × I) : BookSlot (normalCode k) → I × I :=
  fun v => let u:=(priceSlots k e f he hf).symm v;orient (orientationBit k e f p q u) (ed u)

theorem priceEdges_distinct {I : Type*} (k : Fin 15) (e f : Four) (he : Triangle.decode (normalCode k) e=1)
    (hf : Triangle.decode (normalCode k) f=1) (p q : Label) (ed : Square → I × I)
    (ne : ∀ u,(ed u).1≠(ed u).2) (v : BookSlot (normalCode k)) :
    (priceEdges k e f he hf p q ed v).1≠(priceEdges k e f he hf p q ed v).2 := by
  let u := (priceSlots k e f he hf).symm v
  change (orient (orientationBit k e f p q u) (ed u)).1≠(orient (orientationBit k e f p q u) (ed u)).2
  by_cases h : orientationBit k e f p q u=0
  · simpa only [orient,if_pos h] using ne u
  · simpa only [orient,if_neg h] using (ne u).symm

theorem physical_sum {I : Type*} (k : Fin 15) (e f : Four) (he : Triangle.decode (normalCode k) e=1)
    (hf : Triangle.decode (normalCode k) f=1) (p q : Label)
    (offsets : CommonOld (Triangle.decode (normalCode k)) p q) (ed : Square → I × I) (w : I → Bool)
    (r s : Label) (same : Product.Compatible r s) :
    let d := priceEdges k e f he hf p q ed
    let l := SevenPhysical.label (read (liftFrame k e) p r)
    let j := SevenPhysical.label (read (liftFrame k f) q s)
    (∑ u : Square,(indicator (w (ed u).1)-indicator (w (ed u).2))*Product.productSign r s (AnchorPrice.threeEquiv u))=
      ∑ v : BookSlot (normalCode k),(indicator (w (d v).1)-indicator (w (d v).2))*codeSign l j v.val := by
  dsimp only
  rw [←(priceSlots k e f he hf).sum_comp]
  apply Finset.sum_congr rfl
  intro u _
  rw [(price_signs k e f he hf p q offsets r s same).2 u]
  simp only [priceEdges,Equiv.symm_apply_apply,orient_score]
  ring

/-- All hidden input hats are still present in `g x`. Each genuine
physical book chart is decoded before it is put in the common frame. -/
theorem actual_book_rh3 {n : ℕ} {hn : 0<n} {g : Strategy n} {T : Three →ₗ[Bit] Observations n}
    {y z : Observations n} {b c : Kind} (A : CorePrices.Chart hn g T y (core b))
    (B : CorePrices.Chart hn g T z (core c)) (k : Fin 15) (e f : Four)
    (he : Triangle.decode (normalCode k) e=1) (hf : Triangle.decode (normalCode k) f=1) (p q : Label)
    (offsets : CommonOld (Triangle.decode (normalCode k)) p q) (x : Word n) :
    let l := normalized A.change (liftFrame k e) p (Triangle.actualCode A.change (extend T y) g x)
    let j := normalized B.change (liftFrame k f) q (Triangle.actualCode B.change (extend T z) g x)
    (l=j ∨ j=xor l (normalCode k)) ∧ ∀ u : Square,
      hatCharacter (selectedLabel (extend T (y+z)) (g x) (AnchorPrice.threeEquiv u,1))=
      hatCharacter (orientationBit k e f p q u)*codeSign l j (priceSlots k e f he hf u).val := by
  dsimp only
  simp only [normalized,Triangle.actualCode_undo,←Product.actual_product_sign]
  exact price_signs k e f he hf p q offsets _ _ (Product.actual_compatible T y z (g x))

/-- Taking the same zero offset on both charts removes the fixed sign.
The eight slots still undergo the translation determined by the two
independently chosen exterior lifts. -/
theorem actual_book_unshifted {n : ℕ} {hn : 0<n} {g : Strategy n} {T : Three →ₗ[Bit] Observations n}
    {y z : Observations n} {b c : Kind} (A : CorePrices.Chart hn g T y (core b))
    (B : CorePrices.Chart hn g T z (core c)) (k : Fin 15) (e f : Four)
    (he : Triangle.decode (normalCode k) e=1) (hf : Triangle.decode (normalCode k) f=1) (x : Word n) :
    let l := normalized A.change (liftFrame k e) 0 (Triangle.actualCode A.change (extend T y) g x)
    let j := normalized B.change (liftFrame k f) 0 (Triangle.actualCode B.change (extend T z) g x)
    (l=j ∨ j=xor l (normalCode k)) ∧ ∀ u : Square,
      hatCharacter (selectedLabel (extend T (y+z)) (g x) (AnchorPrice.threeEquiv u,1))=
        codeSign l j (priceSlots k e f he hf u).val := by
  simpa only [orientationBit,LinearMap.zero_apply,zero_add,show hatCharacter 0=1 by decide,one_mul] using
    actual_book_rh3 A B k e f he hf 0 0 (fun _ => rfl) x

end Levine.Books.Signs
