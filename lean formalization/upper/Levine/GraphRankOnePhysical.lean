import Levine.GraphRankOneTables
import Levine.StarPhysical

/-! Turning each star in a physical diagram into one of the 31 coded
possibilities. The count at a slot is exactly two because its ordered
endpoints are distinct. -/

namespace Levine.GraphRankOne

open Anchor CutSpace QuotientBridge QuotientRankOne GraphReduction StarSearch Finset
open scoped BigOperators Classical

private theorem bit_code (r : Fin 12) (z : Point → Bit)
    (hz : coordinates z = 0 ∨ coordinates z = unpack (representative r)) :
    ∃ m ∈ simplexFamily r, ∀ v : Fin 15, m.testBit v.val = bits z (numbered v) := by
  obtain ⟨a,ha⟩ := (by decide : ∀ t : Four, ∃ a : Fin 16, pointOfNat a.val=t) (axisValues z)
  let w := Quotient.encode (coordinates z)
  let s := Quotient.simplexMask a.val
  have h : ∀ v : Fin 15, (Quotient.sectionMask w ^^^ s).testBit v.val = bits z (numbered v) := by
    intro v
    simp only [w,s,Nat.testBit_xor,section_bit,simplex_bit,ha,bits,zeroSection_coordinates,member]
    exact (by decide : ∀ x y : Bit, (decide (x+y≠0) ^^ decide (y≠0)) = decide (x≠0)) _ _
  have hs : s ∈ (List.range 16).map Quotient.simplexMask :=
    List.mem_map.mpr ⟨a.val,List.mem_range.mpr a.isLt,rfl⟩
  have he : ∀ r : Fin 12, Quotient.encode (unpack (representative r)) = representative r := by decide
  refine ⟨_,?_,h⟩
  rcases hz with hz | hz
  · have hw : w = 0 := by simp [w,hz,Quotient.encode]
    rw [hw,show Quotient.sectionMask 0 = 0 by decide,Nat.zero_xor]
    exact List.mem_append_left _ hs
  · have hw : w=representative r := by simp only [w,hz,he]
    rw [hw]
    exact List.mem_append_right _ (List.mem_map.mpr ⟨s,hs,rfl⟩)

def ChartTags {n : ℕ} (r : Fin 12) (i j : Point → Fin n) : Prop :=
  ∀ k, projected i j (vertex k) = 0 ∨ projected i j (vertex k) = unpack (representative r)

theorem tag_exists {n : ℕ} (r : Fin 12) (i j : Point → Fin n) (hp : ChartTags r i j)
    (k : Fin n) :
    ∃ m ∈ simplexFamily r, ∀ s : Fin 15, m.testBit s.val =
      (decide (k = i (numbered s)) != decide (k = j (numbered s))) := by
  obtain ⟨m,hm,h⟩ := bit_code r (cutMap i j (vertex k)) (hp k)
  refine ⟨m,hm,fun s ↦ (h s).trans ?_⟩
  simp only [bits,star_value]
  have hbool : ∀ a b : Bool, decide (((if a then 1 else 0 : Bit) + (if b then 1 else 0)) ≠ 0) = (a != b) := by decide
  simpa only [decide_eq_true_eq] using hbool (decide (k=i (numbered s))) (decide (k=j (numbered s)))

/-- The stars may be ordered as one of the stored records, and their
labels are distinct physical hats. At every slot the incidence bits name
the actual endpoints. -/
theorem physical_records {n : ℕ} (r : Fin 12) (i j : Point → Fin n)
    (hd : ∀ v, i v ≠ j v) (hp : ChartTags r i j) :
    ∃ hats : List (Fin n), hats.Nodup ∧ ∃ tag : Fin n → ℕ,
      hats.map tag ∈ records r ∧
      (∀ k (s : Fin 15), (tag k).testBit s.val =
        (decide (k=i (numbered s)) != decide (k=j (numbered s)))) ∧
      (∀ v, i v ∈ hats ∧ j v ∈ hats) := by
  classical
  choose tag htag using tag_exists r i j hp
  have small : ∀ r : Fin 12, (family r).all (fun m ↦ decide (m < 2^15)) = true := by decide
  obtain ⟨hats,nd,inc,all⟩ := order_physical i j hd tag (fun k => (htag k).2) (family r) (records r)
    (fun k positive => in_family (htag k).1 (by
      obtain ⟨s,hs⟩ := positive
      intro h
      simp [h] at hs))
    (fun m hm => of_decide_eq_true (List.all_eq_true.mp (small r) m hm)) (all_stars r)
  exact ⟨hats,nd,tag,inc,fun k => (htag k).2,all⟩

end Levine.GraphRankOne
