import Levine.RankFourMarkedData.Range1488.Part00
import Levine.RankFourMarkedData.Range1488.Part01
import Levine.RankFourMarkedData.Range1488.Part02
import Levine.RankFourMarkedData.Range1488.Part03
import Levine.RankFourMarkedData.Range1488.Part04
import Levine.RankFourMarkedData.Range1488.Part05
import Levine.RankFourMarkedData.Range1488.Part06
import Levine.RankFourMarkedData.Range1488.Part07

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem markedFrom1488 : Holds test 1488 2232 :=
  (join (join (join markedFrom1488Part00 markedFrom1488Part01) (join markedFrom1488Part02 markedFrom1488Part03)) (join (join markedFrom1488Part04 markedFrom1488Part05) (join markedFrom1488Part06 markedFrom1488Part07)))

end Levine.RankFourMarked
