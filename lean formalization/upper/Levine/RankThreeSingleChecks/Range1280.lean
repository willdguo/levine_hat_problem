import Levine.RankThreeSingleTest

namespace Levine.RankThreeMasks
open SpaceCensus.CensusTable
open private priceTest from Levine.RankThreeSingleTest

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 0

private theorem block1280 : Holds priceTest 1280 1312 := @tile priceTest 1280 32 (by kernel_check_true)
private theorem block1312 : Holds priceTest 1312 1344 := @tile priceTest 1312 32 (by kernel_check_true)
private theorem block1344 : Holds priceTest 1344 1376 := @tile priceTest 1344 32 (by kernel_check_true)
private theorem block1376 : Holds priceTest 1376 1408 := @tile priceTest 1376 32 (by kernel_check_true)
private theorem block1408 : Holds priceTest 1408 1440 := @tile priceTest 1408 32 (by kernel_check_true)
private theorem block1440 : Holds priceTest 1440 1472 := @tile priceTest 1440 32 (by kernel_check_true)
private theorem block1472 : Holds priceTest 1472 1504 := @tile priceTest 1472 32 (by kernel_check_true)
private theorem block1504 : Holds priceTest 1504 1522 := @tile priceTest 1504 18 (by kernel_check_true)

theorem range1280 : Holds priceTest 1280 1522 := (join (join (join block1280 block1312) (join block1344 block1376)) (join (join block1408 block1440) (join block1472 block1504)))

end Levine.RankThreeMasks
