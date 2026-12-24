import Levine.WeightedStarArchiveCheck

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false


theorem w4_1296 : Holds (test 4) 1296 1308 := @tile (test 4) 1296 12 (by kernel_check_true)
theorem w4_1308 : Holds (test 4) 1308 1320 := @tile (test 4) 1308 12 (by kernel_check_true)
theorem w4_1320 : Holds (test 4) 1320 1332 := @tile (test 4) 1320 12 (by kernel_check_true)
theorem w4_1332 : Holds (test 4) 1332 1344 := @tile (test 4) 1332 12 (by kernel_check_true)

end Levine.WeightedStarTests
