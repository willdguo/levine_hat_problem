import Levine.RankThreeLowUniversal
import Levine.RankThreeLowModel
import Levine.RankThreeLowCapChecks

namespace Levine.RankThreeLowSigned
open Anchor CutSpace FiniteGame QuotientBridge

theorem listed_of_checks
    (moves : SpaceCensus.CensusTable.Holds RankThreeLowData.moveTest 0 116067)
    (targets : SpaceCensus.CensusTable.Holds RankThreeLowModel.test 0 50489)
    (k id : ℕ) {n : ℕ} {i j : Point → Fin n}
    (p : LowStarChart.Pattern i j (stars k id))
    (f : Word n → Four →ₗ[Bit] Bit) (high : GraphRelabel.High i j f) : VisibleCensus.Listed i j :=
  listed_of_profile RankThreeLowProfiles.profile
    (fun c hc => RankThreeLowModel.allCaps c (Nat.zero_le _) hc) moves targets k id p f high

end Levine.RankThreeLowSigned
