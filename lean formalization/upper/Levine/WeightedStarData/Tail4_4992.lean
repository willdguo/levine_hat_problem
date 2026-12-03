import Levine.WeightedStarArchiveCheck

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem w4_4992 : Holds (test 4) 4992 5004 := @tile (test 4) 4992 12 (by kernel_check_true)

private theorem w4_5004 : Holds (test 4) 5004 5016 := @tile (test 4) 5004 12 (by kernel_check_true)

private theorem w4_5016 : Holds (test 4) 5016 5028 := @tile (test 4) 5016 12 (by kernel_check_true)

private theorem w4_5028 : Holds (test 4) 5028 5040 := @tile (test 4) 5028 12 (by kernel_check_true)

private theorem w4_5040 : Holds (test 4) 5040 5052 := @tile (test 4) 5040 12 (by kernel_check_true)

private theorem w4_5052 : Holds (test 4) 5052 5064 := @tile (test 4) 5052 12 (by kernel_check_true)

private theorem w4_5064 : Holds (test 4) 5064 5076 := @tile (test 4) 5064 12 (by kernel_check_true)

private theorem w4_5076 : Holds (test 4) 5076 5088 := @tile (test 4) 5076 12 (by kernel_check_true)

private theorem w4_5088 : Holds (test 4) 5088 5100 := @tile (test 4) 5088 12 (by kernel_check_true)

private theorem w4_5100 : Holds (test 4) 5100 5112 := @tile (test 4) 5100 12 (by kernel_check_true)

private theorem w4_5112 : Holds (test 4) 5112 5124 := @tile (test 4) 5112 12 (by kernel_check_true)

private theorem w4_5124 : Holds (test 4) 5124 5136 := @tile (test 4) 5124 12 (by kernel_check_true)

private theorem w4_5136 : Holds (test 4) 5136 5148 := @tile (test 4) 5136 12 (by kernel_check_true)

private theorem w4_5148 : Holds (test 4) 5148 5160 := @tile (test 4) 5148 12 (by kernel_check_true)

private theorem w4_5160 : Holds (test 4) 5160 5172 := @tile (test 4) 5160 12 (by kernel_check_true)

private theorem w4_5172 : Holds (test 4) 5172 5184 := @tile (test 4) 5172 12 (by kernel_check_true)

theorem segment4_4992 : Holds (test 4) 4992 5184 := (join (join (join (join w4_4992 w4_5004) (join w4_5016 w4_5028)) (join (join w4_5040 w4_5052) (join w4_5064 w4_5076))) (join (join (join w4_5088 w4_5100) (join w4_5112 w4_5124)) (join (join w4_5136 w4_5148) (join w4_5160 w4_5172))))

end Levine.WeightedStarTests
