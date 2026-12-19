import Levine.CutChartWords
import Batteries.Tactic.OpenPrivate

/-! The sixteen words in each quotient class have the same representative.
Compute its section once, before varying the low four coordinates. -/
namespace Levine.PhysicalCutMasks
open SpaceCensus
open private combine from Levine.CutChartWords

private def force (x : ℕ) (f : ℕ → ℕ) :=
  match x with
  | 0 => f 0
  | n+1 => f (n+1)

private theorem force_eq (x : ℕ) (f : ℕ → ℕ) : force x f = f x := by
  cases x <;> rfl

private def sectionAt (r k q : ℕ) :=
  Quotient.sectionMask (combine (List.ofFn fun j : Fin r =>
    if q.testBit j.val then PackedActions.digit (Archive.words r k) j.val else 0)).val

def cachedField {r : ℕ} (k : ℕ) (x : GraphicMinor.Codes.Code (r+4)) :=
  (force (x.val / 16) (sectionAt r k) ^^^ force (x.val % 16) Quotient.simplexMask) % (2^15)

theorem cachedField_eq (r k : ℕ) : cachedField (r:=r) k = field k := by
  funext x
  have bit (j : Fin r) : (x.val / 16).testBit j.val = x.val.testBit (4+j.val) := by
    change (x.val / 2^4).testBit _ = _
    rw [Nat.testBit_div_two_pow, Nat.add_comm j.val 4]
  simp only [cachedField, force_eq, sectionAt, bit, field, quotientWord, CensusStars.liftMask]
  rfl

end Levine.PhysicalCutMasks
