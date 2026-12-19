import Levine.RankFourMarkedData.Range0
import Levine.RankFourMarkedData.Range744
import Levine.RankFourMarkedData.Range1488
import Levine.RankFourMarkedData.Range2232
import Levine.RankFourMarkedData.Range2976
import Levine.RankFourMarkedData.Range3720
import Levine.RankFourMarkedData.Range4464
import Levine.RankFourMarkedData.Range5208

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable

theorem markedAll : Holds test 0 (Archive.count 4) :=
  join (join (join markedFrom0 markedFrom744) (join markedFrom1488 markedFrom2232))
    (join (join markedFrom2976 markedFrom3720) (join markedFrom4464 markedFrom5208))

end Levine.RankFourMarked
