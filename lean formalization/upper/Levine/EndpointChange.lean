import Levine.FiveHatAnchorPhysical
import Levine.GraphBounds
import Levine.OrderedChart
import Levine.Terminal.Signature

/-! The first endpoint still maximizes the signed score after any of the
coordinate changes permitted in the census. If the arrow is reversed,
the original minimizing endpoint supplies the needed inequality. -/

namespace Levine.FiveHatAnchor

open FiniteGame Anchor CutSpace QuotientBridge QuotientSymmetry GraphRelabel Certificate Finset
open scoped BigOperators Classical

private theorem double_total {n : ℕ} (g : Strategy n) (S : Four →ₗ[Bit] Observations n)
    (i j : Point → Fin n) (v : Point) :
    2*∑ x : FiniteGame.Word n, value i j (fun t => selectedLabel S (g t)) x v =
      score g (physicalWord n (S v.1)) (i v)-score g (physicalWord n (S v.1)) (j v) := by
  have bits : ∀ a b : Bool, 2*(indicator a-indicator b)=signed a-signed b := by decide
  simp only [score,← sum_sub_distrib,Finset.mul_sum]
  apply sum_congr rfl
  intro x _
  rw [value,←mul_assoc,bits,sub_mul]
  rfl

theorem canonical_first_ge {n : ℕ} (hn : 2≤n) (g : Strategy n) (S : Four →ₗ[Bit] Observations n)
    (d : Change) (v : Point) (k : Fin n) :
    let i := OrderedChart.head (by omega) g S
    let j := OrderedChart.tail (by omega) g S
    let f := fun x => selectedLabel S (g x)
    0 ≤ ∑ x, value (d.head i j) (fun _ => k) (d.selector f) x v := by
  let i := OrderedChart.head (by omega) g S
  let j := OrderedChart.tail (by omega) g S
  let f := fun x => selectedLabel S (g x)
  let u := points d.basis v
  let w := physicalWord n (S u.val)
  change 0 ≤ ∑ x, value (d.head i j) (fun _ => k) (d.selector f) x v
  cases h : d.swap v
  · have ec := total_change d i (fun _ => k) f v
    have base := double_total g S i (fun _ => k) u
    have ei : score g w (i u)=maxScore (by omega) g w := by
      unfold i OrderedChart.head
      rw [OrderedChart.ordered hn g]
      rfl
    have hm := score_le_maxScore (by omega) g w k
    change 2*(∑ x, value i (fun _ => k) f x u) = score g w (i u)-score g w k at base
    rw [ei] at base
    have hpos : 0 ≤ ∑ x, value i (fun _ => k) f x u := by omega
    rw [←ec] at hpos
    simpa only [value,Change.head,h,Bool.false_eq_true,if_false] using hpos
  · have ec := total_change d (fun _ => k) j f v
    have base := double_total g S (fun _ => k) j u
    have ej : score g w (j u)=minScore (by omega) g w := by
      unfold j OrderedChart.tail
      rw [OrderedChart.ordered hn g]
      exact Ordered.second_score hn g _
    have hm := minScore_le_score (by omega) g w k
    change 2*(∑ x, value (fun _ => k) j f x u) = score g w k-score g w (j u) at base
    rw [ej] at base
    have hpos : 0 ≤ ∑ x, value (fun _ => k) j f x u := by omega
    rw [←ec] at hpos
    simpa only [value,Change.head,h,if_true] using hpos

def signature : Terminal.Signature := ⟨400,[21841,10949,26146,6158,440]⟩

private theorem placed {n : ℕ} {i j : Point → Fin n} (h : signature.Realizes i j) :
    ∃ e : Head ↪ Fin n, Realizes e i j := by
  obtain ⟨place,inj,hedge⟩ := h
  let e : Head ↪ Fin n := ⟨fun k => place k.val,
    fun a b he => Fin.ext (inj (show a.val<5 from a.isLt) (show b.val<5 from b.isLt) he)⟩
  have dec : ∀ v : Slot, GraphRecord.ends signature.orientation signature.stars (v.val+1) =
      [(edge v).1.val,(edge v).2.val] := by decide
  refine ⟨e,fun v => ?_⟩
  specialize hedge v
  rw [dec] at hedge
  simp only [List.map_cons,List.map_nil,List.cons.injEq,and_true] at hedge
  exact ⟨hedge.1.symm,hedge.2.symm⟩

/-- The fourth five-hat record cannot be high in any permitted
coordinates. The endpoint comparison uses all the physical input bits. -/
theorem excludes_after_change {n : ℕ} (hn : 0<n) (g : Strategy n) (T : Three →ₗ[Bit] Observations n)
    (hT : Maximizes (halfRange hn g) T) (y : Observations n) (d : Change)
    (occ : let i := OrderedChart.head hn g (extend T y)
           let j := OrderedChart.tail hn g (extend T y)
           signature.Realizes (d.head i j) (d.head j i)) : Anchor.exterior (halfRange hn g) T y ≤ 16/5 := by
  let S := extend T y
  let i := OrderedChart.head hn g S
  let j := OrderedChart.tail hn g S
  let f := fun x => selectedLabel S (g x)
  let I := d.head i j
  let J := d.head j i
  let F := d.selector f
  obtain ⟨e,he⟩ := placed occ
  have size := Fintype.card_le_of_injective e e.injective
  simp only [Fintype.card_fin] at size
  have top := canonical_first_ge (n:=n) (by omega) g S d (numbered (4 : Slot)) (e 3)
  have hid : I (numbered (4 : Slot))=e 0 := (he 4).1
  let v := numbered (4 : Slot)
  have hs (x : FiniteGame.Word n) : sign (SevenPhysical.label (F x)) 5=hatCharacter (F x v.val) :=
    SevenPhysical.label_sign _ 4
  have comp : 0 ≤ expectation uniform (decoded e F) (fun x r => (comparison x r : ℚ)) := by
    rw [decoded_expectation]
    apply mul_nonneg (by positivity)
    simp only [comparison,bit_code,hs,←Int.cast_sum]
    change 0 ≤ ∑ x, value I (fun _ => e 3) F x v at top
    simp only [value,show I v=e 0 from hid] at top
    exact_mod_cast top
  let row (t : Slot) := expectation uniform (decoded e F) (fun x r => (exterior t x r : ℚ))
  let K := univ.inf' univ_nonempty row
  have hu := excludes (decoded e F) K (fun t => inf'_le _ (mem_univ t)) comp
  obtain ⟨t,_,ht⟩ := exists_mem_eq_inf' univ_nonempty row
  change K = row t at ht
  rw [ht] at hu
  change expectation _ _ _ ≤ _ at hu
  rw [decoded_row e I J he F t] at hu
  have rows := bounds_change d i j f (physical_bounds hn g hT y i j f (OrderedChart.range_eq hn g S)).1
  apply (rows (numbered t)).trans
  simpa only [Rat.cast_div,Rat.cast_intCast,Rat.cast_natCast,Rat.cast_ofNat]
    using (Rat.cast_le (K := ℝ)).mpr hu

end Levine.FiveHatAnchor
