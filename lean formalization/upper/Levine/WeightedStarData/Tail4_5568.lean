import Levine.WeightedStarArchiveCheck

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem w4_5568 : Holds (test 4) 5568 5580 := @tile (test 4) 5568 12 (by kernel_check_true)

private theorem w4_5580 : Holds (test 4) 5580 5592 := @tile (test 4) 5580 12 (by kernel_check_true)

private theorem w4_5592 : Holds (test 4) 5592 5604 := @tile (test 4) 5592 12 (by kernel_check_true)

private theorem w4_5604 : Holds (test 4) 5604 5616 := @tile (test 4) 5604 12 (by kernel_check_true)

private theorem w4_5616 : Holds (test 4) 5616 5628 := @tile (test 4) 5616 12 (by kernel_check_true)

private theorem w4_5628 : Holds (test 4) 5628 5640 := @tile (test 4) 5628 12 (by kernel_check_true)

private theorem w4_5640 : Holds (test 4) 5640 5652 := @tile (test 4) 5640 12 (by kernel_check_true)

private theorem w4_5652 : Holds (test 4) 5652 5664 := @tile (test 4) 5652 12 (by kernel_check_true)

private theorem w4_5664 : Holds (test 4) 5664 5676 := @tile (test 4) 5664 12 (by kernel_check_true)

private theorem w4_5676 : Holds (test 4) 5676 5688 := @tile (test 4) 5676 12 (by kernel_check_true)

private theorem w4_5688 : Holds (test 4) 5688 5700 := @tile (test 4) 5688 12 (by kernel_check_true)

private theorem w4_5700 : Holds (test 4) 5700 5712 := @tile (test 4) 5700 12 (by kernel_check_true)

private theorem w4_5712 : Holds (test 4) 5712 5724 := @tile (test 4) 5712 12 (by kernel_check_true)

private theorem w4_5724 : Holds (test 4) 5724 5736 := @tile (test 4) 5724 12 (by kernel_check_true)

private theorem w4_5736 : Holds (test 4) 5736 5748 := @tile (test 4) 5736 12 (by kernel_check_true)

private theorem w4_5748 : Holds (test 4) 5748 5760 := @tile (test 4) 5748 12 (by kernel_check_true)

theorem segment4_5568 : Holds (test 4) 5568 5760 := (join (join (join (join w4_5568 w4_5580) (join w4_5592 w4_5604)) (join (join w4_5616 w4_5628) (join w4_5640 w4_5652))) (join (join (join w4_5664 w4_5676) (join w4_5688 w4_5700)) (join (join w4_5712 w4_5724) (join w4_5736 w4_5748))))

end Levine.WeightedStarTests
