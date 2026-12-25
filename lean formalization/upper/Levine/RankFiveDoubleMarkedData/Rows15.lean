import Levine.RankFiveDoubleMarkedData.Rows15.Part00
import Levine.RankFiveDoubleMarkedData.Rows15.Part01
import Levine.RankFiveDoubleMarkedData.Rows15.Part02
import Levine.RankFiveDoubleMarkedData.Rows15.Part03
import Levine.RankFiveDoubleMarkedData.Rows15.Part04
import Levine.RankFiveDoubleMarkedData.Rows15.Part05
import Levine.RankFiveDoubleMarkedData.Rows15.Part06
import Levine.RankFiveDoubleMarkedData.Rows15.Part07
import Levine.RankFiveDoubleMarkedData.Rows15.Part08
import Levine.RankFiveDoubleMarkedData.Rows15.Part09
import Levine.RankFiveDoubleMarkedData.Rows15.Part10
import Levine.RankFiveDoubleMarkedData.Rows15.Part11
import Levine.RankFiveDoubleMarkedData.Rows15.Part12
import Levine.RankFiveDoubleMarkedData.Rows15.Part13
import Levine.RankFiveDoubleMarkedData.Rows15.Part14

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem rows15 : Holds accept 297 579 :=
  (join (join (join p297 (join p308 p337)) (join (join p358 p368) (join p369 p442))) (join (join (join p471 p508) (join p516 p523)) (join (join p525 p526) (join p528 p566))))

end Levine.RankFiveDoubleMarked
