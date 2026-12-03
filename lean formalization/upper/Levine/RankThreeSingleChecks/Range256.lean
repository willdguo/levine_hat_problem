import Levine.RankThreeSingleTest

namespace Levine.RankThreeMasks
open SpaceCensus.CensusTable
open private priceTest from Levine.RankThreeSingleTest

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 0

private theorem block256 : Holds priceTest 256 288 := @tile priceTest 256 32 (by kernel_check_true)
private theorem block288 : Holds priceTest 288 320 := @tile priceTest 288 32 (by kernel_check_true)
private theorem block320 : Holds priceTest 320 352 := @tile priceTest 320 32 (by kernel_check_true)
private theorem block352 : Holds priceTest 352 384 := @tile priceTest 352 32 (by kernel_check_true)
private theorem block384 : Holds priceTest 384 416 := @tile priceTest 384 32 (by kernel_check_true)
private theorem block416 : Holds priceTest 416 448 := @tile priceTest 416 32 (by kernel_check_true)
private theorem block448 : Holds priceTest 448 480 := @tile priceTest 448 32 (by kernel_check_true)
private theorem block480 : Holds priceTest 480 512 := @tile priceTest 480 32 (by kernel_check_true)

theorem range256 : Holds priceTest 256 512 := (join (join (join block256 block288) (join block320 block352)) (join (join block384 block416) (join block448 block480)))

end Levine.RankThreeMasks
