import Levine.WeightedStarArchiveCheck

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false


theorem w4_1344 : Holds (test 4) 1344 1356 := @tile (test 4) 1344 12 (by kernel_check_true)
theorem w4_1356 : Holds (test 4) 1356 1368 := @tile (test 4) 1356 12 (by kernel_check_true)
theorem w4_1368 : Holds (test 4) 1368 1380 := @tile (test 4) 1368 12 (by kernel_check_true)
theorem w4_1380 : Holds (test 4) 1380 1392 := @tile (test 4) 1380 12 (by kernel_check_true)

end Levine.WeightedStarTests
