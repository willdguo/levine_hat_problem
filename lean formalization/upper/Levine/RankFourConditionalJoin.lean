import Levine.OldMiddleRankFour
import Levine.RankFourConditionalCoverage

namespace Levine.RankFourConditionalCoverage
open SpaceCensus PhysicalChartRanks MiddleRankIndex
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem checked_of_remaining (new : Verified 4) (k : Fin (Archive.count 4))
    (keep : MarkedCensus.remaining 4 k.val = true)
    (rest : remaining new k.val = true → Checked (Archive.basis 4 k.val)) :
    Checked (Archive.basis 4 k.val) :=
  checked OldMiddleRankFour.index OldMiddleRankFour.index_bits new k keep rest
end Levine.RankFourConditionalCoverage
