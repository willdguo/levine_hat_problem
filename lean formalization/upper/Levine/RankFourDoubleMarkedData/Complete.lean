import Levine.RankFourDoubleMarkedData.Rows0
import Levine.RankFourDoubleMarkedData.Rows15
import Levine.RankFourDoubleMarkedData.Rows30
import Levine.RankFourDoubleMarkedData.Rows45
import Levine.RankFourDoubleMarkedData.Rows60

namespace Levine.RankFourDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem all : Holds accept 0 5952 :=
  (join (join rows0 rows15) (join rows30 (join rows45 rows60)))

end Levine.RankFourDoubleMarked
