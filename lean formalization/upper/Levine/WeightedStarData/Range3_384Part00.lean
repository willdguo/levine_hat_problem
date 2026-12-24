import Levine.WeightedStarArchiveCheck

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem w3_384 : Holds (test 3) 384 396 := @tile (test 3) 384 12 (by kernel_check_true)
theorem w3_396 : Holds (test 3) 396 408 := @tile (test 3) 396 12 (by kernel_check_true)
theorem w3_408 : Holds (test 3) 408 420 := @tile (test 3) 408 12 (by kernel_check_true)
theorem w3_420 : Holds (test 3) 420 432 := @tile (test 3) 420 12 (by kernel_check_true)

end Levine.WeightedStarTests
