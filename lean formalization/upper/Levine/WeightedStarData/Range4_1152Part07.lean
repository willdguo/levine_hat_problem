import Levine.WeightedStarArchiveCheck

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false


theorem w4_1488 : Holds (test 4) 1488 1500 := @tile (test 4) 1488 12 (by kernel_check_true)
theorem w4_1500 : Holds (test 4) 1500 1512 := @tile (test 4) 1500 12 (by kernel_check_true)
theorem w4_1512 : Holds (test 4) 1512 1524 := @tile (test 4) 1512 12 (by kernel_check_true)
theorem w4_1524 : Holds (test 4) 1524 1536 := @tile (test 4) 1524 12 (by kernel_check_true)

end Levine.WeightedStarTests
