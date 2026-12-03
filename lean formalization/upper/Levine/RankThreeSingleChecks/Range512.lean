import Levine.RankThreeSingleTest

namespace Levine.RankThreeMasks
open SpaceCensus.CensusTable
open private priceTest from Levine.RankThreeSingleTest

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 0

private theorem block512 : Holds priceTest 512 544 := @tile priceTest 512 32 (by kernel_check_true)
private theorem block544 : Holds priceTest 544 576 := @tile priceTest 544 32 (by kernel_check_true)
private theorem block576 : Holds priceTest 576 608 := @tile priceTest 576 32 (by kernel_check_true)
private theorem block608 : Holds priceTest 608 640 := @tile priceTest 608 32 (by kernel_check_true)
private theorem block640 : Holds priceTest 640 672 := @tile priceTest 640 32 (by kernel_check_true)
private theorem block672 : Holds priceTest 672 704 := @tile priceTest 672 32 (by kernel_check_true)
private theorem block704 : Holds priceTest 704 736 := @tile priceTest 704 32 (by kernel_check_true)
private theorem block736 : Holds priceTest 736 768 := @tile priceTest 736 32 (by kernel_check_true)

theorem range512 : Holds priceTest 512 768 := (join (join (join block512 block544) (join block576 block608)) (join (join block640 block672) (join block704 block736)))

end Levine.RankThreeMasks
