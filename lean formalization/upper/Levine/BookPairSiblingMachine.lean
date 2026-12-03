import Levine.BookPairProjectedBatch

/-! Once a prefix and the next Walsh sign are fixed, only two scores
per word are needed. They bound the prefix on the positive and the
negative sign class of the new slot. Each possible directed edge
then changes the two scores by opposite amounts. -/
namespace Levine.BookPair.Sibling
open PriceSearch Projected

structure Group where
  terms : List Projected.Edge
  slot : Fin 8
  price : Nat
  dim : Nat
  caps : Nat

def mask (a : Fin 3) (u : Fin 8) (positive : Bool) : Nat :=
  let ones := (fill16 1 : Int)
  let sign := Projected.maskSign a u
  ((if positive then ones+sign else ones-sign)/2).toNat

def before (n : Nat) (a : Fin 3) (base : Int) (ts : List Projected.Edge) (p m : Nat) : Int :=
  let edges := (ts.map fun t =>
    let s := Projected.maskSign a t.1
    Projected.column 16 s m (t.2.1%m)-Projected.column 16 s m (t.2.2%m)).sum
  262144*Projected.flat m+(96*edges+(p:Int)*Projected.extend 16 n base (m-n))

def expand (yes no : Nat) : Nat → Nat → Nat
  | 0,v => (v%4294967296)*yes+((v >>> 32)%4294967296)*no
  | m+1,v =>
    let b := 64*2^m
    expand yes no m (v &&& ((1 <<< b)-1)) +
      ((expand yes no m (v >>> b)) <<< (512*2^m))

def dense : Nat → Nat → Nat → Nat
  | 0,x,y => (x%4294967296)+((y%4294967296) <<< 32)
  | m+1,x,y =>
    let b := 512*2^m
    let low := (1 <<< b)-1
    dense m (x &&& low) (y &&& low) +
      ((dense m (x >>> b) (y >>> b)) <<< (64*2^m))

/-- A proposed pair of class bounds for every word. Its use is
justified by the separate guarded comparison in 'Group.valid'. -/
def propose (n : Nat) (a : Fin 3) (base : Int) (pre : List Projected.Edge) (p m : Nat) (u : Fin 8) :=
  let raw := (before n a base pre p m).toNat
  let top := fun b =>
    let keep := (Projected.spread 16 (4294967295*(mask a u b):Int) m).toNat
    Projected.maximum m (raw &&& keep) &&& (1048575*Projected.sparseUnit 16 m)
  dense m (top true) (top false)

def Group.valid (g : Group) (n : Nat) (a : Fin 3) (base : Int) : Bool :=
  decide (2≤g.price ∧ g.price≤128 ∧ g.terms.length≤7 ∧
    Projected.width n g.terms≤g.dim ∧ g.dim≤16) &&
  (g.caps &&& (1048575*(fill 1 (Projected.sparseUnit 2 g.dim)))==g.caps) &&
  Projected.dominates g.dim
    ((expand (mask a g.slot true) (mask a g.slot false) g.dim g.caps:Int)-
      before n a base g.terms g.price g.dim)

def fold : Nat → Nat → Nat
  | 0,x => x
  | m+1,x => let b := 64*2^m
             fold m ((x &&& ((1 <<< b)-1))+(x >>> b))

def fits (m p : Nat) (ceiling raw : Int) : Bool :=
  let units := Projected.sparseUnit 2 m
  let high := 2147483648*fill 1 units
  let t := raw.toNat
  let x := Projected.mix high t (t >>> 32)
  let peak := x &&& (1048575*units)
  let delta := (fill 1 peak:Int)-raw
  (decide (0≤delta) && ((delta.toNat &&& high)==0)) &&
    decide ((1048576:Int)*(5*((fold m peak:Int)-262144*2^m)-1344*(p:Int)*2^m)≤ceiling*2^m)

def after (g : Group) (head tail : Nat) : Int :=
  let s : Int := 96*(1-4294967296)
  (g.caps:Int)+(Projected.column 2 s g.dim head-Projected.column 2 s g.dim tail)

def Group.accept (g : Group) (n : Nat) (t : NumericTicket) : Bool :=
  match t.terms.getLast? with
  | none => false
  | some e => decide (t.terms.dropLast=g.terms ∧ e.1=g.slot ∧ t.price=g.price ∧
      Projected.width n t.terms=g.dim) && fits g.dim g.price t.ceiling (after g e.2.1 e.2.2)

end Levine.BookPair.Sibling
