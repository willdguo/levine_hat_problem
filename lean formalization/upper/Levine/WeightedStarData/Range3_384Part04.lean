import Levine.WeightedStarArchiveCheck

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem w3_576 : Holds (test 3) 576 588 := @tile (test 3) 576 12 (by kernel_check_true)
theorem w3_588 : Holds (test 3) 588 600 := @tile (test 3) 588 12 (by kernel_check_true)
theorem w3_600 : Holds (test 3) 600 612 := @tile (test 3) 600 12 (by kernel_check_true)
theorem w3_612 : Holds (test 3) 612 624 := @tile (test 3) 612 12 (by kernel_check_true)

end Levine.WeightedStarTests
