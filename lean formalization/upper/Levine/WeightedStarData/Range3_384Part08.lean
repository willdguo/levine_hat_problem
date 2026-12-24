import Levine.WeightedStarArchiveCheck

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem w3_768 : Holds (test 3) 768 780 := @tile (test 3) 768 12 (by kernel_check_true)
theorem w3_780 : Holds (test 3) 780 792 := @tile (test 3) 780 12 (by kernel_check_true)
theorem w3_792 : Holds (test 3) 792 804 := @tile (test 3) 792 12 (by kernel_check_true)
theorem w3_804 : Holds (test 3) 804 816 := @tile (test 3) 804 12 (by kernel_check_true)

end Levine.WeightedStarTests
