import Levine.WeightedStarArchiveCheck

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false


theorem w4_1392 : Holds (test 4) 1392 1404 := @tile (test 4) 1392 12 (by kernel_check_true)
theorem w4_1404 : Holds (test 4) 1404 1416 := @tile (test 4) 1404 12 (by kernel_check_true)
theorem w4_1416 : Holds (test 4) 1416 1428 := @tile (test 4) 1416 12 (by kernel_check_true)
theorem w4_1428 : Holds (test 4) 1428 1440 := @tile (test 4) 1428 12 (by kernel_check_true)

end Levine.WeightedStarTests
