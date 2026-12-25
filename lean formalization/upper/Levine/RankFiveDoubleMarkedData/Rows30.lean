import Levine.RankFiveDoubleMarkedData.Rows30.Part00
import Levine.RankFiveDoubleMarkedData.Rows30.Part01
import Levine.RankFiveDoubleMarkedData.Rows30.Part02
import Levine.RankFiveDoubleMarkedData.Rows30.Part03
import Levine.RankFiveDoubleMarkedData.Rows30.Part04
import Levine.RankFiveDoubleMarkedData.Rows30.Part05
import Levine.RankFiveDoubleMarkedData.Rows30.Part06
import Levine.RankFiveDoubleMarkedData.Rows30.Part07
import Levine.RankFiveDoubleMarkedData.Rows30.Part08
import Levine.RankFiveDoubleMarkedData.Rows30.Part09
import Levine.RankFiveDoubleMarkedData.Rows30.Part10
import Levine.RankFiveDoubleMarkedData.Rows30.Part11
import Levine.RankFiveDoubleMarkedData.Rows30.Part12
import Levine.RankFiveDoubleMarkedData.Rows30.Part13
import Levine.RankFiveDoubleMarkedData.Rows30.Part14

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem rows30 : Holds accept 579 980 :=
  (join (join (join p579 (join p580 p709)) (join (join p735 p771) (join p793 p795))) (join (join (join p804 p810) (join p843 p844)) (join (join p851 p854) (join p967 p974))))

end Levine.RankFiveDoubleMarked
