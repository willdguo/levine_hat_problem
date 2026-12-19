import Levine.MarkedCensusThree
import Levine.MiddleRankIndex
import Levine.RankThreeLowCharts.Unsigned00
import Levine.RankThreeLowCharts.Unsigned01
import Levine.RankThreeLowCharts.Unsigned02
import Levine.RankThreeLowCharts.Unsigned03
import Levine.RankThreeLowCharts.Unsigned04
import Levine.RankThreeLowCharts.Unsigned05
import Levine.RankThreeLowCharts.Unsigned06
import Levine.RankThreeLowCharts.Unsigned07
import Levine.RankThreeLowCharts.Unsigned08
import Levine.RankThreeLowCharts.Unsigned09
import Levine.RankThreeLowCharts.Unsigned10
import Levine.RankThreeLowCharts.Unsigned11
import Levine.RankThreeLowCharts.Unsigned12
import Levine.RankThreeLowCharts.Unsigned13
import Levine.RankThreeLowCharts.Unsigned14
import Levine.RankThreeLowCharts.Unsigned15
import Levine.RankThreeLowCharts.Unsigned16
import Levine.RankThreeLowCharts.Unsigned17
import Levine.RankThreeLowCharts.Unsigned18
import Levine.RankThreeLowCharts.Unsigned19
import Levine.RankThreeExteriorRows.Block00
import Levine.RankThreeExteriorRows.Block01
import Levine.RankThreeExteriorRows.Block02
import Levine.RankThreeExteriorRows.Block03
import Levine.RankThreeExteriorRows.Block04
import Levine.RankThreeExteriorRows.Block05
import Levine.RankThreeExteriorRows.Block06
import Levine.RankThreeExteriorRows.Block07
import Levine.RankThreeExteriorRows.Block08
import Levine.RankThreeExteriorRows.Block09
import Levine.RankThreeExteriorRows.Block10
import Levine.RankThreeExteriorRows.Block11
import Levine.RankThreeExteriorRows.Block12
import Levine.RankThreeExteriorRows.Block13
import Levine.RankThreeExteriorRows.Block14
import Levine.RankThreeExteriorRows.Block15
import Levine.RankThreeExteriorRows.Block16
import Levine.RankThreeExteriorRows.Block17
import Levine.RankThreeExteriorRows.Block18
import Levine.RankThreeExteriorRows.Block19
import Levine.RankThreeExteriorRows.Block20
import Levine.RankThreeExteriorRows.Block21
import Levine.RankThreeExteriorRows.Block22
import Levine.RankThreeExteriorRows.Block23
import Levine.RankThreeExteriorRows.Block24
import Levine.RankThreeExteriorRows.Block25
import Levine.RankThreeCircuitRows.Block00
import Levine.RankThreeCircuitRows.Block01
import Levine.RankThreeCircuitRows.Block02
import Levine.RankThreeCircuitRows.Block03
import Levine.RankThreeCircuitRows.Block04
import Levine.RankThreeCircuitRows.Block05
import Levine.RankThreeCircuitRows.Block06
import Levine.RankThreeCircuitRows.Block07
import Levine.RankThreeCircuitRows.Block08
import Levine.RankThreeCircuitRows.Block09
import Levine.RankThreeCircuitRows.Block10
import Levine.RankThreeCircuitRows.Block11
import Levine.RankThreeCircuitRows.Block12
import Levine.RankThreeCircuitRows.Block13
import Levine.RankThreeCircuitRows.Block14
import Levine.RankThreeCircuitRows.Block15
import Levine.RankThreeCircuitRows.Block16
import Levine.RankThreeCircuitRows.Block17
import Levine.RankThreeCircuitRows.Block18
import Levine.RankThreeCircuitRows.Block19
import Levine.RankThreeCircuitRows.Block20
import Levine.RankThreeCircuitRows.Block21
import Levine.RankThreeCircuitRows.Block22
import Levine.RankThreeCircuitRows.Block23
import Levine.RankThreeCircuitRows.Block24
import Levine.RankThreeCircuitRows.Block25
import Levine.RankThreeMass26SignedRows.Block00
import Levine.RankThreeMass26SignedRows.Block01
import Levine.RankThreeMass26SignedRows.Block02
import Levine.RankThreeMass26SignedRows.Block03
import Levine.RankThreeMass26SignedRows.Block04
import Levine.RankThreeMass26SignedRows.Block05
import Levine.RankThreeMass26SignedRows.Block06

