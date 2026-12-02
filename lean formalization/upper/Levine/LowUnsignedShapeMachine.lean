import Levine.LowUnsignedData
import Levine.LowUnsignedData.Ends
import Levine.LowSignedMachine
import Levine.GraphRecord

namespace Levine.LowUnsigned

open LowSigned (Layout)

def layout (r : Fin 5732) : Layout :=
  let e := field Archive.ends 120 r.val
  ⟨(canonicalCode r)%16-1,e%2^60,e >>> 60⟩

def pairIndices (stars : List Nat) (u : Fin 15) :=
  (stars.zipIdx.filter (fun p => p.1.testBit u.val)).map Prod.snd

def shapeOK (L : Layout) (stars : List Nat) : Bool :=
  stars.length == L.count && (List.finRange 15).all (fun u =>
    let a := (L.hat L.first u).val
    let b := (L.hat L.second u).val
    pairIndices stars u == [a,b] && a != b &&
      (stars[a]?.getD 0).testBit u.val && (stars[b]?.getD 0).testBit u.val)

def shapeAt (i : Nat) :=
  let r : Fin 5732 := ⟨i%5732,Nat.mod_lt _ (by decide)⟩
  shapeOK (layout r) (canonical r)

end Levine.LowUnsigned
