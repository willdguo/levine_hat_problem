import Levine.PhysicalWideMoves
import Levine.RankFiveSigned.Terminals00
import Levine.RankFiveSigned.Terminals01
import Levine.RankFiveSigned.Terminals02
import Levine.RankFiveSigned.Terminals03
import Levine.RankFiveSigned.Terminals04
import Levine.RankFiveSigned.Terminals05
import Levine.RankFiveSigned.Terminals06
import Levine.RankFiveSigned.Terminals07
import Levine.RankFiveSigned.Terminals08
import Levine.RankFiveSigned.Terminals09
import Levine.RankFiveSigned.Terminals10
import Levine.RankFiveSigned.Terminals11
import Levine.RankFiveSigned.Terminals12
import Levine.RankFiveSigned.Terminals13
import Levine.RankFiveSigned.Terminals14
import Levine.RankFiveSigned.Terminals15
import Levine.RankFiveSigned.Terminals16
import Levine.RankFiveSigned.Terminals17

namespace Levine.RankFiveSigned

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768

open Anchor CutSpace FiniteGame GraphRankOne

private def layouts : Array (SignedStarTerminal.Certificate bank prices) := #[diagram0, diagram1, diagram2, diagram3, diagram4, diagram5, diagram6, diagram7, diagram7, diagram8, diagram9, diagram10, diagram11, diagram12, diagram13, diagram14, diagram15, diagram16, diagram17, diagram18, diagram19, diagram20, diagram21, diagram22, diagram23, diagram24, diagram25, diagram26, diagram27, diagram28, diagram29, diagram30, diagram31, diagram32, diagram33, diagram34, diagram35, diagram36, diagram37, diagram38, diagram39, diagram40, diagram41, diagram42, diagram43, diagram44, diagram45, diagram46, diagram47, diagram48, diagram49, diagram50, diagram51, diagram52, diagram53, diagram54, diagram55, diagram56, diagram57, diagram58, diagram59, diagram60, diagram61, diagram62, diagram63, diagram64, diagram65, diagram66, diagram67, diagram68, diagram69, diagram70, diagram71, diagram72, diagram73, diagram74, diagram75, diagram76, diagram77, diagram78, diagram79, diagram80, diagram81, diagram82, diagram83, diagram84, diagram85, diagram86, diagram87, diagram88, diagram88, diagram89, diagram90, diagram91, diagram92, diagram93, diagram94, diagram95, diagram96, diagram97, diagram98, diagram99, diagram100, diagram101, diagram102, diagram103, diagram104, diagram105, diagram106]

private def canonical (r : ℕ) := layouts[RawPhysical.targetIndex r - 334]?.getD diagram0

private def checkedMove (q : ℕ) : Bool :=
  let r := 1466 + q
  let m := RawPhysical.move r
  decide (RawPhysical.source r).stars.Nodup &&
    PhysicalWideMoves.test m.turns 4 m.hats (RawPhysical.source r).stars (canonical r).val.row.stars

private theorem moves0 : SpaceCensus.CensusTable.Holds checkedMove 0 32 := by
  apply SpaceCensus.CensusTable.tile (n := 32)
  kernel_check_true

private theorem moves32 : SpaceCensus.CensusTable.Holds checkedMove 32 64 := by
  apply SpaceCensus.CensusTable.tile (n := 32)
  kernel_check_true

private theorem moves64 : SpaceCensus.CensusTable.Holds checkedMove 64 96 := by
  apply SpaceCensus.CensusTable.tile (n := 32)
  kernel_check_true

private theorem moves96 : SpaceCensus.CensusTable.Holds checkedMove 96 128 := by
  apply SpaceCensus.CensusTable.tile (n := 32)
  kernel_check_true

private theorem moves128 : SpaceCensus.CensusTable.Holds checkedMove 128 160 := by
  apply SpaceCensus.CensusTable.tile (n := 32)
  kernel_check_true

private theorem moves160 : SpaceCensus.CensusTable.Holds checkedMove 160 192 := by
  apply SpaceCensus.CensusTable.tile (n := 32)
  kernel_check_true

private theorem moves192 : SpaceCensus.CensusTable.Holds checkedMove 192 219 := by
  apply SpaceCensus.CensusTable.tile (n := 27)
  kernel_check_true

private theorem allMoves : SpaceCensus.CensusTable.Holds checkedMove 0 219 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join moves0 (SpaceCensus.CensusTable.join moves32 moves64)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join moves96 moves128) (SpaceCensus.CensusTable.join moves160 moves192)))

/-- For each native rank-five record the star placement suffices to classify
every orientation. The selector may still depend on all its ambient hats. -/
theorem listed (q : Fin 219) {n : ℕ} {i j : Point → Fin n} {s : List ℕ}
    (pattern : LowStarChart.Pattern i j s)
    (includes : ∀ v ∈ (RawPhysical.source (1466 + q.val)).stars, v ∈ s)
    (f : Word n → Four →ₗ[Bit] Bit) (high : GraphRelabel.High i j f) :
    VisibleCensus.Listed i j := by
  let r := 1466 + q.val
  let raw := (RawPhysical.source r).stars
  obtain ⟨distinct, moved⟩ := Bool.and_eq_true_iff.mp (allMoves q.val (Nat.zero_le _) q.isLt)
  have nodup : raw.Nodup := of_decide_eq_true distinct
  exact SignedStarTerminal.listed_of_members (canonical r) nodup (PhysicalWideMoves.transport moved)
    pattern includes f high

end Levine.RankFiveSigned
