import Levine.RankFourDoubleMarkedData.Rows15.Part00
import Levine.RankFourDoubleMarkedData.Rows15.Part01
import Levine.RankFourDoubleMarkedData.Rows15.Part02
import Levine.RankFourDoubleMarkedData.Rows15.Part03
import Levine.RankFourDoubleMarkedData.Rows15.Part04

namespace Levine.RankFourDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem rows15 : Holds accept 1469 2503 :=
  (join (join rows15Shard0 rows15Shard1) (join rows15Shard2 (join rows15Shard3 rows15Shard4)))

end Levine.RankFourDoubleMarked
