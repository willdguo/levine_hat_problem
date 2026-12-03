import Levine.RankThreeSingleTest

namespace Levine.RankThreeMasks
open SpaceCensus.CensusTable
open private priceTest from Levine.RankThreeSingleTest

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 0

private theorem block0 : Holds priceTest 0 32 := @tile priceTest 0 32 (by kernel_check_true)
private theorem block32 : Holds priceTest 32 64 := @tile priceTest 32 32 (by kernel_check_true)
private theorem block64 : Holds priceTest 64 96 := @tile priceTest 64 32 (by kernel_check_true)
private theorem block96 : Holds priceTest 96 128 := @tile priceTest 96 32 (by kernel_check_true)
private theorem block128 : Holds priceTest 128 160 := @tile priceTest 128 32 (by kernel_check_true)
private theorem block160 : Holds priceTest 160 192 := @tile priceTest 160 32 (by kernel_check_true)
private theorem block192 : Holds priceTest 192 224 := @tile priceTest 192 32 (by kernel_check_true)
private theorem block224 : Holds priceTest 224 256 := @tile priceTest 224 32 (by kernel_check_true)

theorem range0 : Holds priceTest 0 256 := (join (join (join block0 block32) (join block64 block96)) (join (join block128 block160) (join block192 block224)))

end Levine.RankThreeMasks
