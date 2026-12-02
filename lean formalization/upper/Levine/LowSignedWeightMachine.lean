import Levine.LowSignedMachine

namespace Levine.LowSigned

def simplex (r : Nat) : Nat :=
  (if r.testBit 0 then 21845 else 0) ^^^ (if r.testBit 1 then 26214 else 0) ^^^
  (if r.testBit 2 then 30840 else 0) ^^^ (if r.testBit 3 then 32640 else 0)

structure Price where
  weights : Nat
  edgeWeights : Nat
  lower : Array Nat
  higher : Array Nat
  deriving Inhabited

def field (p : Nat) (u : Fin 15) := (p >>> (32*u.val))%4294967296

def Price.mass (p : Price) := (List.ofFn (field p.weights)).sum

def Price.edge (p : Price) (u : Fin 15) : Nat :=
  (List.ofFn (fun t : Fin 15 => if (simplex (t.val+1)).testBit u.val then field p.weights t else 0)).sum

def Price.direct (p : Price) (m : Nat) : Nat :=
  (List.ofFn (fun u : Fin 15 => if m.testBit u.val then field p.edgeWeights u else 0)).sum

def Price.valid (p : Price) : Bool :=
  (List.finRange 15).all (fun u => field p.edgeWeights u == p.edge u) &&
  (List.range 256).all (fun j => p.lower[j]! == p.direct j) &&
  (List.range 128).all (fun j => p.higher[j]! == p.direct (j <<< 8))

def Price.cost (p : Price) (m : Nat) := p.lower[m%256]! + p.higher[(m >>> 8)%128]!

def Price.dist (p : Price) (cut neg : Nat) (r : Fin 16) :=
  p.cost (cut &&& (neg ^^^ simplex r.val))

def Price.width (p : Price) (c n : Nat) : Nat :=
  let f := p.dist c n
  let vals := List.ofFn f
  vals.foldr max 0 - vals.foldr min (f 0)

def Price.paid (p : Price) (L : Layout) (z : Fin 1024) : Bool :=
  decide (0<p.mass ∧ 5*(List.ofFn (fun x : Fin (2^L.count) =>
    p.width (L.cutAt x.val) (orientation z.val ^^^ L.negAt x.val))).sum≤16*(2^L.count)*p.mass)

end Levine.LowSigned
