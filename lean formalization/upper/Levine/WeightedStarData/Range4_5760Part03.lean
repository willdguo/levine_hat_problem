import Levine.WeightedStarArchiveCheck

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false


theorem w4_5904 : Holds (test 4) 5904 5916 := @tile (test 4) 5904 12 (by kernel_check_true)
theorem w4_5916 : Holds (test 4) 5916 5928 := @tile (test 4) 5916 12 (by kernel_check_true)
theorem w4_5928 : Holds (test 4) 5928 5940 := @tile (test 4) 5928 12 (by kernel_check_true)
theorem w4_5940 : Holds (test 4) 5940 5952 := @tile (test 4) 5940 12 (by kernel_check_true)

end Levine.WeightedStarTests
