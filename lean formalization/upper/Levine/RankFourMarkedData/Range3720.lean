import Levine.RankFourMarkedData.Range3720.Part00
import Levine.RankFourMarkedData.Range3720.Part01
import Levine.RankFourMarkedData.Range3720.Part02
import Levine.RankFourMarkedData.Range3720.Part03
import Levine.RankFourMarkedData.Range3720.Part04
import Levine.RankFourMarkedData.Range3720.Part05
import Levine.RankFourMarkedData.Range3720.Part06
import Levine.RankFourMarkedData.Range3720.Part07

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem markedFrom3720 : Holds test 3720 4464 :=
  (join (join (join markedFrom3720Part00 markedFrom3720Part01) (join markedFrom3720Part02 markedFrom3720Part03)) (join (join markedFrom3720Part04 markedFrom3720Part05) (join markedFrom3720Part06 markedFrom3720Part07)))

end Levine.RankFourMarked
