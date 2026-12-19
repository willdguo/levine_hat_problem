import Levine.RankFiveDoubleMarkedData.Rows0
import Levine.RankFiveDoubleMarkedData.Rows15
import Levine.RankFiveDoubleMarkedData.Rows30
import Levine.RankFiveDoubleMarkedData.Rows45
import Levine.RankFiveDoubleMarkedData.Rows60
import Levine.RankFiveDoubleMarkedData.Rows75
import Levine.RankFiveDoubleMarkedData.Rows90
import Levine.RankFiveDoubleMarkedData.Rows105
import Levine.RankFiveDoubleMarkedData.Rows120
import Levine.RankFiveDoubleMarkedData.Rows135
import Levine.RankFiveDoubleMarkedData.Rows150
import Levine.RankFiveDoubleMarkedData.Rows165
import Levine.RankFiveDoubleMarkedData.Rows180

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem all : Holds accept 0 4349 :=
  (join (join (join rows0 (join rows15 rows30)) (join rows45 (join rows60 rows75))) (join (join rows90 (join rows105 rows120)) (join (join rows135 rows150) (join rows165 rows180))))

end Levine.RankFiveDoubleMarked
