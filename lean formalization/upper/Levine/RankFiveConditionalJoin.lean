import Levine.OldMiddleRankFive
import Levine.RankFiveConditionalCoverage

namespace Levine.RankFiveConditionalCoverage
open SpaceCensus PhysicalChartRanks MiddleRankIndex
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem checked_of_remaining (new : Verified 5) (k : Fin (Archive.count 5))
    (keep : MarkedCensus.remaining 5 k.val = true)
    (rest : remaining new k.val = true → Checked (Archive.basis 5 k.val)) :
    Checked (Archive.basis 5 k.val) :=
  checked OldMiddleRankFive.index OldMiddleRankFive.index_bits new k keep rest
end Levine.RankFiveConditionalCoverage
