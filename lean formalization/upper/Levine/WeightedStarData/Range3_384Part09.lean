import Levine.WeightedStarArchiveCheck

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem w3_816 : Holds (test 3) 816 828 := @tile (test 3) 816 12 (by kernel_check_true)
theorem w3_828 : Holds (test 3) 828 840 := @tile (test 3) 828 12 (by kernel_check_true)
theorem w3_840 : Holds (test 3) 840 852 := @tile (test 3) 840 12 (by kernel_check_true)
theorem w3_852 : Holds (test 3) 852 864 := @tile (test 3) 852 12 (by kernel_check_true)

end Levine.WeightedStarTests
