import Levine.WeightedStarArchiveCheck

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem w3_1056 : Holds (test 3) 1056 1068 := @tile (test 3) 1056 12 (by kernel_check_true)
theorem w3_1068 : Holds (test 3) 1068 1080 := @tile (test 3) 1068 12 (by kernel_check_true)
theorem w3_1080 : Holds (test 3) 1080 1092 := @tile (test 3) 1080 12 (by kernel_check_true)
theorem w3_1092 : Holds (test 3) 1092 1104 := @tile (test 3) 1092 12 (by kernel_check_true)

end Levine.WeightedStarTests
