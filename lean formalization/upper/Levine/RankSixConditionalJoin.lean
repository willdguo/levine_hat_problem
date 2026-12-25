import Levine.OldMiddleRankSix
import Levine.RankSixConditionalCoverage

namespace Levine.RankSixConditionalCoverage
open SpaceCensus PhysicalChartRanks MiddleRankIndex

theorem checked_of_remaining (new : Verified 6) (k : Fin (Archive.count 6))
    (keep : MarkedCensus.remaining 6 k.val = true)
    (rest : remaining new k.val = true → Checked (Archive.basis 6 k.val)) :
    Checked (Archive.basis 6 k.val) :=
  checked OldMiddleRankSix.index OldMiddleRankSix.index_bits new k keep rest

end Levine.RankSixConditionalCoverage
