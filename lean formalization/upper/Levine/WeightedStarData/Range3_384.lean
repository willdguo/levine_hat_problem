import Levine.WeightedStarArchiveCheck

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem w3_384 : Holds (test 3) 384 396 := @tile (test 3) 384 12 (by kernel_check_true)
private theorem w3_396 : Holds (test 3) 396 408 := @tile (test 3) 396 12 (by kernel_check_true)
private theorem w3_408 : Holds (test 3) 408 420 := @tile (test 3) 408 12 (by kernel_check_true)
private theorem w3_420 : Holds (test 3) 420 432 := @tile (test 3) 420 12 (by kernel_check_true)
private theorem w3_432 : Holds (test 3) 432 444 := @tile (test 3) 432 12 (by kernel_check_true)
private theorem w3_444 : Holds (test 3) 444 456 := @tile (test 3) 444 12 (by kernel_check_true)
private theorem w3_456 : Holds (test 3) 456 468 := @tile (test 3) 456 12 (by kernel_check_true)
private theorem w3_468 : Holds (test 3) 468 480 := @tile (test 3) 468 12 (by kernel_check_true)
private theorem w3_480 : Holds (test 3) 480 492 := @tile (test 3) 480 12 (by kernel_check_true)
private theorem w3_492 : Holds (test 3) 492 504 := @tile (test 3) 492 12 (by kernel_check_true)
private theorem w3_504 : Holds (test 3) 504 516 := @tile (test 3) 504 12 (by kernel_check_true)
private theorem w3_516 : Holds (test 3) 516 528 := @tile (test 3) 516 12 (by kernel_check_true)
private theorem w3_528 : Holds (test 3) 528 540 := @tile (test 3) 528 12 (by kernel_check_true)
private theorem w3_540 : Holds (test 3) 540 552 := @tile (test 3) 540 12 (by kernel_check_true)
private theorem w3_552 : Holds (test 3) 552 564 := @tile (test 3) 552 12 (by kernel_check_true)
private theorem w3_564 : Holds (test 3) 564 576 := @tile (test 3) 564 12 (by kernel_check_true)

theorem segment3_384 : Holds (test 3) 384 576 := (join (join (join (join w3_384 w3_396) (join w3_408 w3_420)) (join (join w3_432 w3_444) (join w3_456 w3_468))) (join (join (join w3_480 w3_492) (join w3_504 w3_516)) (join (join w3_528 w3_540) (join w3_552 w3_564))))

private theorem w3_576 : Holds (test 3) 576 588 := @tile (test 3) 576 12 (by kernel_check_true)
private theorem w3_588 : Holds (test 3) 588 600 := @tile (test 3) 588 12 (by kernel_check_true)
private theorem w3_600 : Holds (test 3) 600 612 := @tile (test 3) 600 12 (by kernel_check_true)
private theorem w3_612 : Holds (test 3) 612 624 := @tile (test 3) 612 12 (by kernel_check_true)
private theorem w3_624 : Holds (test 3) 624 636 := @tile (test 3) 624 12 (by kernel_check_true)
private theorem w3_636 : Holds (test 3) 636 648 := @tile (test 3) 636 12 (by kernel_check_true)
private theorem w3_648 : Holds (test 3) 648 660 := @tile (test 3) 648 12 (by kernel_check_true)
private theorem w3_660 : Holds (test 3) 660 672 := @tile (test 3) 660 12 (by kernel_check_true)
private theorem w3_672 : Holds (test 3) 672 684 := @tile (test 3) 672 12 (by kernel_check_true)
private theorem w3_684 : Holds (test 3) 684 696 := @tile (test 3) 684 12 (by kernel_check_true)
private theorem w3_696 : Holds (test 3) 696 708 := @tile (test 3) 696 12 (by kernel_check_true)
private theorem w3_708 : Holds (test 3) 708 720 := @tile (test 3) 708 12 (by kernel_check_true)
private theorem w3_720 : Holds (test 3) 720 732 := @tile (test 3) 720 12 (by kernel_check_true)
private theorem w3_732 : Holds (test 3) 732 744 := @tile (test 3) 732 12 (by kernel_check_true)
private theorem w3_744 : Holds (test 3) 744 756 := @tile (test 3) 744 12 (by kernel_check_true)
private theorem w3_756 : Holds (test 3) 756 768 := @tile (test 3) 756 12 (by kernel_check_true)

theorem segment3_576 : Holds (test 3) 576 768 := (join (join (join (join w3_576 w3_588) (join w3_600 w3_612)) (join (join w3_624 w3_636) (join w3_648 w3_660))) (join (join (join w3_672 w3_684) (join w3_696 w3_708)) (join (join w3_720 w3_732) (join w3_744 w3_756))))

