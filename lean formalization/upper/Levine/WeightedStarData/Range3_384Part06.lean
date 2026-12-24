import Levine.WeightedStarArchiveCheck

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem w3_672 : Holds (test 3) 672 684 := @tile (test 3) 672 12 (by kernel_check_true)
theorem w3_684 : Holds (test 3) 684 696 := @tile (test 3) 684 12 (by kernel_check_true)
theorem w3_696 : Holds (test 3) 696 708 := @tile (test 3) 696 12 (by kernel_check_true)
theorem w3_708 : Holds (test 3) 708 720 := @tile (test 3) 708 12 (by kernel_check_true)

end Levine.WeightedStarTests
