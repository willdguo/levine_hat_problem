import Levine.RankFiveDoubleMarkedData.Rows165.Part00
import Levine.RankFiveDoubleMarkedData.Rows165.Part01
import Levine.RankFiveDoubleMarkedData.Rows165.Part02
import Levine.RankFiveDoubleMarkedData.Rows165.Part03
import Levine.RankFiveDoubleMarkedData.Rows165.Part04
import Levine.RankFiveDoubleMarkedData.Rows165.Part05
import Levine.RankFiveDoubleMarkedData.Rows165.Part06
import Levine.RankFiveDoubleMarkedData.Rows165.Part07
import Levine.RankFiveDoubleMarkedData.Rows165.Part08
import Levine.RankFiveDoubleMarkedData.Rows165.Part09
import Levine.RankFiveDoubleMarkedData.Rows165.Part10
import Levine.RankFiveDoubleMarkedData.Rows165.Part11
import Levine.RankFiveDoubleMarkedData.Rows165.Part12
import Levine.RankFiveDoubleMarkedData.Rows165.Part13
import Levine.RankFiveDoubleMarkedData.Rows165.Part14

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem rows165 : Holds accept 3462 3821 := by
  rw [← shared_eq]
  exact (join (join (join p3462 (join p3493 p3529)) (join (join p3531 p3533) (join p3574 p3587))) (join (join (join p3595 p3666) (join p3733 p3736)) (join (join p3738 p3763) (join p3795 p3808))))

end Levine.RankFiveDoubleMarked
