import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile13568 : Holds test 13568 13572 :=
  @tile test 13568 4 (by kernel_check_true)

private theorem tile13572 : Holds test 13572 13576 :=
  @tile test 13572 4 (by kernel_check_true)

private theorem tile13576 : Holds test 13576 13580 :=
  @tile test 13576 4 (by kernel_check_true)

private theorem tile13580 : Holds test 13580 13584 :=
  @tile test 13580 4 (by kernel_check_true)

private theorem tile13584 : Holds test 13584 13588 :=
  @tile test 13584 4 (by kernel_check_true)

private theorem tile13588 : Holds test 13588 13592 :=
  @tile test 13588 4 (by kernel_check_true)

private theorem tile13592 : Holds test 13592 13596 :=
  @tile test 13592 4 (by kernel_check_true)

private theorem tile13596 : Holds test 13596 13600 :=
  @tile test 13596 4 (by kernel_check_true)

private theorem tile13600 : Holds test 13600 13604 :=
  @tile test 13600 4 (by kernel_check_true)

private theorem tile13604 : Holds test 13604 13608 :=
  @tile test 13604 4 (by kernel_check_true)

private theorem tile13608 : Holds test 13608 13612 :=
  @tile test 13608 4 (by kernel_check_true)

private theorem tile13612 : Holds test 13612 13616 :=
  @tile test 13612 4 (by kernel_check_true)

private theorem tile13616 : Holds test 13616 13620 :=
  @tile test 13616 4 (by kernel_check_true)

private theorem tile13620 : Holds test 13620 13624 :=
  @tile test 13620 4 (by kernel_check_true)

private theorem tile13624 : Holds test 13624 13628 :=
  @tile test 13624 4 (by kernel_check_true)

private theorem tile13628 : Holds test 13628 13632 :=
  @tile test 13628 4 (by kernel_check_true)

private theorem tile13632 : Holds test 13632 13636 :=
  @tile test 13632 4 (by kernel_check_true)

private theorem tile13636 : Holds test 13636 13640 :=
  @tile test 13636 4 (by kernel_check_true)

private theorem tile13640 : Holds test 13640 13644 :=
  @tile test 13640 4 (by kernel_check_true)

private theorem tile13644 : Holds test 13644 13648 :=
  @tile test 13644 4 (by kernel_check_true)

private theorem tile13648 : Holds test 13648 13652 :=
  @tile test 13648 4 (by kernel_check_true)

private theorem tile13652 : Holds test 13652 13656 :=
  @tile test 13652 4 (by kernel_check_true)

private theorem tile13656 : Holds test 13656 13660 :=
  @tile test 13656 4 (by kernel_check_true)

private theorem tile13660 : Holds test 13660 13664 :=
  @tile test 13660 4 (by kernel_check_true)

private theorem tile13664 : Holds test 13664 13668 :=
  @tile test 13664 4 (by kernel_check_true)

private theorem tile13668 : Holds test 13668 13672 :=
  @tile test 13668 4 (by kernel_check_true)

private theorem tile13672 : Holds test 13672 13676 :=
  @tile test 13672 4 (by kernel_check_true)

private theorem tile13676 : Holds test 13676 13680 :=
  @tile test 13676 4 (by kernel_check_true)

private theorem tile13680 : Holds test 13680 13684 :=
  @tile test 13680 4 (by kernel_check_true)

private theorem tile13684 : Holds test 13684 13688 :=
  @tile test 13684 4 (by kernel_check_true)

private theorem tile13688 : Holds test 13688 13692 :=
  @tile test 13688 4 (by kernel_check_true)

private theorem tile13692 : Holds test 13692 13696 :=
  @tile test 13692 4 (by kernel_check_true)

private theorem tile13696 : Holds test 13696 13700 :=
  @tile test 13696 4 (by kernel_check_true)

private theorem tile13700 : Holds test 13700 13704 :=
  @tile test 13700 4 (by kernel_check_true)

private theorem tile13704 : Holds test 13704 13708 :=
  @tile test 13704 4 (by kernel_check_true)

private theorem tile13708 : Holds test 13708 13712 :=
  @tile test 13708 4 (by kernel_check_true)

private theorem tile13712 : Holds test 13712 13716 :=
  @tile test 13712 4 (by kernel_check_true)

private theorem tile13716 : Holds test 13716 13720 :=
  @tile test 13716 4 (by kernel_check_true)

