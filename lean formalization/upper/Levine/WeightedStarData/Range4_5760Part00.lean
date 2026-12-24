import Levine.WeightedStarArchiveCheck

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false


theorem w4_5760 : Holds (test 4) 5760 5772 := @tile (test 4) 5760 12 (by kernel_check_true)
theorem w4_5772 : Holds (test 4) 5772 5784 := @tile (test 4) 5772 12 (by kernel_check_true)
theorem w4_5784 : Holds (test 4) 5784 5796 := @tile (test 4) 5784 12 (by kernel_check_true)
theorem w4_5796 : Holds (test 4) 5796 5808 := @tile (test 4) 5796 12 (by kernel_check_true)

end Levine.WeightedStarTests
