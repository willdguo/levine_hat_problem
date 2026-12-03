import Levine.BookPairSiblingMachine

/-! Candidate sign-class envelopes. Each word contributes its two low
32-bit fields. The guarded comparison in `Sibling.Group.valid` checks
the resulting proposal against all sixteen original sign classes. -/
namespace Levine.BookPair.SiblingCandidates

open Sibling Projected

def lowerMask (m j : Nat) :=
  let width := 64*2^j
  ((1 <<< width)-1)*Projected.sparseUnit (16*2^(j+1)) (m-(j+1))

def compact (m x : Nat) : Nat :=
  (List.range m).foldl (fun v j=>
    let b := 64*2^j
    let mask := lowerMask m j
    (v &&& mask) ||| (((v >>> (8*b)) &&& mask) <<< b)) x

def propose (n : Nat) (a : Fin 3) (base : Int) (pre : List Projected.Edge) (p m : Nat) (u : Fin 8) :=
  let raw := (Sibling.before n a base pre p m).toNat
  let top := fun sign=>
    let keep := (Projected.spread 16 (4294967295*(Sibling.mask a u sign):Int) m).toNat
    Projected.maximum m (raw &&& keep) &&& (1048575*Projected.sparseUnit 16 m)
  compact m ((top true) ||| ((top false) <<< 32))

end Levine.BookPair.SiblingCandidates
