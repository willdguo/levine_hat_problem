import Levine.WeightedStarArchiveCheck

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem w3_1008 : Holds (test 3) 1008 1020 := @tile (test 3) 1008 12 (by kernel_check_true)
theorem w3_1020 : Holds (test 3) 1020 1032 := @tile (test 3) 1020 12 (by kernel_check_true)
theorem w3_1032 : Holds (test 3) 1032 1044 := @tile (test 3) 1032 12 (by kernel_check_true)
theorem w3_1044 : Holds (test 3) 1044 1056 := @tile (test 3) 1044 12 (by kernel_check_true)

end Levine.WeightedStarTests
