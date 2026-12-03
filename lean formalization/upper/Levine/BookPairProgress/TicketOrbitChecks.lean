import Levine.BookPairProgress.TicketIsometry
import Levine.BookPairSiblingRanges

/-! A price can be read from any previously certified ledger position.
The comparison carries every slot, directed endpoint, price, and ceiling
of the two tickets. Packed references only select which comparison to try. -/
namespace Levine.BookPair.TicketIsometry

open SevenProduct PriceSearch
open private width_eq from Levine.BookPairProjectedPhysical

def entry (width code i : ℕ) := (code >>> (width*i))%(2^width)

def names (code : ℕ) (i : Hat) : Hat := Fin.ofNat 16 (entry 4 code i.val)

def hatPermutation (code back : ℕ) (left : ∀ i,names back (names code i)=i)
    (right : ∀ i,names code (names back i)=i) : Hat ≃ Hat :=
  ⟨names code,names back,left,right⟩

theorem empty (D : Diagram) (L : PriceLedger) : Sibling.Covers D L 0 0 := by
  intro i h
  simp at h

theorem include_wrap {D : Diagram} {L : PriceLedger} {bits : ℕ} (h : Sibling.Covers D L 0 bits) :
    Sibling.Covers D L 0 (bits ||| (bits >>> L.ticketCount)) := by
  intro i mem
  rw [Nat.testBit_or,Bool.or_eq_true,Nat.testBit_shiftRight] at mem
  rcases mem with hit|hit
  · exact h i hit
  · simpa only [Nat.zero_add,Nat.add_mod_left] using h (L.ticketCount+i) hit

def Motion.fresh {D : Diagram} (M : Motion D) (h : Hat ≃ Hat)
    (agrees : ∀ j : Fin D.count,h (atHat j.val)=atHat (M.old j).val) : Motion D :=
  { M with hats := h, oldHats := agrees }

def isMatch (n : ℕ) {D : Diagram} (M : Motion D) (t u : NumericTicket) : Bool :=
  decide (Projected.width n t.terms≤16 ∧ Projected.width n u.terms≤16 ∧
    (t.terms.map fun e=>M.move (numericEdge e)).Perm (u.terms.map numericEdge) ∧
    t.price=u.price ∧ u.ceiling≤t.ceiling)

private theorem matches_sound {D : Diagram} (M : Motion D) (t u : NumericTicket)
    (ok : isMatch D.count M t u=true) (paid : Supported D (u.terms.map numericEdge) u.price u.ceiling) :
    Supported D (t.terms.map numericEdge) t.price t.ceiling := by
  obtain ⟨a,b,perm,price,cost⟩ := of_decide_eq_true ok
  rw [width_eq] at a b
  rw [price]
  apply supported_of_motion M _ _ _ _ _ a b _ cost paid
  simpa only [List.map_map,Function.comp_def] using perm

def claims {D : Diagram} (n : ℕ) (motions : ℕ → Motion D) (L : PriceLedger)
    (available lo span packet : ℕ) : Bool :=
  (List.range span).all fun j=>
    let z := (packet >>> (32*j))%4294967296
    let idx := z/256
    available.testBit idx &&
      isMatch n (motions (z%256)) (L.numericTicket ((lo+j)%L.ticketCount)) (L.numericTicket (idx%L.ticketCount))

theorem of_claims (D : Diagram) (n : ℕ) (hn : D.count=n) (motions : ℕ → Motion D)
    (L : PriceLedger) (available lo span packet : ℕ) (paid : Sibling.Covers D L 0 available)
    (ok : claims n motions L available lo span packet=true) :
    Sibling.Covers D L lo (2^span-1) := by
  subst n
  intro j marked
  have lt := of_decide_eq_true ((Nat.testBit_two_pow_sub_one span j).symm.trans marked)
  obtain ⟨old,pass⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp ok j (List.mem_range.mpr lt))
  apply matches_sound _ _ _ pass
  simpa only [Nat.zero_add] using paid _ old

theorem shift {D : Diagram} {L : PriceLedger} {lo bits : ℕ} (h : Sibling.Covers D L lo bits) :
    Sibling.Covers D L 0 (bits <<< lo) := by
  intro j hit
  rw [Nat.testBit_shiftLeft] at hit
  obtain ⟨bound,marked⟩ := Bool.and_eq_true_iff.mp hit
  have le : lo≤j := of_decide_eq_true bound
  simpa only [Nat.add_sub_of_le le,Nat.zero_add] using h (j-lo) marked

theorem of_windows (D : Diagram) (L : PriceLedger) (step start span : ℕ)
    (positive : 0<step) (paid : ∀ k : Fin span,Arithmetic.paidWindow D L step (start+k.val)) :
    Sibling.Covers D L (step*start) (2^(step*span)-1) := by
  intro j marked
  have lt := of_decide_eq_true ((Nat.testBit_two_pow_sub_one (step*span) j).symm.trans marked)
  have k : j/step<span := (Nat.div_lt_iff_lt_mul positive).mpr (by rwa [Nat.mul_comm])
  have hit := paid ⟨j/step,k⟩ ⟨j%step,Nat.mod_lt _ positive⟩
  have eq : step*(start+j/step)+j%step=step*start+j := by
    rw [Nat.mul_add,Nat.add_assoc,Nat.div_add_mod]
  change Supported D ((L.numericTicket ((step*(start+j/step)+j%step)%L.ticketCount)).terms.map numericEdge)
    (L.numericTicket ((step*(start+j/step)+j%step)%L.ticketCount)).price
    (L.numericTicket ((step*(start+j/step)+j%step)%L.ticketCount)).ceiling at hit
  rw [eq] at hit
  exact hit

theorem complete (D : Diagram) (L : PriceLedger) (bits : ℕ) (paid : Sibling.Covers D L 0 bits)
    (full : bits &&& (2^L.ticketCount-1)=2^L.ticketCount-1) (i : Fin L.ticketCount) :
    Supported D (L.ticket i).terms (L.ticket i).price (L.ticket i).ceiling := by
  have all := (Nat.testBit_two_pow_sub_one L.ticketCount i.val).trans (decide_eq_true i.isLt)
  have same := congrArg (fun b : ℕ=>b.testBit i.val) full
  change (bits &&& (2^L.ticketCount-1)).testBit i.val=(2^L.ticketCount-1).testBit i.val at same
  rw [Nat.testBit_and,all,Bool.and_true] at same
  simpa only [Nat.zero_add,Nat.mod_eq_of_lt i.isLt] using paid i.val same

end Levine.BookPair.TicketIsometry
