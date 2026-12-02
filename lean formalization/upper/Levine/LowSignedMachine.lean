/-! Each four-bit endpoint field is the index of a star in the
unsigned list. The second endpoint is the one whose observed bit gives
the negative sign of a crossing in the reference orientation. -/
namespace Levine.LowSigned

structure Layout where
  last : Nat
  first : Nat
  second : Nat
  deriving Inhabited

def Layout.count (L : Layout) := L.last+1

def Layout.hat (L : Layout) (packed : Nat) (u : Fin 15) : Fin L.count :=
  Fin.ofNat (L.last+1) ((packed >>> (4*u.val))%16)

def backward (z : Nat) (u : Fin 15) : Bool :=
  ([11,9,8,7,5,4,3,2,1,0] : List Nat).zipIdx.any (fun t => t.1==u.val && z.testBit t.2)

def bits {m : Nat} (f : Fin m → Bool) : Nat :=
  (List.ofFn (fun j : Fin m => if f j then 2^j.val else 0)).sum

def orientation (z : Nat) := bits (backward z)

def Layout.crossing (L : Layout) (y : Fin L.count → Bool) : Nat :=
  bits (fun u => y (L.hat L.first u) != y (L.hat L.second u))

def Layout.negative (L : Layout) (y : Fin L.count → Bool) : Nat :=
  bits (fun u => y (L.hat L.second u))

def Layout.cutAt (L : Layout) (x : Nat) := L.crossing (fun i => x.testBit i.val)
def Layout.negAt (L : Layout) (x : Nat) := L.negative (fun i => x.testBit i.val)

end Levine.LowSigned
