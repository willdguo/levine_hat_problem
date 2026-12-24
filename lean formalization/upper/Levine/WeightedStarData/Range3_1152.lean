import Levine.WeightedStarData.Range3_1152Part00
import Levine.WeightedStarData.Range3_1152Part01
import Levine.WeightedStarData.Range3_1152Part02
import Levine.WeightedStarData.Range3_1152Part03
import Levine.WeightedStarData.Range3_1152Part04
import Levine.WeightedStarData.Range3_1152Part05
import Levine.WeightedStarData.Range3_1152Part06
import Levine.WeightedStarData.Range3_1152Part07

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem segment3_1152 : Holds (test 3) 1152 1344 := (join (join (join (join w3_1152 w3_1164) (join w3_1176 w3_1188)) (join (join w3_1200 w3_1212) (join w3_1224 w3_1236))) (join (join (join w3_1248 w3_1260) (join w3_1272 w3_1284)) (join (join w3_1296 w3_1308) (join w3_1320 w3_1332))))

theorem segment3_1344 : Holds (test 3) 1344 1522 := (join (join (join w3_1344 (join w3_1356 w3_1368)) (join (join w3_1380 w3_1392) (join w3_1404 w3_1416))) (join (join (join w3_1428 w3_1440) (join w3_1452 w3_1464)) (join (join w3_1476 w3_1488) (join w3_1500 w3_1512))))

end Levine.WeightedStarTests
