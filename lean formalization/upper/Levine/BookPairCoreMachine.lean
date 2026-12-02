import Levine.BookPairNumericTicket

/-! The numerical kernel uses integers and the four packed ledger arrays.
The geometric meaning of its core plane and Walsh signs is proved in
`BookPairMachineSound`. -/
namespace Levine.BookPair.Machine
open PriceSearch
abbrev Edge := Fin 8 × Nat × Nat

def signs : Array (Array Int) := #[
#[-0x1000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000000fffffffefffffffefffffffefffffffefffffffefffffffefffffffefffffffefffffffefffffffefffffffefffffffefffffffefffffffefffffffeffffffff,0x100000000fffffffeffffffff0000000100000000fffffffeffffffff0000000100000000fffffffeffffffff0000000100000000fffffffefffffffefffffffeffffffff0000000100000000fffffffeffffffff0000000100000000fffffffeffffffff0000000100000000fffffffeffffffff0000000100000001,0x1000000010000000100000000fffffffefffffffefffffffeffffffff00000001000000010000000100000000fffffffefffffffefffffffefffffffefffffffefffffffefffffffeffffffff00000001000000010000000100000000fffffffefffffffefffffffeffffffff00000001000000010000000100000001,-0x100000000fffffffefffffffefffffffeffffffff00000001000000010000000100000000fffffffefffffffefffffffeffffffff0000000100000000fffffffeffffffff00000001000000010000000100000000fffffffefffffffefffffffeffffffff00000001000000010000000100000000fffffffeffffffff,0x100000001000000010000000100000001000000010000000100000000fffffffefffffffefffffffefffffffefffffffefffffffefffffffefffffffefffffffefffffffefffffffefffffffefffffffefffffffefffffffeffffffff0000000100000001000000010000000100000001000000010000000100000001,-0x100000000fffffffeffffffff0000000100000000fffffffefffffffefffffffeffffffff0000000100000000fffffffeffffffff0000000100000000fffffffeffffffff0000000100000000fffffffeffffffff00000001000000010000000100000000fffffffeffffffff0000000100000000fffffffeffffffff,-0x1000000010000000100000000fffffffefffffffefffffffefffffffefffffffefffffffefffffffeffffffff00000001000000010000000100000000fffffffefffffffefffffffeffffffff0000000100000001000000010000000100000001000000010000000100000000fffffffefffffffefffffffeffffffff,0x100000000fffffffefffffffefffffffeffffffff0000000100000000fffffffeffffffff00000001000000010000000100000000fffffffefffffffefffffffeffffffff00000001000000010000000100000000fffffffeffffffff0000000100000000fffffffefffffffefffffffeffffffff0000000100000001],
#[-0x1000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000000fffffffefffffffefffffffefffffffefffffffefffffffefffffffefffffffefffffffefffffffefffffffefffffffefffffffefffffffefffffffeffffffff,0xffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000fffffffeffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000001,0x1000000010000000100000000fffffffefffffffefffffffeffffffff00000001000000010000000100000000fffffffefffffffefffffffefffffffefffffffefffffffefffffffeffffffff00000001000000010000000100000000fffffffefffffffefffffffeffffffff00000001000000010000000100000001,-0xffffffff00000000fffffffeffffffff00000000ffffffff0000000100000000ffffffff00000000fffffffeffffffff00000000ffffffff00000000ffffffff00000000ffffffff0000000100000000ffffffff00000000fffffffeffffffff00000000ffffffff0000000100000000ffffffff00000000ffffffff,0x100000001000000010000000100000001000000010000000100000000fffffffefffffffefffffffefffffffefffffffefffffffefffffffefffffffefffffffefffffffefffffffefffffffefffffffefffffffefffffffeffffffff0000000100000001000000010000000100000001000000010000000100000001,-0xffffffff00000000ffffffff00000000ffffffff00000000fffffffeffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff0000000100000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff,-0x1000000010000000100000000fffffffefffffffefffffffefffffffefffffffefffffffefffffffeffffffff00000001000000010000000100000000fffffffefffffffefffffffeffffffff0000000100000001000000010000000100000001000000010000000100000000fffffffefffffffefffffffeffffffff,0xffffffff00000000fffffffeffffffff00000000ffffffff00000000ffffffff00000000ffffffff0000000100000000ffffffff00000000fffffffeffffffff00000000ffffffff0000000100000000ffffffff00000000ffffffff00000000ffffffff00000000fffffffeffffffff00000000ffffffff00000001],
#[-0x1000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000000fffffffefffffffefffffffefffffffefffffffefffffffefffffffefffffffefffffffefffffffefffffffefffffffefffffffefffffffefffffffeffffffff,-0xfffffffeffffffff0000000100000000fffffffeffffffff0000000100000000fffffffeffffffff0000000100000000fffffffeffffffff00000000ffffffff0000000100000000fffffffeffffffff0000000100000000fffffffeffffffff0000000100000000fffffffeffffffff0000000100000000ffffffff,0x1000000010000000100000000fffffffefffffffefffffffeffffffff00000001000000010000000100000000fffffffefffffffefffffffefffffffefffffffefffffffefffffffeffffffff00000001000000010000000100000000fffffffefffffffefffffffeffffffff00000001000000010000000100000001,0xfffffffeffffffff00000000ffffffff0000000100000000ffffffff00000000fffffffeffffffff00000000ffffffff0000000100000000fffffffeffffffff0000000100000000ffffffff00000000fffffffeffffffff00000000ffffffff0000000100000000ffffffff00000000fffffffeffffffff00000001,0x100000001000000010000000100000001000000010000000100000000fffffffefffffffefffffffefffffffefffffffefffffffefffffffefffffffefffffffefffffffefffffffefffffffefffffffefffffffefffffffeffffffff0000000100000001000000010000000100000001000000010000000100000001,0xfffffffeffffffff0000000100000000fffffffeffffffff00000000ffffffff0000000100000000fffffffeffffffff0000000100000000fffffffeffffffff0000000100000000fffffffeffffffff0000000100000000ffffffff00000000fffffffeffffffff0000000100000000fffffffeffffffff00000001,-0x1000000010000000100000000fffffffefffffffefffffffefffffffefffffffefffffffefffffffeffffffff00000001000000010000000100000000fffffffefffffffefffffffeffffffff0000000100000001000000010000000100000001000000010000000100000000fffffffefffffffefffffffeffffffff,-0xfffffffeffffffff00000000ffffffff0000000100000000fffffffeffffffff0000000100000000ffffffff00000000fffffffeffffffff00000000ffffffff0000000100000000ffffffff00000000fffffffeffffffff0000000100000000fffffffeffffffff00000000ffffffff0000000100000000ffffffff]]

