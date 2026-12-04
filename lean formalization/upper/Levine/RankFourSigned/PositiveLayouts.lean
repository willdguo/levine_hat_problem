import Levine.PhysicalWideMoves
import Levine.RankFourSigned.Terminals00
import Levine.RankFourSigned.Terminals01
import Levine.RankFourSigned.Terminals02
import Levine.RankFourSigned.Terminals03
import Levine.RankFourSigned.Terminals04
import Levine.RankFourSigned.Terminals05
import Levine.RankFourSigned.Terminals06
import Levine.RankFourSigned.Terminals07
import Levine.RankFourSigned.Terminals08
import Levine.RankFourSigned.Terminals09
import Levine.RankFourSigned.Terminals10
import Levine.RankFourSigned.Terminals11
import Levine.RankFourSigned.Terminals12
import Levine.RankFourSigned.Terminals13
import Levine.RankFourSigned.Terminals14
import Levine.RankFourSigned.Terminals15
import Levine.RankFourSigned.Terminals16
import Levine.RankFourSigned.Terminals17
import Levine.RankFourSigned.Terminals18
import Levine.RankFourSigned.Terminals19
import Levine.RankFourSigned.Terminals20

namespace Levine.RankFourSigned
open Anchor CutSpace FiniteGame GraphRelabel GraphRankOne SignedStarTerminal
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768
set_option Elab.async false

private def terminalTable : Array (Certificate bank prices) := #[
  terminal166, terminal167, terminal168, terminal169, terminal170, terminal171, terminal172, terminal173,
  terminal174, terminal175, terminal176, terminal177, terminal178, terminal179, terminal180, terminal181,
  terminal182, terminal183, terminal184, terminal185, terminal186, terminal187, terminal188, terminal189,
  terminal190, terminal191, terminal192, terminal193, terminal194, terminal195, terminal196, terminal197,
  terminal198, terminal199, terminal200, terminal201, terminal202, terminal203, terminal204, terminal205,
  terminal206, terminal206, terminal208, terminal209, terminal210, terminal211, terminal212, terminal213,
  terminal214, terminal215, terminal216, terminal217, terminal218, terminal219, terminal220, terminal221,
  terminal222, terminal223, terminal224, terminal225, terminal226, terminal227, terminal228, terminal229,
  terminal230, terminal231, terminal232, terminal233, terminal234, terminal235, terminal236, terminal237,
  terminal238, terminal239, terminal240, terminal241, terminal242, terminal243, terminal244, terminal245,
  terminal246, terminal247, terminal248, terminal249, terminal250, terminal251, terminal252, terminal253,
  terminal254, terminal255, terminal256, terminal257, terminal258, terminal259, terminal260, terminal261,
  terminal262, terminal263, terminal264, terminal265, terminal266, terminal267, terminal268, terminal269,
  terminal270, terminal271, terminal272, terminal273, terminal274, terminal275, terminal276, terminal277,
  terminal278, terminal279, terminal280, terminal281, terminal282, terminal283, terminal284, terminal284,
  terminal286, terminal287, terminal288, terminal289, terminal290, terminal291, terminal292, terminal293,
  terminal294, terminal295, terminal296, terminal297, terminal298, terminal299, terminal300, terminal300,
  terminal302, terminal303, terminal304, terminal305, terminal306, terminal307, terminal308, terminal309,
  terminal310, terminal311, terminal312, terminal313, terminal314, terminal315, terminal316, terminal317,
  terminal318, terminal319, terminal320, terminal321, terminal322, terminal323, terminal324, terminal325,
  terminal326, terminal327, terminal328, terminal329, terminal330, terminal331, terminal332, terminal333]

def canonical (i : ℕ) := (terminalTable[i - 166]?).getD terminal166

private def orbitTest (q : ℕ) : Bool :=
  let r := 1193 + q
  let k := RawPhysical.targetIndex r
  let m := RawPhysical.move r
  decide (166 ≤ k ∧ k < 334) && decide (RawPhysical.source r).stars.Nodup &&
    PhysicalWideMoves.test m.turns 4 m.hats (RawPhysical.source r).stars (canonical k).val.row.stars

private theorem orbit0 : SpaceCensus.CensusTable.Holds orbitTest 0 16 := by
  apply SpaceCensus.CensusTable.tile (n := 16)
  kernel_check_true

private theorem orbit16 : SpaceCensus.CensusTable.Holds orbitTest 16 32 := by
  apply SpaceCensus.CensusTable.tile (n := 16)
  kernel_check_true

