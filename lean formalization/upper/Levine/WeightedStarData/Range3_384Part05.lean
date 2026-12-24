import Levine.WeightedStarArchiveCheck

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem w3_624 : Holds (test 3) 624 636 := @tile (test 3) 624 12 (by kernel_check_true)
theorem w3_636 : Holds (test 3) 636 648 := @tile (test 3) 636 12 (by kernel_check_true)
theorem w3_648 : Holds (test 3) 648 660 := @tile (test 3) 648 12 (by kernel_check_true)
theorem w3_660 : Holds (test 3) 660 672 := @tile (test 3) 660 12 (by kernel_check_true)

end Levine.WeightedStarTests
