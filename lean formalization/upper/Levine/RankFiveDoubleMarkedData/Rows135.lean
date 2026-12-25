import Levine.RankFiveDoubleMarkedData.Rows135.Part00
import Levine.RankFiveDoubleMarkedData.Rows135.Part01
import Levine.RankFiveDoubleMarkedData.Rows135.Part02
import Levine.RankFiveDoubleMarkedData.Rows135.Part03
import Levine.RankFiveDoubleMarkedData.Rows135.Part04
import Levine.RankFiveDoubleMarkedData.Rows135.Part05
import Levine.RankFiveDoubleMarkedData.Rows135.Part06
import Levine.RankFiveDoubleMarkedData.Rows135.Part07
import Levine.RankFiveDoubleMarkedData.Rows135.Part08
import Levine.RankFiveDoubleMarkedData.Rows135.Part09
import Levine.RankFiveDoubleMarkedData.Rows135.Part10
import Levine.RankFiveDoubleMarkedData.Rows135.Part11
import Levine.RankFiveDoubleMarkedData.Rows135.Part12
import Levine.RankFiveDoubleMarkedData.Rows135.Part13
import Levine.RankFiveDoubleMarkedData.Rows135.Part14

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem rows135 : Holds accept 2742 2979 := by
  rw [← shared_eq]
  exact (join (join (join p2742 (join p2747 p2749)) (join (join p2750 p2771) (join p2813 p2814))) (join (join (join p2815 p2821) (join p2829 p2830)) (join (join p2903 p2904) (join p2905 p2909))))

end Levine.RankFiveDoubleMarked
