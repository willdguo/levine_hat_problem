import Levine.RankFiveDoubleMarkedData.Rows90.Part00
import Levine.RankFiveDoubleMarkedData.Rows90.Part01
import Levine.RankFiveDoubleMarkedData.Rows90.Part02
import Levine.RankFiveDoubleMarkedData.Rows90.Part03
import Levine.RankFiveDoubleMarkedData.Rows90.Part04
import Levine.RankFiveDoubleMarkedData.Rows90.Part05
import Levine.RankFiveDoubleMarkedData.Rows90.Part06
import Levine.RankFiveDoubleMarkedData.Rows90.Part07
import Levine.RankFiveDoubleMarkedData.Rows90.Part08
import Levine.RankFiveDoubleMarkedData.Rows90.Part09
import Levine.RankFiveDoubleMarkedData.Rows90.Part10
import Levine.RankFiveDoubleMarkedData.Rows90.Part11
import Levine.RankFiveDoubleMarkedData.Rows90.Part12
import Levine.RankFiveDoubleMarkedData.Rows90.Part13
import Levine.RankFiveDoubleMarkedData.Rows90.Part14

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem rows90 : Holds accept 1744 1962 := by
  rw [← cached_eq]
  exact (join (join (join p1744 (join p1779 p1790)) (join (join p1811 p1818) (join p1821 p1863))) (join (join (join p1866 p1877) (join p1886 p1890)) (join (join p1896 p1904) (join p1909 p1961))))

end Levine.RankFiveDoubleMarked
