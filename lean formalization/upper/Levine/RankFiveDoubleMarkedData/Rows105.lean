import Levine.RankFiveDoubleMarkedData.Rows105.Part00
import Levine.RankFiveDoubleMarkedData.Rows105.Part01
import Levine.RankFiveDoubleMarkedData.Rows105.Part02
import Levine.RankFiveDoubleMarkedData.Rows105.Part03
import Levine.RankFiveDoubleMarkedData.Rows105.Part04
import Levine.RankFiveDoubleMarkedData.Rows105.Part05
import Levine.RankFiveDoubleMarkedData.Rows105.Part06
import Levine.RankFiveDoubleMarkedData.Rows105.Part07
import Levine.RankFiveDoubleMarkedData.Rows105.Part08
import Levine.RankFiveDoubleMarkedData.Rows105.Part09
import Levine.RankFiveDoubleMarkedData.Rows105.Part10
import Levine.RankFiveDoubleMarkedData.Rows105.Part11
import Levine.RankFiveDoubleMarkedData.Rows105.Part12
import Levine.RankFiveDoubleMarkedData.Rows105.Part13
import Levine.RankFiveDoubleMarkedData.Rows105.Part14

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem rows105 : Holds accept 1962 2439 := by
  rw [← cached_eq]
  exact (join (join (join p1962 (join p2000 p2005)) (join (join p2009 p2010) (join p2015 p2017))) (join (join (join p2038 p2081) (join p2228 p2261)) (join (join p2286 p2320) (join p2321 p2353))))

end Levine.RankFiveDoubleMarked
