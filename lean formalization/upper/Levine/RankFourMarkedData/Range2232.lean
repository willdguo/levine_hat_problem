import Levine.RankFourMarkedData.Range2232.Part00
import Levine.RankFourMarkedData.Range2232.Part01
import Levine.RankFourMarkedData.Range2232.Part02
import Levine.RankFourMarkedData.Range2232.Part03
import Levine.RankFourMarkedData.Range2232.Part04
import Levine.RankFourMarkedData.Range2232.Part05
import Levine.RankFourMarkedData.Range2232.Part06
import Levine.RankFourMarkedData.Range2232.Part07

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem markedFrom2232 : Holds test 2232 2976 :=
  (join (join (join markedFrom2232Part00 markedFrom2232Part01) (join markedFrom2232Part02 markedFrom2232Part03)) (join (join markedFrom2232Part04 markedFrom2232Part05) (join markedFrom2232Part06 markedFrom2232Part07)))

end Levine.RankFourMarked
