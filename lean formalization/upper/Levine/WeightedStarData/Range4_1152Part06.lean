import Levine.WeightedStarArchiveCheck

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false


theorem w4_1440 : Holds (test 4) 1440 1452 := @tile (test 4) 1440 12 (by kernel_check_true)
theorem w4_1452 : Holds (test 4) 1452 1464 := @tile (test 4) 1452 12 (by kernel_check_true)
theorem w4_1464 : Holds (test 4) 1464 1476 := @tile (test 4) 1464 12 (by kernel_check_true)
theorem w4_1476 : Holds (test 4) 1476 1488 := @tile (test 4) 1476 12 (by kernel_check_true)

end Levine.WeightedStarTests
