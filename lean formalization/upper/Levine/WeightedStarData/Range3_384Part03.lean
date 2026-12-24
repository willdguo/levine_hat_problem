import Levine.WeightedStarArchiveCheck

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem w3_528 : Holds (test 3) 528 540 := @tile (test 3) 528 12 (by kernel_check_true)
theorem w3_540 : Holds (test 3) 540 552 := @tile (test 3) 540 12 (by kernel_check_true)
theorem w3_552 : Holds (test 3) 552 564 := @tile (test 3) 552 12 (by kernel_check_true)
theorem w3_564 : Holds (test 3) 564 576 := @tile (test 3) 564 12 (by kernel_check_true)

end Levine.WeightedStarTests
