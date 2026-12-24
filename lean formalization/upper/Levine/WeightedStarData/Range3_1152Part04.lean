import Levine.WeightedStarArchiveCheck

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem w3_1344 : Holds (test 3) 1344 1356 := @tile (test 3) 1344 12 (by kernel_check_true)
theorem w3_1356 : Holds (test 3) 1356 1368 := @tile (test 3) 1356 12 (by kernel_check_true)
theorem w3_1368 : Holds (test 3) 1368 1380 := @tile (test 3) 1368 12 (by kernel_check_true)
theorem w3_1380 : Holds (test 3) 1380 1392 := @tile (test 3) 1380 12 (by kernel_check_true)

end Levine.WeightedStarTests
