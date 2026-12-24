import Levine.WeightedStarArchiveCheck

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false


theorem w4_5808 : Holds (test 4) 5808 5820 := @tile (test 4) 5808 12 (by kernel_check_true)
theorem w4_5820 : Holds (test 4) 5820 5832 := @tile (test 4) 5820 12 (by kernel_check_true)
theorem w4_5832 : Holds (test 4) 5832 5844 := @tile (test 4) 5832 12 (by kernel_check_true)
theorem w4_5844 : Holds (test 4) 5844 5856 := @tile (test 4) 5844 12 (by kernel_check_true)

end Levine.WeightedStarTests
