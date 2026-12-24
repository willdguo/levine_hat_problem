import Levine.RankThreeConditionalCoverage
import Levine.RankThreePublishedIndex

namespace Levine.RankThreeConditionalCoverage
open SpaceCensus PhysicalChartRanks

/-- The previously published proof index has now been independently replayed
and attached to the separately verified post-publication coverage theorem. -/
theorem complete (k : Fin (Archive.count 3))
    (keep : MarkedCensus.remaining 3 k.val = true) : Checked (Archive.basis 3 k.val) :=
  checked RankThreePublishedIndex.index RankThreePublishedIndex.bits_eq k keep

end Levine.RankThreeConditionalCoverage
