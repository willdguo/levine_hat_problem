import Levine.BookPairTicketSymmetry
import Levine.ResidualTransfers.TaggedWindows
import Levine.BookPairProjectedPhysical

/-! A zero route pays the original price directly. Every other route points
to a directly paid ticket and one verified action. No chain of references is
accepted. Every price, ceiling and endpoint is read from the original ledger. -/

namespace Levine.BookPair.PriceSearch.Symmetry
open SevenProduct Books.EdgeSearch
open private force_eq from Levine.BookPairProjectedCache
open Projected.Cached
set_option maxHeartbeats 1200000

variable {D : Diagram}

structure Plan (D : Diagram) where
  actions : Array {a : Action D // a.check = true}
  routes : PacketTree

namespace Plan

def route (P : Plan D) (j : ℕ) : ℕ :=
  (P.routes.get (j / 128) >>> (26 * (j % 128))) % 67108864

def agrees (a : Action D) (x y : NumericTicket) : Bool :=
  let xs := x.terms.map numericEdge
  let ys := y.terms.map numericEdge
  decide (x.price = y.price ∧ x.ceiling = y.ceiling ∧
    width D xs = width D ys ∧ (xs.map (image a a.hats)).Perm ys)

def direct (D : Diagram) (base : ℤ) (L : PriceLedger) (j : ℕ) :=
  Tagged.tagged D.count D.axis base L j

def inspect (P : Plan D) (base : ℤ) (L : PriceLedger) (j : ℕ) : Bool :=
  force (P.route j) fun r =>
    if r = 0 then direct D base L j else
      force ((r - 1) >>> 8) fun k =>
        decide (k < L.ticketCount ∧ P.route k = 0) &&
        match P.actions[(r - 1) % 256]? with
        | none => false
        | some a => agrees a.val (L.numericTicket j) (L.numericTicket k)

def Approved (P : Plan D) (base : ℤ) (L : PriceLedger) (lo hi : ℕ) : Prop :=
  ∀ j, lo ≤ j → j < hi → P.inspect base L j = true

def page (P : Plan D) (base : ℤ) (L : PriceLedger) (lo length : ℕ) : Bool :=
  (List.range length).all fun j => force (lo + j) (P.inspect base L)

variable {P : Plan D} {base : ℤ} {L : PriceLedger} {lo mid hi : ℕ}

theorem initial : P.Approved base L lo lo := fun _ a b => False.elim ((not_lt.mpr a) b)

theorem join (a : P.Approved base L lo mid) (b : P.Approved base L mid hi) :
    P.Approved base L lo hi := by
  intro j hlo hhi
  exact if h : j < mid then a j hlo h else b j (not_lt.mp h) hhi

theorem add (length : ℕ) (a : P.Approved base L lo mid)
    (b : P.page base L mid length = true) : P.Approved base L lo (mid + length) := by
  apply join a
  intro j hj h
  have sub := List.all_eq_true.mp b (j-mid) (List.mem_range.mpr (by omega))
  simpa only [force_eq, Nat.add_sub_of_le hj] using sub

def Paid (D : Diagram) (t : NumericTicket) :=
  Supported D (t.terms.map numericEdge) t.price t.ceiling

private theorem original {cap : ℕ} (model : Projected.Bounded D cap)
    (all : P.Approved (Projected.baseline D.count cap) L 0 L.ticketCount)
    {j : ℕ} (hj : j < L.ticketCount) (z : P.route j = 0) :
    Paid D (L.numericTicket j) := by
  have h := all j (Nat.zero_le _) hj
  simp only [inspect, force_eq, z, if_true, direct, Tagged.tagged_eq, test_eq] at h
  exact Projected.supported D _ cap model h

private theorem move {a : Action D} (ok : a.check = true) {x y : NumericTicket}
    (matchTicket : agrees a x y = true) (paid : Paid D y) : Paid D x := by
  unfold agrees at matchTicket
  obtain ⟨price,ceiling,link⟩ := of_decide_eq_true matchTicket
  unfold Paid
  rw [price,ceiling]
  exact transfer ok link paid

theorem paid {cap : ℕ} (model : Projected.Bounded D cap)
    (all : P.Approved (Projected.baseline D.count cap) L 0 L.ticketCount)
    (i : Fin L.ticketCount) :
    Supported D (L.ticket i).terms (L.ticket i).price (L.ticket i).ceiling := by
  change Paid D (L.numericTicket i.val)
  by_cases z : P.route i.val = 0
  · exact original model all i.isLt z
  have h := all i.val (Nat.zero_le _) i.isLt
  simp only [inspect, force_eq, if_neg z, Bool.and_eq_true, decide_eq_true_iff] at h
  obtain ⟨⟨lt,zero⟩,found⟩ := h
  have paid := original model all lt zero
  split at found
  · contradiction
  · rename_i a _
    exact move a.property found paid

end Plan
end Levine.BookPair.PriceSearch.Symmetry
