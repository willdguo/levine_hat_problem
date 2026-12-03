import Levine.ExteriorCensusCountCore
import Levine.RankThreeHyperplanePricesComplete
import Levine.RankThreeHyperplaneLinearPricesComplete

namespace Levine.ExteriorCensus

open SpaceCensus

theorem three_count : ((List.range (Archive.count 3)).filter (remaining 3)).length = 911 :=
  three_count_of_tables ⟨RankThreeHyperplanePrices.tested, RankThreeHyperplaneLinearPrices.tested⟩

end Levine.ExteriorCensus
