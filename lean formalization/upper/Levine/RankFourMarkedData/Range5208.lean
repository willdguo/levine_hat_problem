import Levine.RankFourMarkedData.Range5208.Part00
import Levine.RankFourMarkedData.Range5208.Part01
import Levine.RankFourMarkedData.Range5208.Part02
import Levine.RankFourMarkedData.Range5208.Part03
import Levine.RankFourMarkedData.Range5208.Part04
import Levine.RankFourMarkedData.Range5208.Part05
import Levine.RankFourMarkedData.Range5208.Part06
import Levine.RankFourMarkedData.Range5208.Part07

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem markedFrom5208 : Holds test 5208 5952 :=
  (join (join (join markedFrom5208Part00 markedFrom5208Part01) (join markedFrom5208Part02 markedFrom5208Part03)) (join (join markedFrom5208Part04 markedFrom5208Part05) (join markedFrom5208Part06 markedFrom5208Part07)))

end Levine.RankFourMarked