private theorem w3_768 : Holds (test 3) 768 780 := @tile (test 3) 768 12 (by kernel_check_true)
private theorem w3_780 : Holds (test 3) 780 792 := @tile (test 3) 780 12 (by kernel_check_true)
private theorem w3_792 : Holds (test 3) 792 804 := @tile (test 3) 792 12 (by kernel_check_true)
private theorem w3_804 : Holds (test 3) 804 816 := @tile (test 3) 804 12 (by kernel_check_true)
private theorem w3_816 : Holds (test 3) 816 828 := @tile (test 3) 816 12 (by kernel_check_true)
private theorem w3_828 : Holds (test 3) 828 840 := @tile (test 3) 828 12 (by kernel_check_true)
private theorem w3_840 : Holds (test 3) 840 852 := @tile (test 3) 840 12 (by kernel_check_true)
private theorem w3_852 : Holds (test 3) 852 864 := @tile (test 3) 852 12 (by kernel_check_true)
private theorem w3_864 : Holds (test 3) 864 876 := @tile (test 3) 864 12 (by kernel_check_true)
private theorem w3_876 : Holds (test 3) 876 888 := @tile (test 3) 876 12 (by kernel_check_true)
private theorem w3_888 : Holds (test 3) 888 900 := @tile (test 3) 888 12 (by kernel_check_true)
private theorem w3_900 : Holds (test 3) 900 912 := @tile (test 3) 900 12 (by kernel_check_true)
private theorem w3_912 : Holds (test 3) 912 924 := @tile (test 3) 912 12 (by kernel_check_true)
private theorem w3_924 : Holds (test 3) 924 936 := @tile (test 3) 924 12 (by kernel_check_true)
private theorem w3_936 : Holds (test 3) 936 948 := @tile (test 3) 936 12 (by kernel_check_true)
private theorem w3_948 : Holds (test 3) 948 960 := @tile (test 3) 948 12 (by kernel_check_true)

theorem segment3_768 : Holds (test 3) 768 960 := (join (join (join (join w3_768 w3_780) (join w3_792 w3_804)) (join (join w3_816 w3_828) (join w3_840 w3_852))) (join (join (join w3_864 w3_876) (join w3_888 w3_900)) (join (join w3_912 w3_924) (join w3_936 w3_948))))

private theorem w3_960 : Holds (test 3) 960 972 := @tile (test 3) 960 12 (by kernel_check_true)
private theorem w3_972 : Holds (test 3) 972 984 := @tile (test 3) 972 12 (by kernel_check_true)
private theorem w3_984 : Holds (test 3) 984 996 := @tile (test 3) 984 12 (by kernel_check_true)
private theorem w3_996 : Holds (test 3) 996 1008 := @tile (test 3) 996 12 (by kernel_check_true)
private theorem w3_1008 : Holds (test 3) 1008 1020 := @tile (test 3) 1008 12 (by kernel_check_true)
private theorem w3_1020 : Holds (test 3) 1020 1032 := @tile (test 3) 1020 12 (by kernel_check_true)
private theorem w3_1032 : Holds (test 3) 1032 1044 := @tile (test 3) 1032 12 (by kernel_check_true)
private theorem w3_1044 : Holds (test 3) 1044 1056 := @tile (test 3) 1044 12 (by kernel_check_true)
private theorem w3_1056 : Holds (test 3) 1056 1068 := @tile (test 3) 1056 12 (by kernel_check_true)
private theorem w3_1068 : Holds (test 3) 1068 1080 := @tile (test 3) 1068 12 (by kernel_check_true)
private theorem w3_1080 : Holds (test 3) 1080 1092 := @tile (test 3) 1080 12 (by kernel_check_true)
private theorem w3_1092 : Holds (test 3) 1092 1104 := @tile (test 3) 1092 12 (by kernel_check_true)
private theorem w3_1104 : Holds (test 3) 1104 1116 := @tile (test 3) 1104 12 (by kernel_check_true)
private theorem w3_1116 : Holds (test 3) 1116 1128 := @tile (test 3) 1116 12 (by kernel_check_true)
private theorem w3_1128 : Holds (test 3) 1128 1140 := @tile (test 3) 1128 12 (by kernel_check_true)
private theorem w3_1140 : Holds (test 3) 1140 1152 := @tile (test 3) 1140 12 (by kernel_check_true)

theorem segment3_960 : Holds (test 3) 960 1152 := (join (join (join (join w3_960 w3_972) (join w3_984 w3_996)) (join (join w3_1008 w3_1020) (join w3_1032 w3_1044))) (join (join (join w3_1056 w3_1068) (join w3_1080 w3_1092)) (join (join w3_1104 w3_1116) (join w3_1128 w3_1140))))

end Levine.WeightedStarTests
