import Levine.WeightedStarArchiveCheck

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem w3_912 : Holds (test 3) 912 924 := @tile (test 3) 912 12 (by kernel_check_true)
theorem w3_924 : Holds (test 3) 924 936 := @tile (test 3) 924 12 (by kernel_check_true)
theorem w3_936 : Holds (test 3) 936 948 := @tile (test 3) 936 12 (by kernel_check_true)
theorem w3_948 : Holds (test 3) 948 960 := @tile (test 3) 948 12 (by kernel_check_true)

end Levine.WeightedStarTests
