import Levine.WeightedStarArchiveCheck

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem w3_960 : Holds (test 3) 960 972 := @tile (test 3) 960 12 (by kernel_check_true)
theorem w3_972 : Holds (test 3) 972 984 := @tile (test 3) 972 12 (by kernel_check_true)
theorem w3_984 : Holds (test 3) 984 996 := @tile (test 3) 984 12 (by kernel_check_true)
theorem w3_996 : Holds (test 3) 996 1008 := @tile (test 3) 996 12 (by kernel_check_true)

end Levine.WeightedStarTests
