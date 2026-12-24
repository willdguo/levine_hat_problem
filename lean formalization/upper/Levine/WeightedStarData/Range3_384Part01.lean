import Levine.WeightedStarArchiveCheck

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem w3_432 : Holds (test 3) 432 444 := @tile (test 3) 432 12 (by kernel_check_true)
theorem w3_444 : Holds (test 3) 444 456 := @tile (test 3) 444 12 (by kernel_check_true)
theorem w3_456 : Holds (test 3) 456 468 := @tile (test 3) 456 12 (by kernel_check_true)
theorem w3_468 : Holds (test 3) 468 480 := @tile (test 3) 468 12 (by kernel_check_true)

end Levine.WeightedStarTests
