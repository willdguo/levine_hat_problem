import Levine.WeightedStarArchiveCheck

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem w3_1200 : Holds (test 3) 1200 1212 := @tile (test 3) 1200 12 (by kernel_check_true)
theorem w3_1212 : Holds (test 3) 1212 1224 := @tile (test 3) 1212 12 (by kernel_check_true)
theorem w3_1224 : Holds (test 3) 1224 1236 := @tile (test 3) 1224 12 (by kernel_check_true)
theorem w3_1236 : Holds (test 3) 1236 1248 := @tile (test 3) 1236 12 (by kernel_check_true)

end Levine.WeightedStarTests
