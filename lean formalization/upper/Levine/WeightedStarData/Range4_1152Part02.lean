import Levine.WeightedStarArchiveCheck

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false


theorem w4_1248 : Holds (test 4) 1248 1260 := @tile (test 4) 1248 12 (by kernel_check_true)
theorem w4_1260 : Holds (test 4) 1260 1272 := @tile (test 4) 1260 12 (by kernel_check_true)
theorem w4_1272 : Holds (test 4) 1272 1284 := @tile (test 4) 1272 12 (by kernel_check_true)
theorem w4_1284 : Holds (test 4) 1284 1296 := @tile (test 4) 1284 12 (by kernel_check_true)

end Levine.WeightedStarTests
