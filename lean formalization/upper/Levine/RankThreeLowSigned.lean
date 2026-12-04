import Levine.RankThreeLowMoveChecks
import Levine.RankThreeLowPriceChecks
import Levine.RankThreeLowAssembly

namespace Levine.RankThreeLowSigned
open Anchor CutSpace FiniteGame

theorem listed (k id : ℕ) {n : ℕ} {i j : Point → Fin n}
    (p : LowStarChart.Pattern i j (stars k id))
    (f : Word n → Four →ₗ[Bit] Bit) (high : GraphRelabel.High i j f) : VisibleCensus.Listed i j :=
  listed_of_checks RankThreeLowData.allRows RankThreeLowModel.allRows k id p f high

end Levine.RankThreeLowSigned
