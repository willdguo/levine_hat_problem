import Levine.CensusStars
import Levine.GraphicMinorCodes
import Levine.Quotient.Archive.Bases

/-! The first four bits choose the simplex character. The remaining bits
specify a linear combination of the published quotient basis. -/
namespace Levine.PhysicalCutMasks
open SpaceCensus

private def combine : List SpaceCensus.Code → SpaceCensus.Code
  | [] => 0
  | v::vs => wordXor v (combine vs)

def quotientWord {r : ℕ} (k : ℕ) (x : GraphicMinor.Codes.Code (r+4)) : SpaceCensus.Code :=
  combine (List.ofFn fun j : Fin r => if x.val.testBit (4+j.val) then PackedActions.digit (Archive.words r k) j.val else 0)

def axes {r : ℕ} (x : GraphicMinor.Codes.Code (r+4)) : Fin 16 := ⟨x.val%16,Nat.mod_lt _ (by decide)⟩

def field {r : ℕ} (k : ℕ) (x : GraphicMinor.Codes.Code (r+4)) := CensusStars.liftMask (quotientWord k x) (axes x)

end Levine.PhysicalCutMasks
