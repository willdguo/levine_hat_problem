import Levine.RankThreeLowModel
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open SpaceCensus.CensusTable

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile512 : Holds test 512 516 :=
  @tile test 512 4 (by kernel_check_true)

private theorem tile516 : Holds test 516 520 :=
  @tile test 516 4 (by kernel_check_true)

private theorem tile520 : Holds test 520 524 :=
  @tile test 520 4 (by kernel_check_true)

private theorem tile524 : Holds test 524 528 :=
  @tile test 524 4 (by kernel_check_true)

private theorem tile528 : Holds test 528 532 :=
  @tile test 528 4 (by kernel_check_true)

private theorem tile532 : Holds test 532 536 :=
  @tile test 532 4 (by kernel_check_true)

private theorem tile536 : Holds test 536 540 :=
  @tile test 536 4 (by kernel_check_true)

private theorem tile540 : Holds test 540 544 :=
  @tile test 540 4 (by kernel_check_true)

private theorem tile544 : Holds test 544 548 :=
  @tile test 544 4 (by kernel_check_true)

private theorem tile548 : Holds test 548 552 :=
  @tile test 548 4 (by kernel_check_true)

private theorem tile552 : Holds test 552 556 :=
  @tile test 552 4 (by kernel_check_true)

private theorem tile556 : Holds test 556 560 :=
  @tile test 556 4 (by kernel_check_true)

private theorem tile560 : Holds test 560 564 :=
  @tile test 560 4 (by kernel_check_true)

private theorem tile564 : Holds test 564 568 :=
  @tile test 564 4 (by kernel_check_true)

private theorem tile568 : Holds test 568 572 :=
  @tile test 568 4 (by kernel_check_true)

private theorem tile572 : Holds test 572 576 :=
  @tile test 572 4 (by kernel_check_true)

private theorem tile576 : Holds test 576 580 :=
  @tile test 576 4 (by kernel_check_true)

private theorem tile580 : Holds test 580 584 :=
  @tile test 580 4 (by kernel_check_true)

private theorem tile584 : Holds test 584 588 :=
  @tile test 584 4 (by kernel_check_true)

private theorem tile588 : Holds test 588 592 :=
  @tile test 588 4 (by kernel_check_true)

private theorem tile592 : Holds test 592 596 :=
  @tile test 592 4 (by kernel_check_true)

private theorem tile596 : Holds test 596 600 :=
  @tile test 596 4 (by kernel_check_true)

private theorem tile600 : Holds test 600 604 :=
  @tile test 600 4 (by kernel_check_true)

private theorem tile604 : Holds test 604 608 :=
  @tile test 604 4 (by kernel_check_true)

private theorem tile608 : Holds test 608 612 :=
  @tile test 608 4 (by kernel_check_true)

private theorem tile612 : Holds test 612 616 :=
  @tile test 612 4 (by kernel_check_true)

private theorem tile616 : Holds test 616 620 :=
  @tile test 616 4 (by kernel_check_true)

private theorem tile620 : Holds test 620 624 :=
  @tile test 620 4 (by kernel_check_true)

private theorem tile624 : Holds test 624 628 :=
  @tile test 624 4 (by kernel_check_true)

private theorem tile628 : Holds test 628 632 :=
  @tile test 628 4 (by kernel_check_true)

private theorem tile632 : Holds test 632 636 :=
  @tile test 632 4 (by kernel_check_true)

private theorem tile636 : Holds test 636 640 :=
  @tile test 636 4 (by kernel_check_true)

private theorem tile640 : Holds test 640 644 :=
  @tile test 640 4 (by kernel_check_true)

private theorem tile644 : Holds test 644 648 :=
  @tile test 644 4 (by kernel_check_true)

private theorem tile648 : Holds test 648 652 :=
  @tile test 648 4 (by kernel_check_true)

private theorem tile652 : Holds test 652 656 :=
  @tile test 652 4 (by kernel_check_true)

private theorem tile656 : Holds test 656 660 :=
  @tile test 656 4 (by kernel_check_true)

