import Levine.RankFourMarkedData.Range2976.Part00
import Levine.RankFourMarkedData.Range2976.Part01
import Levine.RankFourMarkedData.Range2976.Part02
import Levine.RankFourMarkedData.Range2976.Part03
import Levine.RankFourMarkedData.Range2976.Part04
import Levine.RankFourMarkedData.Range2976.Part05
import Levine.RankFourMarkedData.Range2976.Part06
import Levine.RankFourMarkedData.Range2976.Part07

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem markedFrom2976 : Holds test 2976 3720 :=
  (join (join (join markedFrom2976Part00 markedFrom2976Part01) (join markedFrom2976Part02 markedFrom2976Part03)) (join (join markedFrom2976Part04 markedFrom2976Part05) (join markedFrom2976Part06 markedFrom2976Part07)))

end Levine.RankFourMarked
