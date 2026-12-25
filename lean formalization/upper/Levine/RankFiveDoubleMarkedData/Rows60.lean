import Levine.RankFiveDoubleMarkedData.Rows60.Part00
import Levine.RankFiveDoubleMarkedData.Rows60.Part01
import Levine.RankFiveDoubleMarkedData.Rows60.Part02
import Levine.RankFiveDoubleMarkedData.Rows60.Part03
import Levine.RankFiveDoubleMarkedData.Rows60.Part04
import Levine.RankFiveDoubleMarkedData.Rows60.Part05
import Levine.RankFiveDoubleMarkedData.Rows60.Part06
import Levine.RankFiveDoubleMarkedData.Rows60.Part07
import Levine.RankFiveDoubleMarkedData.Rows60.Part08
import Levine.RankFiveDoubleMarkedData.Rows60.Part09
import Levine.RankFiveDoubleMarkedData.Rows60.Part10
import Levine.RankFiveDoubleMarkedData.Rows60.Part11
import Levine.RankFiveDoubleMarkedData.Rows60.Part12
import Levine.RankFiveDoubleMarkedData.Rows60.Part13
import Levine.RankFiveDoubleMarkedData.Rows60.Part14

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem rows60 : Holds accept 1303 1508 := by
  rw [← cached_eq]
  exact (join (join (join p1303 (join p1319 p1340)) (join (join p1353 p1355) (join p1362 p1363))) (join (join (join p1365 p1366) (join p1374 p1385)) (join (join p1459 p1501) (join p1502 p1503))))

end Levine.RankFiveDoubleMarked
