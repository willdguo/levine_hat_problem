import Levine.RankFiveDoubleMarkedData.Rows75.Part00
import Levine.RankFiveDoubleMarkedData.Rows75.Part01
import Levine.RankFiveDoubleMarkedData.Rows75.Part02
import Levine.RankFiveDoubleMarkedData.Rows75.Part03
import Levine.RankFiveDoubleMarkedData.Rows75.Part04
import Levine.RankFiveDoubleMarkedData.Rows75.Part05
import Levine.RankFiveDoubleMarkedData.Rows75.Part06
import Levine.RankFiveDoubleMarkedData.Rows75.Part07
import Levine.RankFiveDoubleMarkedData.Rows75.Part08
import Levine.RankFiveDoubleMarkedData.Rows75.Part09
import Levine.RankFiveDoubleMarkedData.Rows75.Part10
import Levine.RankFiveDoubleMarkedData.Rows75.Part11
import Levine.RankFiveDoubleMarkedData.Rows75.Part12
import Levine.RankFiveDoubleMarkedData.Rows75.Part13
import Levine.RankFiveDoubleMarkedData.Rows75.Part14

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem rows75 : Holds accept 1508 1744 := by
  rw [← cached_eq]
  exact (join (join (join p1508 (join p1513 p1522)) (join (join p1524 p1561) (join p1566 p1567))) (join (join (join p1631 p1663) (join p1681 p1689)) (join (join p1725 p1731) (join p1733 p1736))))

end Levine.RankFiveDoubleMarked
