import Levine.RankFourDoubleMarkedData.Rows60.Part00
import Levine.RankFourDoubleMarkedData.Rows60.Part01

namespace Levine.RankFourDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem rows60 : Holds accept 5117 5952 :=
  (join rows60Shard0 rows60Shard1)

end Levine.RankFourDoubleMarked
