import Levine.RankFourDoubleMarkedData.Rows45.Part00
import Levine.RankFourDoubleMarkedData.Rows45.Part01
import Levine.RankFourDoubleMarkedData.Rows45.Part02
import Levine.RankFourDoubleMarkedData.Rows45.Part03
import Levine.RankFourDoubleMarkedData.Rows45.Part04

namespace Levine.RankFourDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem rows45 : Holds accept 3466 5117 :=
  (join (join rows45Shard0 rows45Shard1) (join rows45Shard2 (join rows45Shard3 rows45Shard4)))

end Levine.RankFourDoubleMarked
