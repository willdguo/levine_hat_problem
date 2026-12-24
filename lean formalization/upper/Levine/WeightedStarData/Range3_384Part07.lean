import Levine.WeightedStarArchiveCheck

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem w3_720 : Holds (test 3) 720 732 := @tile (test 3) 720 12 (by kernel_check_true)
theorem w3_732 : Holds (test 3) 732 744 := @tile (test 3) 732 12 (by kernel_check_true)
theorem w3_744 : Holds (test 3) 744 756 := @tile (test 3) 744 12 (by kernel_check_true)
theorem w3_756 : Holds (test 3) 756 768 := @tile (test 3) 756 12 (by kernel_check_true)

end Levine.WeightedStarTests
