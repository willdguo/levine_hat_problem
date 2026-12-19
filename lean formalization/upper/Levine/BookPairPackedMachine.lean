import Levine.ResidualTransfers.TaggedWindows

/-! A joint ticket check using only the integer representation. An
accepted interval can be linked to the full diagram by PackedBridge. -/
namespace Levine.BookPair.PriceSearch.Packed
open Projected.Cached
open private force_eq from Levine.BookPairProjectedCache

structure Route where
  n : Nat
  axis : Fin 3
  base : Int
  ledger : PriceLedger
  words : PacketTree
  routes : PacketTree
  bound : Nat

def Route.key (r : Route) (j : Nat) : Nat :=
  (r.routes.get (j / 128) >>> (26 * (j % 128))) % 67108864

def Route.word (r : Route) (i : Nat) : Nat :=
  (r.words.get (i / 32) >>> (96 * (i % 32))) % (1 <<< 96)

def rename (g d : Nat) : Nat :=
  256 * ((g >>> (64 + 4*((d >>> 8)%8))) % 8) +
  16 * ((g >>> (4*((d >>> 4)%16))) % 16) + ((g >>> (4*(d%16))) % 16)

def read (f : Nat → Nat) : Nat → Nat → List Nat
  | 0,_ => []
  | k+1,z =>
    if z=1 then [] else force (f z) fun d => d :: force (z >>> 11) (read f k)

def cells (g x y : Nat) : Bool :=
  decide (x % 16777216 = y % 16777216 ∧ (x >>> 24)%256 = (y >>> 24)%256) &&
    (read (rename g) 8 (x >>> 35)).isPerm (read (fun z => z%2048) 8 (y >>> 35))

def Route.test (r : Route) (j : Nat) : Bool :=
  if j < 8*r.ledger.singleWidth then false else
  force (r.key j) fun t =>
    if t = 0 then Tagged.tagged r.n r.axis r.base r.ledger j else
      force ((t-1) >>> 8) fun k =>
      force ((t-1) % 256) fun i =>
        decide (k < r.ledger.ticketCount ∧ r.key k = 0 ∧ ¬k < 8*r.ledger.singleWidth ∧ i < r.bound) &&
          force (r.word i) fun g =>
          force (r.ledger.numericCell j) fun x =>
          force (r.ledger.numericCell k) fun y => cells g x y

def Route.Approved (r : Route) (lo hi : Nat) : Prop :=
  ∀ j, lo ≤ j → j < hi → r.test j = true

def Route.page (r : Route) (lo length : Nat) : Bool :=
  (List.range length).all fun j => force (lo + j) r.test

variable {r : Route} {lo mid hi : Nat}

theorem initial : r.Approved lo lo := fun _ a b => False.elim ((Nat.not_lt_of_ge a) b)

theorem join (a : r.Approved lo mid) (b : r.Approved mid hi) : r.Approved lo hi := by
  intro j hlo hhi
  exact if h : j < mid then a j hlo h else b j (Nat.le_of_not_lt h) hhi

theorem add (length : Nat) (a : r.Approved lo mid) (b : r.page mid length = true) :
    r.Approved lo (mid + length) := by
  apply join a
  intro j hj h
  have sub := List.all_eq_true.mp b (j-mid) (List.mem_range.mpr (by omega))
  simpa only [force_eq, Nat.add_sub_of_le hj] using sub

end Levine.BookPair.PriceSearch.Packed
