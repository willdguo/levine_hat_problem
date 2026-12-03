import Levine.BookPairProgress.RemainingPrices
import Levine.BookPairProgress.EndpointGroup0
import Levine.BookPairProgress.EndpointGroup1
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

/-! The book classification reduces every simultaneous placement of two
regular books to these explicit lists of seating and pricing checks. -/
namespace Levine.BookPair.Verified

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private def reviewed : List (Fin 155) := [110,111,112,113,114,116,117,118,119,120,123,124,125,126]

/-- Right templates still requiring a joint seating proof when the axis is
zero and the left template is 148. -/
def currentSeats := remainingSeats.filter (fun j => j ∉ reviewed)

theorem current_seat_count : currentSeats.length = 12 := by decide +kernel

private theorem reviewed_seat (j : Fin 155) (member : j ∈ reviewed) :
    Joint.run 0 148 j = true := by
  have which : j = 110 ∨ j = 111 ∨ j = 112 ∨ j = 113 ∨ j = 114 ∨ j = 116 ∨ j = 117 ∨ j = 118 ∨ j = 119 ∨ j = 120 ∨ j = 123 ∨ j = 124 ∨ j = 125 ∨ j = 126 := by
    simpa only [reviewed,List.mem_cons,List.not_mem_nil,or_false] using member
  apply Joint.of_quick
  rcases which with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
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

theorem placement_of_current_seats (seats : ∀ j : Fin 155, j ∈ currentSeats → Joint.run 0 148 j = true) :
    PlacementCoverage := by
  apply placement_of_remaining
  intro j member
  by_cases verified : j ∈ reviewed
  · exact reviewed_seat j verified
  · exact seats j (List.mem_filter.mpr ⟨member, decide_eq_true verified⟩)

private def endpointRows := EndpointGroup0.rows ++ EndpointGroup1.rows
private theorem endpoint_prices : AllPriced endpointRows :=
  EndpointGroup0.prices.append EndpointGroup1.prices

/-- Normalized diagrams for which a low-score or physical price proof is
still required. -/
def currentDiagrams := unpricedDiagrams.filter (fun j => j ∉ endpointRows)

theorem current_diagram_count : currentDiagrams.length = 86 := by decide +kernel

theorem current_diagrams_distinct : currentDiagrams.Nodup :=
  unpriced_diagrams_distinct.filter _

theorem catalogue_outside_current (j : Fin 8371) (h : j ∉ currentDiagrams) :
    (catalogue j).Low ∨ (catalogue j).Priced := by
  by_cases residual : j ∈ unpricedDiagrams
  · by_cases added : j ∈ endpointRows
    · exact Or.inr (endpoint_prices.atIndex j added)
    · exact (h (List.mem_filter.mpr ⟨residual, decide_eq_true added⟩)).elim
  · exact priced_or_low_outside j residual

theorem distinct_pairs_of_current
    (seats : ∀ j : Fin 155, j ∈ currentSeats → Joint.run 0 148 j = true)
    (prices : ∀ j : Fin 8371, j ∈ currentDiagrams →
      (catalogue j).Low ∨ (catalogue j).Priced) :
    CorePrices.DistinctPairChecks (fun k => 4 ≤ k.val) := by
  apply distinct_pairs_of_catalogue (placement_of_current_seats seats)
  intro j
  by_cases residual : j ∈ currentDiagrams
  · exact prices j residual
  · exact catalogue_outside_current j residual

end Levine.BookPair.Verified
