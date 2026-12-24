import Levine.WeightedStarArchiveCheck

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem w3_864 : Holds (test 3) 864 876 := @tile (test 3) 864 12 (by kernel_check_true)
theorem w3_876 : Holds (test 3) 876 888 := @tile (test 3) 876 12 (by kernel_check_true)
theorem w3_888 : Holds (test 3) 888 900 := @tile (test 3) 888 12 (by kernel_check_true)
theorem w3_900 : Holds (test 3) 900 912 := @tile (test 3) 900 12 (by kernel_check_true)

end Levine.WeightedStarTests
