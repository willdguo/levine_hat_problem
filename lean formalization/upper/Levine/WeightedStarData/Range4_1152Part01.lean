import Levine.WeightedStarArchiveCheck

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false


theorem w4_1200 : Holds (test 4) 1200 1212 := @tile (test 4) 1200 12 (by kernel_check_true)
theorem w4_1212 : Holds (test 4) 1212 1224 := @tile (test 4) 1212 12 (by kernel_check_true)
theorem w4_1224 : Holds (test 4) 1224 1236 := @tile (test 4) 1224 12 (by kernel_check_true)
theorem w4_1236 : Holds (test 4) 1236 1248 := @tile (test 4) 1236 12 (by kernel_check_true)

end Levine.WeightedStarTests
