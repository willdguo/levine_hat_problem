import Levine.RankFourMarkedData.Range0.Part00
import Levine.RankFourMarkedData.Range0.Part01
import Levine.RankFourMarkedData.Range0.Part02
import Levine.RankFourMarkedData.Range0.Part03
import Levine.RankFourMarkedData.Range0.Part04
import Levine.RankFourMarkedData.Range0.Part05
import Levine.RankFourMarkedData.Range0.Part06
import Levine.RankFourMarkedData.Range0.Part07

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem markedFrom0 : Holds test 0 744 :=
  (join (join (join markedFrom0Part00 markedFrom0Part01) (join markedFrom0Part02 markedFrom0Part03)) (join (join markedFrom0Part04 markedFrom0Part05) (join markedFrom0Part06 markedFrom0Part07)))

end Levine.RankFourMarked