/-! The chart number comes from each verified record itself.
If the same number occurs in two collections it still contributes one bit. -/
namespace Levine.RankThreeVerified

open SpaceCensus PhysicalChartRanks MiddleRankIndex

private def collect {α : Type} (blocks : List (Array α)) (key : α → ℕ)
    (sound : ∀ x, key x < Archive.count 3 → Checked (Archive.basis 3 (key x))) :
    Verified 3 :=
  Verified.ofList (blocks.map fun block =>
    Verified.ofList (block.toList.map fun x =>
      if h : key x < Archive.count 3 then Verified.single (sound x h)
      else Verified.empty 3))

def index : Verified 3 := Verified.ofList [
  RankThreeLowCharts.verifiedUnsigned00,
  RankThreeLowCharts.verifiedUnsigned01,
  RankThreeLowCharts.verifiedUnsigned02,
  RankThreeLowCharts.verifiedUnsigned03,
  RankThreeLowCharts.verifiedUnsigned04,
  RankThreeLowCharts.verifiedUnsigned05,
  RankThreeLowCharts.verifiedUnsigned06,
  RankThreeLowCharts.verifiedUnsigned07,
  RankThreeLowCharts.verifiedUnsigned08,
  RankThreeLowCharts.verifiedUnsigned09,
  RankThreeLowCharts.verifiedUnsigned10,
  RankThreeLowCharts.verifiedUnsigned11,
  RankThreeLowCharts.verifiedUnsigned12,
  RankThreeLowCharts.verifiedUnsigned13,
  RankThreeLowCharts.verifiedUnsigned14,
  RankThreeLowCharts.verifiedUnsigned15,
  RankThreeLowCharts.verifiedUnsigned16,
  RankThreeLowCharts.verifiedUnsigned17,
  RankThreeLowCharts.verifiedUnsigned18,
  RankThreeLowCharts.verifiedUnsigned19,
  collect [RankThreeExteriorCharts.exteriorBlock0,
           RankThreeExteriorCharts.exteriorBlock1,
           RankThreeExteriorCharts.exteriorBlock2,
           RankThreeExteriorCharts.exteriorBlock3,
           RankThreeExteriorCharts.exteriorBlock4,
           RankThreeExteriorCharts.exteriorBlock5,
           RankThreeExteriorCharts.exteriorBlock6,
           RankThreeExteriorCharts.exteriorBlock7,
           RankThreeExteriorCharts.exteriorBlock8,
           RankThreeExteriorCharts.exteriorBlock9,
           RankThreeExteriorCharts.exteriorBlock10,
           RankThreeExteriorCharts.exteriorBlock11,
           RankThreeExteriorCharts.exteriorBlock12,
           RankThreeExteriorCharts.exteriorBlock13,
           RankThreeExteriorCharts.exteriorBlock14,
           RankThreeExteriorCharts.exteriorBlock15,
           RankThreeExteriorCharts.exteriorBlock16,
           RankThreeExteriorCharts.exteriorBlock17,
           RankThreeExteriorCharts.exteriorBlock18,
           RankThreeExteriorCharts.exteriorBlock19,
           RankThreeExteriorCharts.exteriorBlock20,
           RankThreeExteriorCharts.exteriorBlock21,
           RankThreeExteriorCharts.exteriorBlock22,
           RankThreeExteriorCharts.exteriorBlock23,
           RankThreeExteriorCharts.exteriorBlock24,
           RankThreeExteriorCharts.exteriorBlock25]
    (fun x => x.val.chart) (fun x h => x.val.checked h x.property),
  collect [RankThreeCircuitCharts.circuitBlock0,
           RankThreeCircuitCharts.circuitBlock1,
           RankThreeCircuitCharts.circuitBlock2,
           RankThreeCircuitCharts.circuitBlock3,
           RankThreeCircuitCharts.circuitBlock4,
           RankThreeCircuitCharts.circuitBlock5,
           RankThreeCircuitCharts.circuitBlock6,
           RankThreeCircuitCharts.circuitBlock7,
           RankThreeCircuitCharts.circuitBlock8,
           RankThreeCircuitCharts.circuitBlock9,
           RankThreeCircuitCharts.circuitBlock10,
           RankThreeCircuitCharts.circuitBlock11,
           RankThreeCircuitCharts.circuitBlock12,
           RankThreeCircuitCharts.circuitBlock13,
           RankThreeCircuitCharts.circuitBlock14,
           RankThreeCircuitCharts.circuitBlock15,
           RankThreeCircuitCharts.circuitBlock16,
           RankThreeCircuitCharts.circuitBlock17,
           RankThreeCircuitCharts.circuitBlock18,
           RankThreeCircuitCharts.circuitBlock19,
           RankThreeCircuitCharts.circuitBlock20,
           RankThreeCircuitCharts.circuitBlock21,
           RankThreeCircuitCharts.circuitBlock22,
           RankThreeCircuitCharts.circuitBlock23,
           RankThreeCircuitCharts.circuitBlock24,
           RankThreeCircuitCharts.circuitBlock25]
    (fun x => x.val.cube.val.chart) (fun x h => x.val.checked h x.property),
  collect [RankThreeMass26Signed.circuitBlock0,
           RankThreeMass26Signed.circuitBlock1,
           RankThreeMass26Signed.circuitBlock2,
           RankThreeMass26Signed.circuitBlock3,
           RankThreeMass26Signed.circuitBlock4,
           RankThreeMass26Signed.circuitBlock5,
           RankThreeMass26Signed.circuitBlock6]
    (fun x => x.val.cube.val.chart) (fun x h => RankThreeMass26Signed.checkedRow x h)]

