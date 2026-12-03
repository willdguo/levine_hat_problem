import Levine.BookPairProgress.TicketOrbitMachine

/-! The nine-bit field of a selected slot records its ordered pair of
four-bit hat labels, increased by one to reserve zero for an unused slot. -/
namespace Levine.BookPair.OrbitMachine

def atSlot (z : Nat) (u : Fin 8) : Nat := (z >>> (9*u.val)) &&& 511
def payload (h k : Nat) : Nat := 1+16*h+k
def singleField (u : Fin 8) (h k : Nat) := payload h k <<< (9*u.val)

def insertEdge (e : Projected.Edge) (z : Nat) : Option Nat :=
  if e.2.1<16 ∧ e.2.2<16 ∧ atSlot z e.1=0 then some (z ||| singleField e.1 e.2.1 e.2.2) else none

def digest : List Projected.Edge → Option Nat
  | [] => some 0
  | e::ts => (digest ts).bind (insertEdge e)

def sameSlots (ts us : List Projected.Edge) : Bool :=
  match digest ts,digest us with
  | some x,some y => x==y
  | _,_ => false

def digestMatch (n : Nat) (R : Permutation) (t u : PriceSearch.NumericTicket) : Bool :=
  decide (Projected.width n t.terms≤16 ∧ Projected.width n u.terms≤16 ∧
    t.price=u.price ∧ u.ceiling≤t.ceiling) && sameSlots (t.terms.map R.move) u.terms

def digestClaims (n : Nat) (moves : Nat → Permutation) (L : PriceSearch.PriceLedger)
    (available lo span packet : Nat) : Bool :=
  (List.range span).all fun j=>
    let z := (packet >>> (32*j))%4294967296
    let idx := z/256
    available.testBit idx &&
      digestMatch n (moves (z%256)) (L.numericTicket ((lo+j)%L.ticketCount)) (L.numericTicket (idx%L.ticketCount))

end Levine.BookPair.OrbitMachine
