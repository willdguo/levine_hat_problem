import Levine.RankThreeSingleTest

namespace Levine.RankThreeMasks
open SpaceCensus.CensusTable
open private priceTest from Levine.RankThreeSingleTest

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 0

private theorem block1024 : Holds priceTest 1024 1056 := @tile priceTest 1024 32 (by kernel_check_true)
private theorem block1056 : Holds priceTest 1056 1088 := @tile priceTest 1056 32 (by kernel_check_true)
private theorem block1088 : Holds priceTest 1088 1120 := @tile priceTest 1088 32 (by kernel_check_true)
private theorem block1120 : Holds priceTest 1120 1152 := @tile priceTest 1120 32 (by kernel_check_true)
private theorem block1152 : Holds priceTest 1152 1184 := @tile priceTest 1152 32 (by kernel_check_true)
private theorem block1184 : Holds priceTest 1184 1216 := @tile priceTest 1184 32 (by kernel_check_true)
private theorem block1216 : Holds priceTest 1216 1248 := @tile priceTest 1216 32 (by kernel_check_true)
private theorem block1248 : Holds priceTest 1248 1280 := @tile priceTest 1248 32 (by kernel_check_true)

theorem range1024 : Holds priceTest 1024 1280 := (join (join (join block1024 block1056) (join block1088 block1120)) (join (join block1152 block1184) (join block1216 block1248)))

end Levine.RankThreeMasks
