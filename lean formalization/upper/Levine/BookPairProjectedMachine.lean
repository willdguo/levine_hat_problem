import Levine.BookPairNumericTicket

/-! The joint frequencies have sixteen different Walsh sign vectors.
A proposed envelope for each sign vector is compared with both of its
original frequencies on every input word. -/
namespace Levine.BookPair.Projected
open PriceSearch
abbrev Edge := Fin 8 × Nat × Nat

def signs : Array (Array Int) := #[
  #[-0x100000001000000010000000100000001000000010000000100000000fffffffefffffffefffffffefffffffefffffffefffffffefffffffeffffffff,0xffffffff00000000ffffffff00000000ffffffff00000000fffffffeffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000001,0x100000000fffffffeffffffff0000000100000000fffffffefffffffefffffffeffffffff0000000100000000fffffffeffffffff0000000100000001,-0xfffffffeffffffff0000000100000000fffffffeffffffff00000000ffffffff0000000100000000fffffffeffffffff0000000100000000ffffffff,0x1000000010000000100000000fffffffefffffffefffffffefffffffefffffffefffffffefffffffeffffffff00000001000000010000000100000001,-0xffffffff00000000fffffffeffffffff00000000ffffffff00000000ffffffff00000000ffffffff0000000100000000ffffffff00000000ffffffff,-0x100000000fffffffefffffffefffffffeffffffff0000000100000000fffffffeffffffff00000001000000010000000100000000fffffffeffffffff,0xfffffffeffffffff00000000ffffffff0000000100000000fffffffeffffffff0000000100000000ffffffff00000000fffffffeffffffff00000001],
  #[-0x100000001000000010000000100000001000000010000000100000000fffffffefffffffefffffffefffffffefffffffefffffffefffffffeffffffff,0xffffffff00000000ffffffff00000000ffffffff00000000fffffffeffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000001,0x100000000fffffffeffffffff0000000100000000fffffffefffffffefffffffeffffffff0000000100000000fffffffeffffffff0000000100000001,-0xfffffffeffffffff0000000100000000fffffffeffffffff00000000ffffffff0000000100000000fffffffeffffffff0000000100000000ffffffff,0x1000000010000000100000000fffffffefffffffefffffffefffffffefffffffefffffffefffffffeffffffff00000001000000010000000100000001,-0xffffffff00000000fffffffeffffffff00000000ffffffff00000000ffffffff00000000ffffffff0000000100000000ffffffff00000000ffffffff,-0x100000000fffffffefffffffefffffffeffffffff0000000100000000fffffffeffffffff00000001000000010000000100000000fffffffeffffffff,0xfffffffeffffffff00000000ffffffff0000000100000000fffffffeffffffff0000000100000000ffffffff00000000fffffffeffffffff00000001],
  #[-0x100000001000000010000000100000001000000010000000100000000fffffffefffffffefffffffefffffffefffffffefffffffefffffffeffffffff,0xffffffff00000000ffffffff00000000ffffffff00000000fffffffeffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000001,0x100000000fffffffeffffffff0000000100000000fffffffefffffffefffffffeffffffff0000000100000000fffffffeffffffff0000000100000001,-0xfffffffeffffffff0000000100000000fffffffeffffffff00000000ffffffff0000000100000000fffffffeffffffff0000000100000000ffffffff,0x1000000010000000100000000fffffffefffffffefffffffefffffffefffffffefffffffefffffffeffffffff00000001000000010000000100000001,-0xffffffff00000000fffffffeffffffff00000000ffffffff00000000ffffffff00000000ffffffff0000000100000000ffffffff00000000ffffffff,-0x100000000fffffffefffffffefffffffeffffffff0000000100000000fffffffeffffffff00000001000000010000000100000000fffffffeffffffff,0xfffffffeffffffff00000000ffffffff0000000100000000fffffffeffffffff0000000100000000ffffffff00000000fffffffeffffffff00000001]]

def maskSign (a : Fin 3) (u : Fin 8) := signs[a.val]![u.val]!

