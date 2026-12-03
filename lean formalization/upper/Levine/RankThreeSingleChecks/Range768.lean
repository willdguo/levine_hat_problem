import Levine.RankThreeSingleTest

namespace Levine.RankThreeMasks
open SpaceCensus.CensusTable
open private priceTest from Levine.RankThreeSingleTest

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 0

private theorem block768 : Holds priceTest 768 800 := @tile priceTest 768 32 (by kernel_check_true)
private theorem block800 : Holds priceTest 800 832 := @tile priceTest 800 32 (by kernel_check_true)
private theorem block832 : Holds priceTest 832 864 := @tile priceTest 832 32 (by kernel_check_true)
private theorem block864 : Holds priceTest 864 896 := @tile priceTest 864 32 (by kernel_check_true)
private theorem block896 : Holds priceTest 896 928 := @tile priceTest 896 32 (by kernel_check_true)
private theorem block928 : Holds priceTest 928 960 := @tile priceTest 928 32 (by kernel_check_true)
private theorem block960 : Holds priceTest 960 992 := @tile priceTest 960 32 (by kernel_check_true)
private theorem block992 : Holds priceTest 992 1024 := @tile priceTest 992 32 (by kernel_check_true)

theorem range768 : Holds priceTest 768 1024 := (join (join (join block768 block800) (join block832 block864)) (join (join block896 block928) (join block960 block992)))

end Levine.RankThreeMasks
