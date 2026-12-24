import Levine.WeightedStarArchiveCheck

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false


theorem w4_1152 : Holds (test 4) 1152 1164 := @tile (test 4) 1152 12 (by kernel_check_true)
theorem w4_1164 : Holds (test 4) 1164 1176 := @tile (test 4) 1164 12 (by kernel_check_true)
theorem w4_1176 : Holds (test 4) 1176 1188 := @tile (test 4) 1176 12 (by kernel_check_true)
theorem w4_1188 : Holds (test 4) 1188 1200 := @tile (test 4) 1188 12 (by kernel_check_true)

end Levine.WeightedStarTests
