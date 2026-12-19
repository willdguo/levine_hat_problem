import Levine.WeightedStarArchiveCheck

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem w4_3648 : Holds (test 4) 3648 3660 := @tile (test 4) 3648 12 (by kernel_check_true)
private theorem w4_3660 : Holds (test 4) 3660 3672 := @tile (test 4) 3660 12 (by kernel_check_true)
private theorem w4_3672 : Holds (test 4) 3672 3684 := @tile (test 4) 3672 12 (by kernel_check_true)
private theorem w4_3684 : Holds (test 4) 3684 3696 := @tile (test 4) 3684 12 (by kernel_check_true)
private theorem w4_3696 : Holds (test 4) 3696 3708 := @tile (test 4) 3696 12 (by kernel_check_true)
private theorem w4_3708 : Holds (test 4) 3708 3720 := @tile (test 4) 3708 12 (by kernel_check_true)
private theorem w4_3720 : Holds (test 4) 3720 3732 := @tile (test 4) 3720 12 (by kernel_check_true)
private theorem w4_3732 : Holds (test 4) 3732 3744 := @tile (test 4) 3732 12 (by kernel_check_true)
private theorem w4_3744 : Holds (test 4) 3744 3756 := @tile (test 4) 3744 12 (by kernel_check_true)
private theorem w4_3756 : Holds (test 4) 3756 3768 := @tile (test 4) 3756 12 (by kernel_check_true)
private theorem w4_3768 : Holds (test 4) 3768 3780 := @tile (test 4) 3768 12 (by kernel_check_true)
private theorem w4_3780 : Holds (test 4) 3780 3792 := @tile (test 4) 3780 12 (by kernel_check_true)
private theorem w4_3792 : Holds (test 4) 3792 3804 := @tile (test 4) 3792 12 (by kernel_check_true)
private theorem w4_3804 : Holds (test 4) 3804 3816 := @tile (test 4) 3804 12 (by kernel_check_true)
private theorem w4_3816 : Holds (test 4) 3816 3828 := @tile (test 4) 3816 12 (by kernel_check_true)
private theorem w4_3828 : Holds (test 4) 3828 3840 := @tile (test 4) 3828 12 (by kernel_check_true)

theorem segment4_3648 : Holds (test 4) 3648 3840 := (join (join (join (join w4_3648 w4_3660) (join w4_3672 w4_3684)) (join (join w4_3696 w4_3708) (join w4_3720 w4_3732))) (join (join (join w4_3744 w4_3756) (join w4_3768 w4_3780)) (join (join w4_3792 w4_3804) (join w4_3816 w4_3828))))

end Levine.WeightedStarTests
