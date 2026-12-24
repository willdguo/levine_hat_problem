import Levine.RankFourMarkedData.Range744.Part00
import Levine.RankFourMarkedData.Range744.Part01
import Levine.RankFourMarkedData.Range744.Part02
import Levine.RankFourMarkedData.Range744.Part03
import Levine.RankFourMarkedData.Range744.Part04
import Levine.RankFourMarkedData.Range744.Part05
import Levine.RankFourMarkedData.Range744.Part06
import Levine.RankFourMarkedData.Range744.Part07

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem markedFrom744 : Holds test 744 1488 :=
  (join (join (join markedFrom744Part00 markedFrom744Part01) (join markedFrom744Part02 markedFrom744Part03)) (join (join markedFrom744Part04 markedFrom744Part05) (join markedFrom744Part06 markedFrom744Part07)))

end Levine.RankFourMarked
