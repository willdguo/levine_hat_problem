import Levine.BookPairEndpointGroup
import Levine.ResidualTransfers.TaggedWindows

/-! Ticket lists in a family need not be consecutive in the ledger.
The bit at index j is set only after a proof for the original ticket j.
Overlapping lists are harmless, and union requires no counts. -/

namespace Levine.BookPair.PriceSearch.EndpointFamily
open SevenProduct
set_option maxHeartbeats 600000

/-- Extract both new endpoints and the actual ceiling from a ticket. -/
def offerAt (L : PriceLedger) (j : ℕ) : Variant :=
  let t := L.numericTicket j
  let tail := t.terms.getLastD (0,0,0)
  ⟨tail.2.1, tail.2.2, t.ceiling⟩

def agrees (L : PriceLedger) (ts : List Projected.Edge) (u : Square) (p j : ℕ) : Bool :=
  let v := offerAt L j
  let t := L.numericTicket j
  decide (t.price = p ∧ t.terms = ts ++ [(u, v.source, v.dest)])

inductive Clause where
  | ordinary (indices : List ℕ)
  | family (ts : List Projected.Edge) (u : Square) (p : ℕ) (indices : List ℕ)

def Clause.indices : Clause → List ℕ
  | .ordinary js | .family _ _ _ js => js

def Clause.check (n : ℕ) (axis : Fin 3) (base : ℤ) (L : PriceLedger) : Clause → Bool
  | .ordinary js => js.all (Projected.Cached.Tagged.tagged n axis base L)
  | .family ts u p js =>
      js.all (agrees L ts u p) && checkFamily n axis base ts u p (js.map (offerAt L))

def indexMask : List ℕ → ℕ
  | [] => 0
  | i::js => (1 <<< i) ||| indexMask js

private theorem mask_spec (indices : List ℕ) (j : ℕ) :
    (indexMask indices).testBit j = true ↔ j ∈ indices := by
  induction indices with
  | nil => simp [indexMask]
  | cons i js ih =>
    rw [indexMask, Nat.testBit_or, Bool.or_eq_true, ih, List.mem_cons,
        Nat.shiftLeft_eq, one_mul, Nat.testBit_two_pow, decide_eq_true_iff]
    exact or_congr eq_comm Iff.rfl

/-- A certificate for a set of paid ticket indices. -/
def Certified (n : ℕ) (axis : Fin 3) (base : ℤ) (L : PriceLedger) (mask : ℕ) : Prop :=
  ∀ j, mask.testBit j = true → ∃ c : Clause, j ∈ c.indices ∧ c.check n axis base L = true

namespace Certified
variable {n : ℕ} {axis : Fin 3} {base : ℤ} {L : PriceLedger} {a b : ℕ}

theorem of_clause {c : Clause} (ok : c.check n axis base L = true) :
    Certified n axis base L (indexMask c.indices) :=
  fun j h => ⟨c, (mask_spec _ j).mp h, ok⟩

theorem join (left : Certified n axis base L a) (right : Certified n axis base L b) :
    Certified n axis base L (a ||| b) := by
  intro j h
  rw [Nat.testBit_or, Bool.or_eq_true] at h
  exact h.elim (left j) (right j)

theorem paid (D : Diagram) (cap : ℕ) (model : Projected.Bounded D cap)
    (all : Certified D.count D.axis (Projected.baseline D.count cap) L ((1 <<< L.ticketCount) - 1))
    (i : Fin L.ticketCount) :
    Supported D (L.ticket i).terms (L.ticket i).price (L.ticket i).ceiling := by
  obtain ⟨clause, member, ok⟩ := all i.val (by simp [Nat.shiftLeft_eq, i.isLt])
  change Supported D ((L.numericTicket i.val).terms.map numericEdge)
    (L.numericTicket i.val).price (L.numericTicket i.val).ceiling
  cases clause with
  | ordinary indices =>
    simp only [Clause.check, Clause.indices] at ok member
    have test := List.all_eq_true.mp ok i.val member
    rw [Projected.Cached.Tagged.tagged_eq, Projected.Cached.test_eq] at test
    exact Projected.supported D _ cap model test
  | family ts u p indices =>
    simp only [Clause.check, Clause.indices] at ok member
    obtain ⟨agree, checked⟩ := Bool.and_eq_true_iff.mp ok
    have same := List.all_eq_true.mp agree i.val member
    unfold agrees at same
    obtain ⟨price, terms⟩ := of_decide_eq_true same
    rw [price, terms, List.map_append]
    exact supports_group D cap model ts u p (indices.map (offerAt L)) checked
      (offerAt L i.val) (List.mem_map_of_mem member)

end Certified
end Levine.BookPair.PriceSearch.EndpointFamily