open private applies selectedThree remaining_three from Levine.MarkedCensusThree
open private choices_in_order from Levine.RankThreeSingleCharts
open private packedChoices from Levine.RankThreeSingleMarks

private def survives (entry : ℕ × ℕ) :=
  applies entry && !index.bits.testBit entry.2

set_option maxRecDepth 65536
set_option maxHeartbeats 0
private theorem table_count :
    (packedChoices.toList.zipIdx.filter survives).length = 419 := by decide +kernel

/-- Count distinct surviving representatives using the zipped list so
each offset is read once. The equality with the census is pointwise. -/
theorem count :
    ((List.range (Archive.count 3)).filter (fun k =>
      MarkedCensus.remaining 3 k && !index.bits.testBit k)).length = 419 := by
  have paired : (List.range (Archive.count 3)).map (fun k => (RankThreeMasks.choice k, k)) =
      packedChoices.toList.zipIdx := by
    rw [← choices_in_order]
    apply List.ext_getElem
    · simp
    · intro k _ _
      simp only [List.getElem_map, List.getElem_range, List.getElem_zipIdx, Nat.zero_add]
  have reduced := congrArg (fun xs : List (ℕ × ℕ) => (xs.filter survives).length) paired
  change ((List.range (Archive.count 3)).map (fun k => (RankThreeMasks.choice k, k)) |>.filter survives).length =
    (packedChoices.toList.zipIdx.filter survives).length at reduced
  rw [table_count, List.filter_map, List.length_map] at reduced
  refine Eq.trans (congrArg List.length (List.filter_congr ?_)) reduced
  intro k hk
  have h : MarkedCensus.remaining 3 k = selectedThree k :=
    remaining_three ⟨k, List.mem_range.mp hk⟩
  simp only [Function.comp_apply, survives, applies, h, selectedThree]

end Levine.RankThreeVerified
