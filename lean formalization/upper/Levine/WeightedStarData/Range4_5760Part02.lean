import Levine.WeightedStarArchiveCheck

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false


theorem w4_5856 : Holds (test 4) 5856 5868 := @tile (test 4) 5856 12 (by kernel_check_true)
theorem w4_5868 : Holds (test 4) 5868 5880 := @tile (test 4) 5868 12 (by kernel_check_true)
theorem w4_5880 : Holds (test 4) 5880 5892 := @tile (test 4) 5880 12 (by kernel_check_true)
theorem w4_5892 : Holds (test 4) 5892 5904 := @tile (test 4) 5892 12 (by kernel_check_true)

end Levine.WeightedStarTests
