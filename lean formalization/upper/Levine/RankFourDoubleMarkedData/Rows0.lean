import Levine.RankFourDoubleMarkedData.Rows0.Part00
import Levine.RankFourDoubleMarkedData.Rows0.Part01
import Levine.RankFourDoubleMarkedData.Rows0.Part02
import Levine.RankFourDoubleMarkedData.Rows0.Part03
import Levine.RankFourDoubleMarkedData.Rows0.Part04

namespace Levine.RankFourDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem rows0 : Holds accept 0 1469 :=
  (join (join rows0Shard0 rows0Shard1) (join rows0Shard2 (join rows0Shard3 rows0Shard4)))

end Levine.RankFourDoubleMarked
