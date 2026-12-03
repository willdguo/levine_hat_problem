import Levine.ExteriorCensusCountCore
import Levine.RankFourHyperplanePricesComplete
import Levine.RankFourHyperplaneLinearPricesComplete

namespace Levine.ExteriorCensus

open SpaceCensus

theorem four_count_le : ((List.range (Archive.count 4)).filter (remaining 4)).length ≤ 3091 :=
  four_count_le_of_tables ⟨RankFourHyperplanePrices.tested, RankFourHyperplaneLinearPrices.tested⟩

end Levine.ExteriorCensus
