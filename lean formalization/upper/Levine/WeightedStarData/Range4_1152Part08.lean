import Levine.WeightedStarArchiveCheck

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false


theorem w4_1536 : Holds (test 4) 1536 1548 := @tile (test 4) 1536 12 (by kernel_check_true)
theorem w4_1548 : Holds (test 4) 1548 1560 := @tile (test 4) 1548 12 (by kernel_check_true)
theorem w4_1560 : Holds (test 4) 1560 1572 := @tile (test 4) 1560 12 (by kernel_check_true)
theorem w4_1572 : Holds (test 4) 1572 1584 := @tile (test 4) 1572 12 (by kernel_check_true)

end Levine.WeightedStarTests
