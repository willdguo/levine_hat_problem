import Levine.WeightedStarArchiveCheck

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem w3_1488 : Holds (test 3) 1488 1500 := @tile (test 3) 1488 12 (by kernel_check_true)
theorem w3_1500 : Holds (test 3) 1500 1512 := @tile (test 3) 1500 12 (by kernel_check_true)
theorem w3_1512 : Holds (test 3) 1512 1522 := @tile (test 3) 1512 10 (by kernel_check_true)

end Levine.WeightedStarTests
