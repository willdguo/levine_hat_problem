import Levine.BookPairProjectedBatch

/-! Normalize the dimension and both endpoint indices before accessing a
column. The kernel can then reuse a column for arrows from different
tickets. Bounds on the maximum and cost are unchanged. -/
namespace Levine.BookPair.Projected.Cached
open PriceSearch

def force {α : Type} (i : Nat) (f : Nat → α) : α :=
  match i with
  | 0 => f 0
  | n+1 => f (n+1)

private theorem force_eq {α : Type} (i : Nat) (f : Nat → α) : force i f = f i := by
  cases i <;> rfl

def difference (a : Fin 3) (m : Nat) (t : Edge) : Int :=
  force t.1.val fun u =>
    let c := maskSign a (Fin.ofNat 8 u)
    force (t.2.1%m) (column 16 c m) - force (t.2.2%m) (column 16 c m)

private theorem difference_eq (a : Fin 3) (m : Nat) (t : Edge) :
    difference a m t = column 16 (maskSign a t.1) m (t.2.1%m) -
      column 16 (maskSign a t.1) m (t.2.2%m) := by
  simp only [difference, force_eq, Fin.ofNat, Nat.mod_eq_of_lt t.1.isLt, Fin.eta]

def test (n : Nat) (a : Fin 3) (base : Int) (t : NumericTicket) : Bool :=
  force (width n t.terms) fun m =>
    force t.price fun p =>
      let edges := (t.terms.map (difference a m)).sum
      let plane := 262144*flat m+(96*edges+(p:Int)*extend 16 n base (m-n))
      decide (2≤p ∧ p≤128 ∧ t.terms.length≤8 ∧ m≤16) && fits m p t.ceiling plane

theorem test_eq (n : Nat) (a : Fin 3) (base : Int) (t : NumericTicket) :
    test n a base t = ticket n a base t := by
  simp only [test, force_eq, ticket, data, funext (difference_eq a (width n t.terms))]

def scan (n : Nat) (a : Fin 3) (base : Int) (L : PriceLedger) (step j : Nat) : Bool :=
  (List.range step).all (fun i => test n a base (L.numericTicket ((step*j+i)%L.ticketCount)))

theorem window_of_scan {n : Nat} {a : Fin 3} {base : Int} {L : PriceLedger} {step j : Nat}
    (ok : scan n a base L step j = true) : window n a base L step j = true := by
  simpa only [scan, test_eq] using ok

end Levine.BookPair.Projected.Cached
