import Levine.BookPairProgress.TicketOrbitChecks
import Levine.BookPairProgress.TicketOrbitMachine

/-! The arithmetic reference table uses only bounded integer fields. A
separate certificate identifies each field with its physical action on
hat words and joint frequencies before the reference can pay a ticket. -/
namespace Levine.BookPair.TicketIsometry

open SevenProduct PriceSearch
open private width_eq from Levine.BookPairProjectedPhysical
open private member from Levine.BookPairSiblingRanges

def Agree {D : Diagram} (M : Motion D) (R : OrbitMachine.Permutation) : Prop :=
  (∀ v : Hat,(M.hats v).val=R.hat v.val) ∧
  (∀ u : Fin 8,M.slot u=R.slot u) ∧
  (∀ u : Fin 8,M.reverse u=R.reverse.testBit u.val)

private theorem arrow_eq {D : Diagram} {M : Motion D} {R : OrbitMachine.Permutation}
    (ok : Agree M R) (e : Projected.Edge) :
    M.move (numericEdge e)=numericEdge (R.move e) := by
  have hat (j : Nat) : (M.hats (atHat j)).val=R.hat j := by
    have h := ok.1 (atHat j)
    simpa only [OrbitMachine.Permutation.hat,atHat,Fin.val_ofNat,Nat.mod_mod] using h
  rcases e with ⟨s,a,b⟩
  cases rev : R.reverse.testBit s.val <;>
    simp only [Motion.move,OrbitMachine.Permutation.move,numericEdge,ok.2.1,ok.2.2,
      rev,Bool.false_eq_true,if_false,if_true,hat]

private theorem move_paid {D : Diagram} (t u : NumericTicket) {M : Motion D} {R : OrbitMachine.Permutation}
    (good : Agree M R) (test : OrbitMachine.isMatch D.count R t u=true)
    (source : Supported D (u.terms.map numericEdge) u.price u.ceiling) :
    Supported D (t.terms.map numericEdge) t.price t.ceiling := by
  obtain ⟨a,b,perm,price,cost⟩ := of_decide_eq_true test
  rw [width_eq] at a b
  rw [price]
  apply supported_of_motion M _ _ _ _ _ a b _ cost source
  simpa only [List.map_map,Function.comp_def,arrow_eq good] using perm.map numericEdge

theorem of_integer_claims (D : Diagram) (n : Nat) (hn : D.count=n)
    (moves : Nat → OrbitMachine.Permutation) (motions : Nat → Motion D)
    (agrees : ∀ i,Agree (motions i) (moves i)) (L : PriceLedger) (available lo span packet : Nat)
    (paid : Sibling.Covers D L 0 available)
    (ok : OrbitMachine.claims n moves L available lo span packet=true) :
    Sibling.Covers D L lo (2^span-1) := by
  subst n
  intro j marked
  have lt := of_decide_eq_true ((Nat.testBit_two_pow_sub_one span j).symm.trans marked)
  obtain ⟨source,test⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp ok j (List.mem_range.mpr lt))
  let z := (packet >>> (32*j))%4294967296
  let t := L.numericTicket ((lo+j)%L.ticketCount)
  let u := L.numericTicket ((z/256)%L.ticketCount)
  change OrbitMachine.isMatch D.count (moves (z%256)) t u=true at test
  change Supported D (t.terms.map numericEdge) t.price t.ceiling
  apply move_paid t u (agrees (z%256)) test
  simpa only [Nat.zero_add] using paid (z/256) source

theorem of_scattered_claims (D : Diagram) (n : Nat) (hn : D.count=n)
    (moves : Nat → OrbitMachine.Permutation) (motions : Nat → Motion D)
    (agrees : ∀ i,Agree (motions i) (moves i)) (L : PriceLedger) (available lo : Nat)
    (entries : List Nat) (paid : Sibling.Covers D L 0 available)
    (ok : OrbitMachine.sparseClaims n moves L available lo entries=true) :
    Sibling.Covers D L lo (Sibling.marks (entries.map (· >>> 32))) := by
  subst n
  intro j marked
  obtain ⟨z,member,rfl⟩ := List.mem_map.mp (member marked)
  obtain ⟨source,test⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp ok z member)
  apply move_paid _ _ (agrees (z%256)) test
  simpa only [Nat.zero_add] using paid ((z >>> 8)%16777216) source

theorem restrict_sources {D : Diagram} {L : PriceLedger} {actual requested : Nat}
    (paid : Sibling.Covers D L 0 actual) (included : (requested &&& actual)=requested) :
    Sibling.Covers D L 0 requested := by
  intro j hit
  apply paid
  have eq := congrArg (fun n : Nat=>n.testBit j) included
  change (requested &&& actual).testBit j=requested.testBit j at eq
  simpa only [Nat.testBit_and,hit,Bool.true_and] using eq

end Levine.BookPair.TicketIsometry
