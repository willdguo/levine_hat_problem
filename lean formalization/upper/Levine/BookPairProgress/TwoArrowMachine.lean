import Levine.BookPairProgress.SiblingCandidates

/-! Fix every arrow except two. The first slot divides the Walsh states into
its positive and negative classes. Within each class we store both envelopes
for the second slot. After inserting the first arrow we again have an
ordinary two-class certificate for the second arrow. -/
namespace Levine.BookPair.TwoArrow
open Projected Sibling

structure Group where
  terms : List Projected.Edge
  first : Fin 8
  second : Fin 8
  price : Nat
  dim : Nat
  positive : Nat
  negative : Nat

def proposal (n : Nat) (a : Fin 3) (base : Int) (ts : List Projected.Edge)
    (p m : Nat) (f s : Fin 8) (b : Bool) : Nat :=
  let raw := (Sibling.before n a base ts p m).toNat
  let top := fun k =>
    let select := Sibling.mask a f b &&& Sibling.mask a s k
    let keep := (Projected.spread 16 (4294967295*select:Int) m).toNat
    Projected.maximum m (raw &&& keep) &&& (1048575*Projected.sparseUnit 16 m)
  SiblingCandidates.compact m ((top true) ||| ((top false) <<< 32))

def small (m v : Nat) : Bool := (v &&& (1048575*Projected.fill 1 (Projected.sparseUnit 2 m)))==v

def slab (a : Fin 3) (first second : Fin 8) (m caps : Nat) (sign : Bool) : Int :=
  Sibling.expand (Sibling.mask a second true) (Sibling.mask a second false) m caps+
    Projected.spread 16 (100000000*(Sibling.mask a first (!sign):Int)) m

def Group.valid (g : Group) (n : Nat) (a : Fin 3) (base : Int) : Bool :=
  let raw := Sibling.before n a base g.terms g.price g.dim
  decide (2≤g.price ∧ g.price≤128 ∧ g.terms.length≤6 ∧
    Projected.width n g.terms≤g.dim ∧ g.dim≤16) &&
  (small g.dim g.positive && small g.dim g.negative) &&
  (Projected.dominates g.dim (slab a g.first g.second g.dim g.positive true-raw) &&
   Projected.dominates g.dim (slab a g.first g.second g.dim g.negative false-raw))

def displacement (m h k : Nat) : Int :=
  let v : Int := 96*(1+4294967296)
  Projected.column 2 v m h-Projected.column 2 v m k

def guarded (m : Nat) (v : Int) : Bool :=
  decide (0≤v) && (v.toNat &&& (2147483648*Projected.fill 1 (Projected.sparseUnit 2 m))==0)

def candidate (g : Group) (h k : Nat) : Nat :=
  let d := displacement g.dim h k
  let hi := 2147483648*Projected.fill 1 (Projected.sparseUnit 2 g.dim)
  Projected.mix hi ((g.positive:Int)+d).toNat ((g.negative:Int)-d).toNat

def approves (g : Group) (h k caps : Nat) : Bool :=
  let d := displacement g.dim h k
  decide (h<g.dim ∧ k<g.dim) && small g.dim caps &&
  (guarded g.dim ((caps:Int)-((g.positive:Int)+d)) &&
   guarded g.dim ((caps:Int)-((g.negative:Int)-d)))

def following (g : Group) (h k caps : Nat) : Sibling.Group :=
  ⟨g.terms++[(g.first,h,k)],g.second,g.price,g.dim,caps⟩

end Levine.BookPair.TwoArrow
