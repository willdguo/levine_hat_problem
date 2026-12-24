import Levine.RankFourMarkedData.Range4464.Part00
import Levine.RankFourMarkedData.Range4464.Part01
import Levine.RankFourMarkedData.Range4464.Part02
import Levine.RankFourMarkedData.Range4464.Part03
import Levine.RankFourMarkedData.Range4464.Part04
import Levine.RankFourMarkedData.Range4464.Part05
import Levine.RankFourMarkedData.Range4464.Part06
import Levine.RankFourMarkedData.Range4464.Part07

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem markedFrom4464 : Holds test 4464 5208 :=
  (join (join (join markedFrom4464Part00 markedFrom4464Part01) (join markedFrom4464Part02 markedFrom4464Part03)) (join (join markedFrom4464Part04 markedFrom4464Part05) (join markedFrom4464Part06 markedFrom4464Part07)))

end Levine.RankFourMarked
