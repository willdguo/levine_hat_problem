import Levine.WeightedStarArchiveCheck

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem w4_5760 : Holds (test 4) 5760 5772 := @tile (test 4) 5760 12 (by kernel_check_true)
private theorem w4_5772 : Holds (test 4) 5772 5784 := @tile (test 4) 5772 12 (by kernel_check_true)
private theorem w4_5784 : Holds (test 4) 5784 5796 := @tile (test 4) 5784 12 (by kernel_check_true)
private theorem w4_5796 : Holds (test 4) 5796 5808 := @tile (test 4) 5796 12 (by kernel_check_true)
private theorem w4_5808 : Holds (test 4) 5808 5820 := @tile (test 4) 5808 12 (by kernel_check_true)
private theorem w4_5820 : Holds (test 4) 5820 5832 := @tile (test 4) 5820 12 (by kernel_check_true)
private theorem w4_5832 : Holds (test 4) 5832 5844 := @tile (test 4) 5832 12 (by kernel_check_true)
private theorem w4_5844 : Holds (test 4) 5844 5856 := @tile (test 4) 5844 12 (by kernel_check_true)
private theorem w4_5856 : Holds (test 4) 5856 5868 := @tile (test 4) 5856 12 (by kernel_check_true)
private theorem w4_5868 : Holds (test 4) 5868 5880 := @tile (test 4) 5868 12 (by kernel_check_true)
private theorem w4_5880 : Holds (test 4) 5880 5892 := @tile (test 4) 5880 12 (by kernel_check_true)
private theorem w4_5892 : Holds (test 4) 5892 5904 := @tile (test 4) 5892 12 (by kernel_check_true)
private theorem w4_5904 : Holds (test 4) 5904 5916 := @tile (test 4) 5904 12 (by kernel_check_true)
private theorem w4_5916 : Holds (test 4) 5916 5928 := @tile (test 4) 5916 12 (by kernel_check_true)
private theorem w4_5928 : Holds (test 4) 5928 5940 := @tile (test 4) 5928 12 (by kernel_check_true)
private theorem w4_5940 : Holds (test 4) 5940 5952 := @tile (test 4) 5940 12 (by kernel_check_true)

theorem segment4_5760 : Holds (test 4) 5760 5952 := (join (join (join (join w4_5760 w4_5772) (join w4_5784 w4_5796)) (join (join w4_5808 w4_5820) (join w4_5832 w4_5844))) (join (join (join w4_5856 w4_5868) (join w4_5880 w4_5892)) (join (join w4_5904 w4_5916) (join w4_5928 w4_5940))))

end Levine.WeightedStarTests