private theorem tile13720 : Holds test 13720 13724 :=
  @tile test 13720 4 (by kernel_check_true)

private theorem tile13724 : Holds test 13724 13728 :=
  @tile test 13724 4 (by kernel_check_true)

private theorem tile13728 : Holds test 13728 13732 :=
  @tile test 13728 4 (by kernel_check_true)

private theorem tile13732 : Holds test 13732 13736 :=
  @tile test 13732 4 (by kernel_check_true)

private theorem tile13736 : Holds test 13736 13740 :=
  @tile test 13736 4 (by kernel_check_true)

private theorem tile13740 : Holds test 13740 13744 :=
  @tile test 13740 4 (by kernel_check_true)

private theorem tile13744 : Holds test 13744 13748 :=
  @tile test 13744 4 (by kernel_check_true)

private theorem tile13748 : Holds test 13748 13752 :=
  @tile test 13748 4 (by kernel_check_true)

private theorem tile13752 : Holds test 13752 13756 :=
  @tile test 13752 4 (by kernel_check_true)

private theorem tile13756 : Holds test 13756 13760 :=
  @tile test 13756 4 (by kernel_check_true)

private theorem tile13760 : Holds test 13760 13764 :=
  @tile test 13760 4 (by kernel_check_true)

private theorem tile13764 : Holds test 13764 13768 :=
  @tile test 13764 4 (by kernel_check_true)

private theorem tile13768 : Holds test 13768 13772 :=
  @tile test 13768 4 (by kernel_check_true)

private theorem tile13772 : Holds test 13772 13776 :=
  @tile test 13772 4 (by kernel_check_true)

private theorem tile13776 : Holds test 13776 13780 :=
  @tile test 13776 4 (by kernel_check_true)

private theorem tile13780 : Holds test 13780 13784 :=
  @tile test 13780 4 (by kernel_check_true)

private theorem tile13784 : Holds test 13784 13788 :=
  @tile test 13784 4 (by kernel_check_true)

private theorem tile13788 : Holds test 13788 13792 :=
  @tile test 13788 4 (by kernel_check_true)

private theorem tile13792 : Holds test 13792 13796 :=
  @tile test 13792 4 (by kernel_check_true)

private theorem tile13796 : Holds test 13796 13800 :=
  @tile test 13796 4 (by kernel_check_true)

private theorem tile13800 : Holds test 13800 13804 :=
  @tile test 13800 4 (by kernel_check_true)

private theorem tile13804 : Holds test 13804 13808 :=
  @tile test 13804 4 (by kernel_check_true)

private theorem tile13808 : Holds test 13808 13812 :=
  @tile test 13808 4 (by kernel_check_true)

private theorem tile13812 : Holds test 13812 13816 :=
  @tile test 13812 4 (by kernel_check_true)

private theorem tile13816 : Holds test 13816 13820 :=
  @tile test 13816 4 (by kernel_check_true)

private theorem tile13820 : Holds test 13820 13824 :=
  @tile test 13820 4 (by kernel_check_true)

theorem rows13568 : Holds test 13568 13824 :=
  (join (join (join (join (join (join tile13568 tile13572) (join tile13576 tile13580)) (join (join tile13584 tile13588) (join tile13592 tile13596))) (join (join (join tile13600 tile13604) (join tile13608 tile13612)) (join (join tile13616 tile13620) (join tile13624 tile13628)))) (join (join (join (join tile13632 tile13636) (join tile13640 tile13644)) (join (join tile13648 tile13652) (join tile13656 tile13660))) (join (join (join tile13664 tile13668) (join tile13672 tile13676)) (join (join tile13680 tile13684) (join tile13688 tile13692))))) (join (join (join (join (join tile13696 tile13700) (join tile13704 tile13708)) (join (join tile13712 tile13716) (join tile13720 tile13724))) (join (join (join tile13728 tile13732) (join tile13736 tile13740)) (join (join tile13744 tile13748) (join tile13752 tile13756)))) (join (join (join (join tile13760 tile13764) (join tile13768 tile13772)) (join (join tile13776 tile13780) (join tile13784 tile13788))) (join (join (join tile13792 tile13796) (join tile13800 tile13804)) (join (join tile13808 tile13812) (join tile13816 tile13820))))))

end Levine.RankThreeLowModel
