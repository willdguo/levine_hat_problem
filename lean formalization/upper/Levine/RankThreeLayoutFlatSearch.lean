import Levine.LayoutClosure
import Levine.RankThreeLayoutFast

/-! Closed edges retain the two endpoints already placed. The precomputed
closure mask discards a prefix when an unfilled edge can no longer receive
a compatible star. -/
namespace Levine.RankThreePhysical

open LowStarSearch SpaceCensus
open GraphicMinor.Codes (Code)
open private all_agree from Levine.RankThreeLayoutFast

def flatDescend (table : ℕ) (slots : ℕ → List Entry) (leaf : ℕ → List ℕ → Bool) :
    ℕ → ℕ → ℕ → ℕ → ℕ → List ℕ → ℕ → Bool
  | 0, once, closed, _, _, s, mask => LayoutClosure.halt table once closed s || leaf mask s
  | n+1, once, closed, last, lower, s, mask =>
    if LayoutClosure.halt table once closed s then true else if closed=32767 then leaf mask s else
      let v := pivot closed
      decide (v<15) && !closed.testBit v && decide ((closed &&& (2^v-1))=2^v-1) &&
        (slots v).all fun a =>
          if (a.1 &&& closed)==0 && (v != last || decide (lower≤a.1)) then
            flatDescend table slots leaf n (once ^^^ a.1) (closed ||| (once &&& a.1)) v a.1 (a.1::s) (extend a.2 mask)
          else true

theorem flatDescend_eq (table : ℕ) (slots : ℕ → List Entry) (index : ℕ → Code 7)
    (reads : ∀ v a, a∈slots v → a.2 = index a.1) (leaf : ℕ → List ℕ → Bool)
    (n once closed last lower : ℕ) (s : List ℕ) :
    flatDescend table slots leaf n once closed last lower s (cutMask (s.map index)) =
      PhysicalPrefixSearch.visit (fun v => (slots v).map Prod.fst) (LayoutClosure.halt table)
        (fun t => leaf (cutMask (t.map index)) t) n once closed last lower s := by
  induction n generalizing once closed last lower s with
  | zero => rfl
  | succ n ih =>
    by_cases stop : LayoutClosure.halt table once closed s = true
    · simp only [flatDescend, PhysicalPrefixSearch.visit, stop, if_true]
    simp only [flatDescend, PhysicalPrefixSearch.visit, if_neg stop, List.all_map]
    split
    · rfl
    · congr 1
      apply all_agree
      intro a ha
      dsimp only [Function.comp_apply]
      by_cases active : ((a.1 &&& closed)==0 && (pivot closed != last || decide (lower≤a.1))) = true
      · simp only [active, if_true, reads _ a ha]
        exact ih _ _ _ _ _
      · simp [active]

theorem covers_of_flatDescend (table : ℕ) (slots : ℕ → List Entry) (index : ℕ → Code 7)
    (reads : ∀ v a, a ∈ slots v → a.2 = index a.1)
    (full : Option (Code 7)) (lower : ℕ) (paid : ℕ → Bool) (signed : List ℕ → Bool)
    (checked : flatDescend table slots (fastLeaf full lower paid signed) 30 0 0 15 0 [] 1=true) :
    PhysicalPrefixSearch.visit (fun v => (slots v).map Prod.fst) (LayoutClosure.halt table)
      (accepts index full lower paid signed) 30 0 0 15 0 []=true := by
  have eq := flatDescend_eq table slots index reads (fastLeaf full lower paid signed) 30 0 0 15 0 []
  simp only [fastLeaf, size_bytes] at eq
  exact eq ▸ checked

end Levine.RankThreePhysical
