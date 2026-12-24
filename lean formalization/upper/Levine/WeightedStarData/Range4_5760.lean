import Levine.WeightedStarData.Range4_5760Part00
import Levine.WeightedStarData.Range4_5760Part01
import Levine.WeightedStarData.Range4_5760Part02
import Levine.WeightedStarData.Range4_5760Part03

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem segment4_5760 : Holds (test 4) 5760 5952 := (join (join (join (join w4_5760 w4_5772) (join w4_5784 w4_5796)) (join (join w4_5808 w4_5820) (join w4_5832 w4_5844))) (join (join (join w4_5856 w4_5868) (join w4_5880 w4_5892)) (join (join w4_5904 w4_5916) (join w4_5928 w4_5940))))

end Levine.WeightedStarTests
