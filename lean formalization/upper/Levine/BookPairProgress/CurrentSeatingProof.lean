import Levine.BookPairProgress.CurrentCases
import Levine.BookJoint.Axis0Left148Seats127_138
import Levine.BookJoint.Axis0Left148Seat148
import Levine.BookJoint.Axis0Left148Seat149
import Levine.BookJoint.Axis0Left148Seat150
import Levine.BookJoint.Axis0Left148Seat151

set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

namespace Levine.BookPair.Verified

/-- Discharge the remaining seating premise of the regular-book classification.
The pricing and physical graph obligations are separate. -/
theorem all_current_seats (j : Fin 155) (h : j ∈ currentSeats) :
    Joint.run 0 148 j = true := by
  have list_eq : currentSeats = [127, 128, 130, 132, 133, 136, 137, 138, 148, 149, 150, 151] := by decide +kernel
  rw [list_eq] at h
  simp only [List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact Joint.checked148_127
  · exact Joint.checked148_128
  · exact Joint.checked148_130
  · exact Joint.checked148_132
  · exact Joint.checked148_133
  · exact Joint.checked148_136
  · exact Joint.checked148_137
  · exact Joint.checked148_138
  · exact Joint.checked148_148
  · exact Joint.checked148_149
  · exact Joint.checked148_150
  · exact Joint.checked148_151

#print axioms all_current_seats
end Levine.BookPair.Verified
