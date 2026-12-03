import Levine.RegularBookProgress
import Levine.BookJoint.Axis0Left148From110
import Levine.BookJoint.PackedRight113
import Levine.BookJoint.PackedRight114
import Levine.BookJoint.PackedRight116
import Levine.BookJoint.PackedRight117
import Levine.BookJoint.PackedRight118
import Levine.BookJoint.PackedRight119
import Levine.BookJoint.PackedRight120
import Levine.BookJoint.PackedRight123
import Levine.BookJoint.PackedRight124
import Levine.BookJoint.PackedRight125
import Levine.BookJoint.PackedRight126
import Levine.BookJoint.PackedRight127
import Levine.BookJoint.PackedRight128
import Levine.BookJoint.PackedRight130
import Levine.BookJoint.PackedRight132
import Levine.BookJoint.PackedRight133
import Levine.BookJoint.PackedRight136
import Levine.BookJoint.PackedRight137
import Levine.BookJoint.PackedRight138
import Levine.BookJoint.PackedRight148
import Levine.BookJoint.PackedRight149
import Levine.BookJoint.PackedRight150
import Levine.BookJoint.PackedRight151

/-! Every pair among the six regular books has a placement in the joint
catalogue. The final left template has ten old or identified hats.
For each right template we check its exhaustive list of matchings. -/
namespace Levine.BookPair.Verified

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem final_seatings (j : Fin 155) (member : j ∈ remainingSeats) : Joint.run 0 148 j = true := by
  have which : j = 110 ∨ j = 111 ∨ j = 112 ∨ j = 113 ∨ j = 114 ∨ j = 116 ∨ j = 117 ∨ j = 118 ∨ j = 119 ∨ j = 120 ∨ j = 123 ∨ j = 124 ∨ j = 125 ∨ j = 126 ∨ j = 127 ∨ j = 128 ∨ j = 130 ∨ j = 132 ∨ j = 133 ∨ j = 136 ∨ j = 137 ∨ j = 138 ∨ j = 148 ∨ j = 149 ∨ j = 150 ∨ j = 151 := by
    simpa only [remainingSeats, List.mem_cons, List.not_mem_nil, or_false] using member
  apply Joint.of_quick
  rcases which with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact Joint.checked148From110 110 (by decide) (by decide)
  · exact Joint.checked148From110 111 (by decide) (by decide)
  · exact Joint.checked148From110 112 (by decide) (by decide)
  · exact Joint.packedRight113
  · exact Joint.packedRight114
  · exact Joint.packedRight116
  · exact Joint.packedRight117
  · exact Joint.packedRight118
  · exact Joint.packedRight119
  · exact Joint.packedRight120
  · exact Joint.packedRight123
  · exact Joint.packedRight124
  · exact Joint.packedRight125
  · exact Joint.packedRight126
  · exact Joint.packedRight127
  · exact Joint.packedRight128
  · exact Joint.packedRight130
  · exact Joint.packedRight132
  · exact Joint.packedRight133
  · exact Joint.packedRight136
  · exact Joint.packedRight137
  · exact Joint.packedRight138
  · exact Joint.packedRight148
  · exact Joint.packedRight149
  · exact Joint.packedRight150
  · exact Joint.packedRight151

/-- Every simultaneous placement of two regular books has a representative
in the joint catalogue. -/
theorem regular_placement_coverage : PlacementCoverage := placement_of_remaining final_seatings

end Levine.BookPair.Verified
