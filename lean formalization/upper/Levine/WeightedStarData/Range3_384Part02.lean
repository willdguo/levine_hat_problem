import Levine.WeightedStarArchiveCheck

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem w3_480 : Holds (test 3) 480 492 := @tile (test 3) 480 12 (by kernel_check_true)
theorem w3_492 : Holds (test 3) 492 504 := @tile (test 3) 492 12 (by kernel_check_true)
theorem w3_504 : Holds (test 3) 504 516 := @tile (test 3) 504 12 (by kernel_check_true)
theorem w3_516 : Holds (test 3) 516 528 := @tile (test 3) 516 12 (by kernel_check_true)

end Levine.WeightedStarTests