def maskSign (a : Fin 3) (u : Fin 8) := signs[a.val]![u.val]!

def width (core : Nat) : List Edge → Nat
  | [] => core
  | t::ts => max (max (t.2.1+1) (t.2.2+1)) (width core ts)

def copy (m z : Nat) := z+(z <<< (1024*2^m))

def units : Nat → Nat
  | 0 => 1
  | m+1 => copy m (units m)

def intCopy (m : Nat) (z : Int) := z+(z <<< (1024*2^m))

def spread (z : Int) : Nat → Int
  | 0 => z
  | k+1 => intCopy k (spread z k)

def column (z : Int) : Nat → Nat → Int
  | 0,_ => 0
  | k+1,j => if j<k then intCopy k (column z k j) else
    if j=k then (spread z k) <<< (1024*2^k) else 0

def corePlane (n : Nat) (coefficients : Array Int) : Int :=
  (List.range n).foldl (fun z i => z+column coefficients[i]! n i) 0

def extend (base : Nat) (z : Int) : Nat → Int
  | 0 => z
  | k+1 => intCopy (base+k) (extend base z k)

def fill (n v : Nat) := v+(v <<< (32*n))

def fill32 (v : Nat) := fill 16 (fill 8 (fill 4 (fill 2 (fill 1 v))))

def directed (m : Nat) (a : Fin 3) (ts : List Edge) : Int :=
  (ts.map (fun t => let z := maskSign a t.1
    column z m (t.2.1%m) - column z m (t.2.2%m))).sum

def shiftedData (count : Nat) (a : Fin 3) (base : Int) (ts : List Edge) (p : Nat) : Int :=
  let m := width count ts
  (262144:Int)*(fill32 (units m):Nat)+(96*directed m a ts+(p:Int)*extend count base (m-count))

def step (hi v distance : Nat) : Nat :=
  let b := v >>> (32*distance)
  let sel := (((v+hi-b) &&& hi) >>> 31)*4294967295
  (v &&& sel) ||| (b ^^^ (b &&& sel))

def maximum (hi v : Nat) : Nat :=
  step hi (step hi (step hi (step hi (step hi v 1) 2) 4) 8) 16

def foldResult : Nat → Nat → Nat
  | 0,x => x
  | m+1,x =>
    let k := 1024*2^m
    foldResult m ((x &&& ((1 <<< k)-1))+(x >>> k))

def bound (m p : Nat) (ceiling raw : Int) : Bool :=
  let count : Nat := 2^m
  let u := units m
  let high := 2147483648*fill32 u
  let x := maximum high raw.toNat
  let peak := x &&& (1048575*u)
  let d := (fill32 peak:Int)-raw
  decide (0≤d) && ((d.toNat &&& high)==0) &&
    decide ((1048576:Int)*(5*((foldResult m peak:Int)-262144*count)-1344*(p:Int)*count)≤ceiling*count)

def ticket (count : Nat) (a : Fin 3) (base : Int) (t : NumericTicket) : Bool :=
  let m := width count t.terms
  decide (2≤t.price ∧ t.price≤128 ∧ t.terms.length≤8 ∧ m≤16) &&
    bound m t.price t.ceiling (shiftedData count a base t.terms t.price)

def window (count : Nat) (a : Fin 3) (base : Int) (L : PriceLedger) (step j : Nat) :=
  (List.range step).all (fun i => ticket count a base (L.numericTicket ((step*j+i)%L.ticketCount)))

def batch (n : Nat) (a : Fin 3) (b : Int) (L : PriceLedger) (step start : Nat) : Nat → Bool
  | 0 => true
  | i+1 => batch n a b L step start i && window n a b L step (start+i)

theorem grow {n : Nat} {a : Fin 3} {b : Int} {L : PriceLedger} {step start i : Nat}
    (old : batch n a b L step start i=true) (next : window n a b L step (start+i)=true) :
    batch n a b L step start (i+1)=true := by simp only [batch,old,next,Bool.and_self]

end Levine.BookPair.Machine