def width (core : Nat) : List Edge → Nat
  | [] => core
  | t::ts => max (max (t.2.1+1) (t.2.2+1)) (width core ts)

def copy (k m z : Nat) := z+(z <<< (32*k*2^m))
def intCopy (k m : Nat) (z : Int) := z+(z <<< (32*k*2^m))

def sparseUnit (k : Nat) : Nat → Nat
  | 0 => 1
  | m+1 => copy k m (sparseUnit k m)

def spread (k : Nat) (z : Int) : Nat → Int
  | 0 => z
  | m+1 => intCopy k m (spread k z m)

def column (k : Nat) (z : Int) : Nat → Nat → Int
  | 0,_ => 0
  | m+1,j => if j<m then intCopy k m (column k z m j) else
    if j=m then spread k z m <<< (32*k*2^m) else 0

def corePlane (n : Nat) (coeff : Array Int) : Int :=
  (List.range n).foldl (fun acc j => acc+column 16 coeff[j]! n j) 0

def extend (k base : Nat) (z : Int) : Nat → Int
  | 0 => z
  | i+1 => intCopy k (base+i) (extend k base z i)

def fill (n v : Nat) := v+(v <<< (32*n))
def fill16 (v : Nat) := fill 8 (fill 4 (fill 2 (fill 1 v)))
def flat (m : Nat) := fill16 (sparseUnit 16 m)
def hi (m : Nat) := 2147483648*flat m

def mix (high x y : Nat) : Nat :=
  let sel := (((x+high-y) &&& high) >>> 31)*4294967295
  y ^^^ ((x ^^^ y) &&& sel)

def envelope (m : Nat) (left right : Int) : Nat :=
  let offset : Int := 2048*flat m
  mix (hi m) (offset+left).toNat (offset+right).toNat &&& (4095*flat m)

def baseline (n : Nat) (v : Nat) : Int := (v:Int)-2048*flat n

def dominates (m : Nat) (delta : Int) : Bool :=
  decide (0≤delta) && ((delta.toNat &&& hi m)==0)

def checked (n : Nat) (v : Nat) (left right : Int) : Bool :=
  (v &&& (4095*flat n)==v) && dominates n (baseline n v-left) && dominates n (baseline n v-right)

def data (n : Nat) (a : Fin 3) (base : Int) (ts : List Edge) (p : Nat) : Int :=
  let m := width n ts
  let edges := (ts.map (fun t => let c := maskSign a t.1
    column 16 c m (t.2.1%m)-column 16 c m (t.2.2%m))).sum
  262144*flat m+(96*edges+(p:Int)*extend 16 n base (m-n))

def maximum (m : Nat) (raw : Nat) : Nat :=
  let f := fun (v s : Nat) => mix (hi m) v (v >>> (32*s))
  f (f (f (f raw 1) 2) 4) 8

def fold : Nat → Nat → Nat
  | 0,x => x
  | m+1,x => let k := 512*2^m; fold m ((x &&& ((1 <<< k)-1))+(x >>> k))

def fits (m p : Nat) (c raw : Int) : Bool :=
  let N : Nat := 2^m
  let peak := maximum m raw.toNat &&& (1048575*sparseUnit 16 m)
  dominates m ((fill16 peak:Int)-raw) &&
    decide ((1048576:Int)*(5*((fold m peak:Int)-262144*N)-1344*(p:Int)*N)≤c*N)

def ticket (n : Nat) (a : Fin 3) (base : Int) (t : NumericTicket) : Bool :=
  let m := width n t.terms
  decide (2≤t.price ∧ t.price≤128 ∧ t.terms.length≤8 ∧ m≤16) &&
    fits m t.price t.ceiling (data n a base t.terms t.price)

def window (n : Nat) (a : Fin 3) (base : Int) (L : PriceLedger) (step j : Nat) : Bool :=
  (List.range step).all (fun i => ticket n a base (L.numericTicket ((step*j+i)%L.ticketCount)))

end Levine.BookPair.Projected
