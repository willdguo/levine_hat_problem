import Levine.RankFiveDoubleMarkedData.Rows180.Part00
import Levine.RankFiveDoubleMarkedData.Rows180.Part01
import Levine.RankFiveDoubleMarkedData.Rows180.Part02
import Levine.RankFiveDoubleMarkedData.Rows180.Part03
import Levine.RankFiveDoubleMarkedData.Rows180.Part04
import Levine.RankFiveDoubleMarkedData.Rows180.Part05
import Levine.RankFiveDoubleMarkedData.Rows180.Part06
import Levine.RankFiveDoubleMarkedData.Rows180.Part07
import Levine.RankFiveDoubleMarkedData.Rows180.Part08
import Levine.RankFiveDoubleMarkedData.Rows180.Part09
import Levine.RankFiveDoubleMarkedData.Rows180.Part10
import Levine.RankFiveDoubleMarkedData.Rows180.Part11

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem rows180 : Holds accept 3821 4349 := by
  rw [← shared_eq]
  exact (join (join (join p3821 (join p3840 p3858)) (join p3864 (join p3866 p3871))) (join (join p3883 (join p3966 p3980)) (join p4003 (join p4020 p4042))))

end Levine.RankFiveDoubleMarked
