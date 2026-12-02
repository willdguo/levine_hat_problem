import Levine.FiveHats

/-! Reference assignments for the two cyclic five-hat templates. The number
5 denotes either of the two monochromatic words, which have zero mixed
contribution. The word encoding lists the five signs from most to least
significant bit. These tables are the two assignments with tie choices
(2,4) and (4,4) in the proof's cycle certificate. -/

namespace Levine.FiveHats

open scoped BigOperators
open Finset

def wordSign (w : FlipPattern) (i : Head) : ℤ :=
  if w.val.testBit (4 - i.val) then 1 else -1

def referenceCell (second : Bool) (w : FlipPattern) : Nat :=
  let cells : Array Nat :=
    if second then
      #[5,4,3,4,2,4,3,4,1,1,3,4,2,2,3,4,0,0,0,0,2,0,3,0,1,1,1,1,2,2,3,5]
    else
      #[5,4,3,4,2,2,3,4,1,4,1,4,2,2,3,4,0,0,3,0,0,0,3,0,1,1,1,1,2,2,3,5]
  cells[w.val]!

def cellMoment (second : Bool) (i j : Head) : ℤ :=
  ∑ w : FlipPattern, if referenceCell second w = j.val then wordSign w i else 0

def cyclicMoment (second : Bool) (i j : Head) : ℤ :=
  match (j.val + 5 - i.val) % 5 with
  | 0 => 6
  | 1 => 2
  | 2 => if second then 0 else -2
  | 3 => if second then -2 else 0
  | _ => -6

set_option maxHeartbeats 3000000 in
theorem extracted_reference_moments :
    ∀ (second : Bool) (i j : Head), cellMoment second i j = cyclicMoment second i j := by
  decide +kernel

def referenceScores (second : Bool) (z : FlipPattern) (i : Head) : ℚ :=
  ((∑ j : Head, cellMoment second i j * wordSign z j : ℤ) : ℚ) / 32

private def cyclicScores (second : Bool) (z : FlipPattern) (i : Head) : ℚ :=
  ((∑ j : Head, cyclicMoment second i j * wordSign z j : ℤ) : ℚ) / 32

set_option maxHeartbeats 5000000 in
set_option maxRecDepth 100000 in
private theorem cyclic_reference_value :
    ∀ second : Bool, referenceMean (cyclicScores second) = 201 / 512 := by
  decide +kernel

theorem reference_value (second : Bool) :
    referenceMean (referenceScores second) = 201 / 512 := by
  have h : referenceScores second = cyclicScores second := by
    funext z i
    simp [referenceScores, cyclicScores, extracted_reference_moments]
  rw [h, cyclic_reference_value]

theorem zero_moves_le {J : Type*} [Fintype J] (data : Moves J)
    (second : Bool) (h : data.reference = referenceScores second) :
    data.meanHalfRange (fun _ => 0) ≤ 2 / 5 := by
  rw [Moves.meanHalfRange_zero, h, reference_value]
  norm_num

end Levine.FiveHats
