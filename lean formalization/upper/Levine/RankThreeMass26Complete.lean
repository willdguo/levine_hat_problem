import Levine.RankThreeExteriorRows
import Levine.RankThreeCircuitRows
import Levine.RankThreeMass26SignedRows
import Levine.MarkedCensusThree
import Levine.PhysicalRemainder

/-! Rank-three charts of mass at least 26 have only a full cut space
or one admissible normal. The unsigned prices, impossible vertex
configurations, and uniform prices of the remaining oriented layouts
cover these charts. -/
namespace Levine.RankThreeMass26Complete

open SpaceCensus PhysicalChartRanks
open private selectedThree remaining_three from Levine.MarkedCensusThree
open private lookupCost lookup_eq from Levine.RankFiveMass

def selected (k : ℕ) := RankThreeExteriorCharts.selected k || RankThreeCircuitCharts.selected k ||
  RankThreeMass26Signed.selected k

theorem checked (k : Fin (Archive.count 3)) (h : selected k.val = true) :
    Checked (Archive.basis 3 k.val) := by
  rcases Bool.or_eq_true_iff.mp h with early | signed
  · rcases Bool.or_eq_true_iff.mp early with exterior | circuit
    · exact RankThreeExteriorCharts.checked k exterior
    · exact RankThreeCircuitCharts.checked k circuit
  · exact RankThreeMass26Signed.checked k signed

private theorem prior (k : Fin (Archive.count 3)) :
    PhysicalRemainder.remaining 3 k.val = selectedThree k.val := by
  change (MarkedCensus.remaining 3 k.val && !false) = _
  simpa only [Bool.not_false, Bool.and_true] using remaining_three k

private def heavyTest (k : ℕ) :=
  !selectedThree k || decide (lookupCost (Archive.basis 3 k) 0 < 26) || selected k

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536

private theorem heavyRows : (List.range (Archive.count 3)).all heavyTest = true :=
  by kernel_check_true

theorem heavy (k : Fin (Archive.count 3)) (remaining : PhysicalRemainder.remaining 3 k.val = true)
    (weight : (26 : ℤ) ≤ mass (decode (Archive.basis 3 k.val))) : Checked (Archive.basis 3 k.val) := by
  apply checked k
  have survives := (prior k).symm.trans remaining
  have enough : 26 ≤ lookupCost (Archive.basis 3 k.val) 0 := by
    rw [lookup_eq, ← Packed.cost_value]
    rw [PhysicalLeaderMass.packed_mass (Archive.dims3 k.val (Nat.zero_le _) k.isLt)] at weight
    exact_mod_cast weight
  simpa only [heavyTest, survives, Bool.not_true, decide_eq_false (Nat.not_lt.mpr enough), Bool.false_or]
    using List.all_eq_true.mp heavyRows k.val (List.mem_range.mpr k.isLt)

private theorem compactCount :
    ((List.range (Archive.count 3)).filter (fun k => selectedThree k && !selected k)).length = 656 :=
  by decide +kernel

theorem remaining_count :
    ((List.range (Archive.count 3)).filter (fun k => PhysicalRemainder.remaining 3 k && !selected k)).length = 656 := by
  rw [← compactCount]
  exact congrArg List.length (List.filter_congr fun k hk => by
    rw [prior ⟨k, List.mem_range.mp hk⟩])

end Levine.RankThreeMass26Complete
