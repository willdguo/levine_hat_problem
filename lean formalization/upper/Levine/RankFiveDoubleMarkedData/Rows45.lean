import Levine.RankFiveDoubleMarkedData.Rows45.Part00
import Levine.RankFiveDoubleMarkedData.Rows45.Part01
import Levine.RankFiveDoubleMarkedData.Rows45.Part02
import Levine.RankFiveDoubleMarkedData.Rows45.Part03
import Levine.RankFiveDoubleMarkedData.Rows45.Part04
import Levine.RankFiveDoubleMarkedData.Rows45.Part05
import Levine.RankFiveDoubleMarkedData.Rows45.Part06
import Levine.RankFiveDoubleMarkedData.Rows45.Part07
import Levine.RankFiveDoubleMarkedData.Rows45.Part08
import Levine.RankFiveDoubleMarkedData.Rows45.Part09
import Levine.RankFiveDoubleMarkedData.Rows45.Part10
import Levine.RankFiveDoubleMarkedData.Rows45.Part11
import Levine.RankFiveDoubleMarkedData.Rows45.Part12
import Levine.RankFiveDoubleMarkedData.Rows45.Part13
import Levine.RankFiveDoubleMarkedData.Rows45.Part14

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem rows45 : Holds accept 980 1303 :=
  (join (join (join p980 (join p1069 p1093)) (join (join p1149 p1158) (join p1159 p1162))) (join (join (join p1168 p1176) (join p1177 p1181)) (join (join p1182 p1186) (join p1192 p1302))))

end Levine.RankFiveDoubleMarked