private theorem orbit32 : SpaceCensus.CensusTable.Holds orbitTest 32 48 := by
  apply SpaceCensus.CensusTable.tile (n := 16)
  kernel_check_true

private theorem orbit48 : SpaceCensus.CensusTable.Holds orbitTest 48 64 := by
  apply SpaceCensus.CensusTable.tile (n := 16)
  kernel_check_true

private theorem orbit64 : SpaceCensus.CensusTable.Holds orbitTest 64 80 := by
  apply SpaceCensus.CensusTable.tile (n := 16)
  kernel_check_true

private theorem orbit80 : SpaceCensus.CensusTable.Holds orbitTest 80 96 := by
  apply SpaceCensus.CensusTable.tile (n := 16)
  kernel_check_true

private theorem orbit96 : SpaceCensus.CensusTable.Holds orbitTest 96 112 := by
  apply SpaceCensus.CensusTable.tile (n := 16)
  kernel_check_true

private theorem orbit112 : SpaceCensus.CensusTable.Holds orbitTest 112 128 := by
  apply SpaceCensus.CensusTable.tile (n := 16)
  kernel_check_true

private theorem orbit128 : SpaceCensus.CensusTable.Holds orbitTest 128 144 := by
  apply SpaceCensus.CensusTable.tile (n := 16)
  kernel_check_true

private theorem orbit144 : SpaceCensus.CensusTable.Holds orbitTest 144 160 := by
  apply SpaceCensus.CensusTable.tile (n := 16)
  kernel_check_true

private theorem orbit160 : SpaceCensus.CensusTable.Holds orbitTest 160 176 := by
  apply SpaceCensus.CensusTable.tile (n := 16)
  kernel_check_true

private theorem orbit176 : SpaceCensus.CensusTable.Holds orbitTest 176 192 := by
  apply SpaceCensus.CensusTable.tile (n := 16)
  kernel_check_true

private theorem orbit192 : SpaceCensus.CensusTable.Holds orbitTest 192 208 := by
  apply SpaceCensus.CensusTable.tile (n := 16)
  kernel_check_true

private theorem orbit208 : SpaceCensus.CensusTable.Holds orbitTest 208 224 := by
  apply SpaceCensus.CensusTable.tile (n := 16)
  kernel_check_true

private theorem orbit224 : SpaceCensus.CensusTable.Holds orbitTest 224 240 := by
  apply SpaceCensus.CensusTable.tile (n := 16)
  kernel_check_true

private theorem orbit240 : SpaceCensus.CensusTable.Holds orbitTest 240 256 := by
  apply SpaceCensus.CensusTable.tile (n := 16)
  kernel_check_true

private theorem orbit256 : SpaceCensus.CensusTable.Holds orbitTest 256 272 := by
  apply SpaceCensus.CensusTable.tile (n := 16)
  kernel_check_true

private theorem orbit272 : SpaceCensus.CensusTable.Holds orbitTest 272 273 := by
  apply SpaceCensus.CensusTable.tile (n := 1)
  kernel_check_true

private theorem orbits : SpaceCensus.CensusTable.Holds orbitTest 0 273 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join orbit0 orbit16) (SpaceCensus.CensusTable.join orbit32 orbit48)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join orbit64 orbit80) (SpaceCensus.CensusTable.join orbit96 (SpaceCensus.CensusTable.join orbit112 orbit128)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join orbit144 orbit160) (SpaceCensus.CensusTable.join orbit176 orbit192)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join orbit208 orbit224) (SpaceCensus.CensusTable.join orbit240 (SpaceCensus.CensusTable.join orbit256 orbit272)))))

/-- Every orientation of any physical graph carrying one of the 266 raw
unsigned layouts from rank-four records 1193 through 1465 is covered. -/
theorem listed (q : Fin 273) {n : ℕ} {i j : Point → Fin n} {s : List ℕ}
    (pattern : LowStarChart.Pattern i j s)
    (contains : ∀ t ∈ (RawPhysical.source (1193 + q.val)).stars, t ∈ s)
    (f : Word n → Four →ₗ[Bit] Bit) (high : High i j f) : VisibleCensus.Listed i j := by
  obtain ⟨previous, moved⟩ := Bool.and_eq_true_iff.mp (orbits q.val (Nat.zero_le _) q.isLt)
  have distinct := of_decide_eq_true (Bool.and_eq_true_iff.mp previous).2
  exact SignedStarTerminal.listed_of_members (canonical (RawPhysical.targetIndex (1193 + q.val)))
    distinct (PhysicalWideMoves.transport moved) pattern contains f high

end Levine.RankFourSigned
