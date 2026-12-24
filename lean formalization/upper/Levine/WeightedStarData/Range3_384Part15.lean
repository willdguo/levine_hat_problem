import Levine.WeightedStarArchiveCheck

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem w3_1104 : Holds (test 3) 1104 1116 := @tile (test 3) 1104 12 (by kernel_check_true)
theorem w3_1116 : Holds (test 3) 1116 1128 := @tile (test 3) 1116 12 (by kernel_check_true)
theorem w3_1128 : Holds (test 3) 1128 1140 := @tile (test 3) 1128 12 (by kernel_check_true)
theorem w3_1140 : Holds (test 3) 1140 1152 := @tile (test 3) 1140 12 (by kernel_check_true)

end Levine.WeightedStarTests