private theorem tile660 : Holds test 660 664 :=
  @tile test 660 4 (by kernel_check_true)

private theorem tile664 : Holds test 664 668 :=
  @tile test 664 4 (by kernel_check_true)

private theorem tile668 : Holds test 668 672 :=
  @tile test 668 4 (by kernel_check_true)

private theorem tile672 : Holds test 672 676 :=
  @tile test 672 4 (by kernel_check_true)

private theorem tile676 : Holds test 676 680 :=
  @tile test 676 4 (by kernel_check_true)

private theorem tile680 : Holds test 680 684 :=
  @tile test 680 4 (by kernel_check_true)

private theorem tile684 : Holds test 684 688 :=
  @tile test 684 4 (by kernel_check_true)

private theorem tile688 : Holds test 688 692 :=
  @tile test 688 4 (by kernel_check_true)

private theorem tile692 : Holds test 692 696 :=
  @tile test 692 4 (by kernel_check_true)

private theorem tile696 : Holds test 696 700 :=
  @tile test 696 4 (by kernel_check_true)

private theorem tile700 : Holds test 700 704 :=
  @tile test 700 4 (by kernel_check_true)

private theorem tile704 : Holds test 704 708 :=
  @tile test 704 4 (by kernel_check_true)

private theorem tile708 : Holds test 708 712 :=
  @tile test 708 4 (by kernel_check_true)

private theorem tile712 : Holds test 712 716 :=
  @tile test 712 4 (by kernel_check_true)

private theorem tile716 : Holds test 716 720 :=
  @tile test 716 4 (by kernel_check_true)

private theorem tile720 : Holds test 720 724 :=
  @tile test 720 4 (by kernel_check_true)

private theorem tile724 : Holds test 724 728 :=
  @tile test 724 4 (by kernel_check_true)

private theorem tile728 : Holds test 728 732 :=
  @tile test 728 4 (by kernel_check_true)

private theorem tile732 : Holds test 732 736 :=
  @tile test 732 4 (by kernel_check_true)

private theorem tile736 : Holds test 736 740 :=
  @tile test 736 4 (by kernel_check_true)

private theorem tile740 : Holds test 740 744 :=
  @tile test 740 4 (by kernel_check_true)

private theorem tile744 : Holds test 744 748 :=
  @tile test 744 4 (by kernel_check_true)

private theorem tile748 : Holds test 748 752 :=
  @tile test 748 4 (by kernel_check_true)

private theorem tile752 : Holds test 752 756 :=
  @tile test 752 4 (by kernel_check_true)

private theorem tile756 : Holds test 756 760 :=
  @tile test 756 4 (by kernel_check_true)

private theorem tile760 : Holds test 760 764 :=
  @tile test 760 4 (by kernel_check_true)

private theorem tile764 : Holds test 764 768 :=
  @tile test 764 4 (by kernel_check_true)

theorem rows512 : Holds test 512 768 :=
  (join (join (join (join (join (join tile512 tile516) (join tile520 tile524)) (join (join tile528 tile532) (join tile536 tile540))) (join (join (join tile544 tile548) (join tile552 tile556)) (join (join tile560 tile564) (join tile568 tile572)))) (join (join (join (join tile576 tile580) (join tile584 tile588)) (join (join tile592 tile596) (join tile600 tile604))) (join (join (join tile608 tile612) (join tile616 tile620)) (join (join tile624 tile628) (join tile632 tile636))))) (join (join (join (join (join tile640 tile644) (join tile648 tile652)) (join (join tile656 tile660) (join tile664 tile668))) (join (join (join tile672 tile676) (join tile680 tile684)) (join (join tile688 tile692) (join tile696 tile700)))) (join (join (join (join tile704 tile708) (join tile712 tile716)) (join (join tile720 tile724) (join tile728 tile732))) (join (join (join tile736 tile740) (join tile744 tile748)) (join (join tile752 tile756) (join tile760 tile764))))))

end Levine.RankThreeLowModel
