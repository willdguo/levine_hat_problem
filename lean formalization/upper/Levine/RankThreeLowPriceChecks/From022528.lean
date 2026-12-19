import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile22528 : Holds test 22528 22532 :=
  @tile test 22528 4 (by kernel_check_true)

private theorem tile22532 : Holds test 22532 22536 :=
  @tile test 22532 4 (by kernel_check_true)

private theorem tile22536 : Holds test 22536 22540 :=
  @tile test 22536 4 (by kernel_check_true)

private theorem tile22540 : Holds test 22540 22544 :=
  @tile test 22540 4 (by kernel_check_true)

private theorem tile22544 : Holds test 22544 22548 :=
  @tile test 22544 4 (by kernel_check_true)

private theorem tile22548 : Holds test 22548 22552 :=
  @tile test 22548 4 (by kernel_check_true)

private theorem tile22552 : Holds test 22552 22556 :=
  @tile test 22552 4 (by kernel_check_true)

private theorem tile22556 : Holds test 22556 22560 :=
  @tile test 22556 4 (by kernel_check_true)

private theorem tile22560 : Holds test 22560 22564 :=
  @tile test 22560 4 (by kernel_check_true)

private theorem tile22564 : Holds test 22564 22568 :=
  @tile test 22564 4 (by kernel_check_true)

private theorem tile22568 : Holds test 22568 22572 :=
  @tile test 22568 4 (by kernel_check_true)

private theorem tile22572 : Holds test 22572 22576 :=
  @tile test 22572 4 (by kernel_check_true)

private theorem tile22576 : Holds test 22576 22580 :=
  @tile test 22576 4 (by kernel_check_true)

private theorem tile22580 : Holds test 22580 22584 :=
  @tile test 22580 4 (by kernel_check_true)

private theorem tile22584 : Holds test 22584 22588 :=
  @tile test 22584 4 (by kernel_check_true)

private theorem tile22588 : Holds test 22588 22592 :=
  @tile test 22588 4 (by kernel_check_true)

private theorem tile22592 : Holds test 22592 22596 :=
  @tile test 22592 4 (by kernel_check_true)

private theorem tile22596 : Holds test 22596 22600 :=
  @tile test 22596 4 (by kernel_check_true)

private theorem tile22600 : Holds test 22600 22604 :=
  @tile test 22600 4 (by kernel_check_true)

private theorem tile22604 : Holds test 22604 22608 :=
  @tile test 22604 4 (by kernel_check_true)

private theorem tile22608 : Holds test 22608 22612 :=
  @tile test 22608 4 (by kernel_check_true)

private theorem tile22612 : Holds test 22612 22616 :=
  @tile test 22612 4 (by kernel_check_true)

private theorem tile22616 : Holds test 22616 22620 :=
  @tile test 22616 4 (by kernel_check_true)

private theorem tile22620 : Holds test 22620 22624 :=
  @tile test 22620 4 (by kernel_check_true)

private theorem tile22624 : Holds test 22624 22628 :=
  @tile test 22624 4 (by kernel_check_true)

private theorem tile22628 : Holds test 22628 22632 :=
  @tile test 22628 4 (by kernel_check_true)

private theorem tile22632 : Holds test 22632 22636 :=
  @tile test 22632 4 (by kernel_check_true)

private theorem tile22636 : Holds test 22636 22640 :=
  @tile test 22636 4 (by kernel_check_true)

private theorem tile22640 : Holds test 22640 22644 :=
  @tile test 22640 4 (by kernel_check_true)

private theorem tile22644 : Holds test 22644 22648 :=
  @tile test 22644 4 (by kernel_check_true)

private theorem tile22648 : Holds test 22648 22652 :=
  @tile test 22648 4 (by kernel_check_true)

private theorem tile22652 : Holds test 22652 22656 :=
  @tile test 22652 4 (by kernel_check_true)

private theorem tile22656 : Holds test 22656 22660 :=
  @tile test 22656 4 (by kernel_check_true)

private theorem tile22660 : Holds test 22660 22664 :=
  @tile test 22660 4 (by kernel_check_true)

private theorem tile22664 : Holds test 22664 22668 :=
  @tile test 22664 4 (by kernel_check_true)

private theorem tile22668 : Holds test 22668 22672 :=
  @tile test 22668 4 (by kernel_check_true)

private theorem tile22672 : Holds test 22672 22676 :=
  @tile test 22672 4 (by kernel_check_true)

