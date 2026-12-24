import Levine.RankFourDoubleMarkedData.Rows30.Part00
import Levine.RankFourDoubleMarkedData.Rows30.Part01
import Levine.RankFourDoubleMarkedData.Rows30.Part02
import Levine.RankFourDoubleMarkedData.Rows30.Part03
import Levine.RankFourDoubleMarkedData.Rows30.Part04

namespace Levine.RankFourDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem rows30 : Holds accept 2503 3466 :=
  (join (join rows30Shard0 rows30Shard1) (join rows30Shard2 (join rows30Shard3 rows30Shard4)))

end Levine.RankFourDoubleMarked