private theorem tile22676 : Holds test 22676 22680 :=
  @tile test 22676 4 (by kernel_check_true)

private theorem tile22680 : Holds test 22680 22684 :=
  @tile test 22680 4 (by kernel_check_true)

private theorem tile22684 : Holds test 22684 22688 :=
  @tile test 22684 4 (by kernel_check_true)

private theorem tile22688 : Holds test 22688 22692 :=
  @tile test 22688 4 (by kernel_check_true)

private theorem tile22692 : Holds test 22692 22696 :=
  @tile test 22692 4 (by kernel_check_true)

private theorem tile22696 : Holds test 22696 22700 :=
  @tile test 22696 4 (by kernel_check_true)

private theorem tile22700 : Holds test 22700 22704 :=
  @tile test 22700 4 (by kernel_check_true)

private theorem tile22704 : Holds test 22704 22708 :=
  @tile test 22704 4 (by kernel_check_true)

private theorem tile22708 : Holds test 22708 22712 :=
  @tile test 22708 4 (by kernel_check_true)

private theorem tile22712 : Holds test 22712 22716 :=
  @tile test 22712 4 (by kernel_check_true)

private theorem tile22716 : Holds test 22716 22720 :=
  @tile test 22716 4 (by kernel_check_true)

private theorem tile22720 : Holds test 22720 22724 :=
  @tile test 22720 4 (by kernel_check_true)

private theorem tile22724 : Holds test 22724 22728 :=
  @tile test 22724 4 (by kernel_check_true)

private theorem tile22728 : Holds test 22728 22732 :=
  @tile test 22728 4 (by kernel_check_true)

private theorem tile22732 : Holds test 22732 22736 :=
  @tile test 22732 4 (by kernel_check_true)

private theorem tile22736 : Holds test 22736 22740 :=
  @tile test 22736 4 (by kernel_check_true)

private theorem tile22740 : Holds test 22740 22744 :=
  @tile test 22740 4 (by kernel_check_true)

private theorem tile22744 : Holds test 22744 22748 :=
  @tile test 22744 4 (by kernel_check_true)

private theorem tile22748 : Holds test 22748 22752 :=
  @tile test 22748 4 (by kernel_check_true)

private theorem tile22752 : Holds test 22752 22756 :=
  @tile test 22752 4 (by kernel_check_true)

private theorem tile22756 : Holds test 22756 22760 :=
  @tile test 22756 4 (by kernel_check_true)

private theorem tile22760 : Holds test 22760 22764 :=
  @tile test 22760 4 (by kernel_check_true)

private theorem tile22764 : Holds test 22764 22768 :=
  @tile test 22764 4 (by kernel_check_true)

private theorem tile22768 : Holds test 22768 22772 :=
  @tile test 22768 4 (by kernel_check_true)

private theorem tile22772 : Holds test 22772 22776 :=
  @tile test 22772 4 (by kernel_check_true)

private theorem tile22776 : Holds test 22776 22780 :=
  @tile test 22776 4 (by kernel_check_true)

private theorem tile22780 : Holds test 22780 22784 :=
  @tile test 22780 4 (by kernel_check_true)

theorem rows22528 : Holds test 22528 22784 :=
  (join (join (join (join (join (join tile22528 tile22532) (join tile22536 tile22540)) (join (join tile22544 tile22548) (join tile22552 tile22556))) (join (join (join tile22560 tile22564) (join tile22568 tile22572)) (join (join tile22576 tile22580) (join tile22584 tile22588)))) (join (join (join (join tile22592 tile22596) (join tile22600 tile22604)) (join (join tile22608 tile22612) (join tile22616 tile22620))) (join (join (join tile22624 tile22628) (join tile22632 tile22636)) (join (join tile22640 tile22644) (join tile22648 tile22652))))) (join (join (join (join (join tile22656 tile22660) (join tile22664 tile22668)) (join (join tile22672 tile22676) (join tile22680 tile22684))) (join (join (join tile22688 tile22692) (join tile22696 tile22700)) (join (join tile22704 tile22708) (join tile22712 tile22716)))) (join (join (join (join tile22720 tile22724) (join tile22728 tile22732)) (join (join tile22736 tile22740) (join tile22744 tile22748))) (join (join (join tile22752 tile22756) (join tile22760 tile22764)) (join (join tile22768 tile22772) (join tile22776 tile22780))))))

end Levine.RankThreeLowModel
