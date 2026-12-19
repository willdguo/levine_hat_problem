import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile25600 : Holds test 25600 25604 :=
  @tile test 25600 4 (by kernel_check_true)

private theorem tile25604 : Holds test 25604 25608 :=
  @tile test 25604 4 (by kernel_check_true)

private theorem tile25608 : Holds test 25608 25612 :=
  @tile test 25608 4 (by kernel_check_true)

private theorem tile25612 : Holds test 25612 25616 :=
  @tile test 25612 4 (by kernel_check_true)

private theorem tile25616 : Holds test 25616 25620 :=
  @tile test 25616 4 (by kernel_check_true)

private theorem tile25620 : Holds test 25620 25624 :=
  @tile test 25620 4 (by kernel_check_true)

private theorem tile25624 : Holds test 25624 25628 :=
  @tile test 25624 4 (by kernel_check_true)

private theorem tile25628 : Holds test 25628 25632 :=
  @tile test 25628 4 (by kernel_check_true)

private theorem tile25632 : Holds test 25632 25636 :=
  @tile test 25632 4 (by kernel_check_true)

private theorem tile25636 : Holds test 25636 25640 :=
  @tile test 25636 4 (by kernel_check_true)

private theorem tile25640 : Holds test 25640 25644 :=
  @tile test 25640 4 (by kernel_check_true)

private theorem tile25644 : Holds test 25644 25648 :=
  @tile test 25644 4 (by kernel_check_true)

private theorem tile25648 : Holds test 25648 25652 :=
  @tile test 25648 4 (by kernel_check_true)

private theorem tile25652 : Holds test 25652 25656 :=
  @tile test 25652 4 (by kernel_check_true)

private theorem tile25656 : Holds test 25656 25660 :=
  @tile test 25656 4 (by kernel_check_true)

private theorem tile25660 : Holds test 25660 25664 :=
  @tile test 25660 4 (by kernel_check_true)

private theorem tile25664 : Holds test 25664 25668 :=
  @tile test 25664 4 (by kernel_check_true)

private theorem tile25668 : Holds test 25668 25672 :=
  @tile test 25668 4 (by kernel_check_true)

private theorem tile25672 : Holds test 25672 25676 :=
  @tile test 25672 4 (by kernel_check_true)

private theorem tile25676 : Holds test 25676 25680 :=
  @tile test 25676 4 (by kernel_check_true)

private theorem tile25680 : Holds test 25680 25684 :=
  @tile test 25680 4 (by kernel_check_true)

private theorem tile25684 : Holds test 25684 25688 :=
  @tile test 25684 4 (by kernel_check_true)

private theorem tile25688 : Holds test 25688 25692 :=
  @tile test 25688 4 (by kernel_check_true)

private theorem tile25692 : Holds test 25692 25696 :=
  @tile test 25692 4 (by kernel_check_true)

private theorem tile25696 : Holds test 25696 25700 :=
  @tile test 25696 4 (by kernel_check_true)

private theorem tile25700 : Holds test 25700 25704 :=
  @tile test 25700 4 (by kernel_check_true)

private theorem tile25704 : Holds test 25704 25708 :=
  @tile test 25704 4 (by kernel_check_true)

private theorem tile25708 : Holds test 25708 25712 :=
  @tile test 25708 4 (by kernel_check_true)

private theorem tile25712 : Holds test 25712 25716 :=
  @tile test 25712 4 (by kernel_check_true)

private theorem tile25716 : Holds test 25716 25720 :=
  @tile test 25716 4 (by kernel_check_true)

private theorem tile25720 : Holds test 25720 25724 :=
  @tile test 25720 4 (by kernel_check_true)

private theorem tile25724 : Holds test 25724 25728 :=
  @tile test 25724 4 (by kernel_check_true)

private theorem tile25728 : Holds test 25728 25732 :=
  @tile test 25728 4 (by kernel_check_true)

private theorem tile25732 : Holds test 25732 25736 :=
  @tile test 25732 4 (by kernel_check_true)

private theorem tile25736 : Holds test 25736 25740 :=
  @tile test 25736 4 (by kernel_check_true)

private theorem tile25740 : Holds test 25740 25744 :=
  @tile test 25740 4 (by kernel_check_true)

private theorem tile25744 : Holds test 25744 25748 :=
  @tile test 25744 4 (by kernel_check_true)

private theorem tile25748 : Holds test 25748 25752 :=
  @tile test 25748 4 (by kernel_check_true)

private theorem tile25752 : Holds test 25752 25756 :=
  @tile test 25752 4 (by kernel_check_true)

private theorem tile25756 : Holds test 25756 25760 :=
  @tile test 25756 4 (by kernel_check_true)

private theorem tile25760 : Holds test 25760 25764 :=
  @tile test 25760 4 (by kernel_check_true)

private theorem tile25764 : Holds test 25764 25768 :=
  @tile test 25764 4 (by kernel_check_true)

private theorem tile25768 : Holds test 25768 25772 :=
  @tile test 25768 4 (by kernel_check_true)

private theorem tile25772 : Holds test 25772 25776 :=
  @tile test 25772 4 (by kernel_check_true)

private theorem tile25776 : Holds test 25776 25780 :=
  @tile test 25776 4 (by kernel_check_true)

private theorem tile25780 : Holds test 25780 25784 :=
  @tile test 25780 4 (by kernel_check_true)

private theorem tile25784 : Holds test 25784 25788 :=
  @tile test 25784 4 (by kernel_check_true)

private theorem tile25788 : Holds test 25788 25792 :=
  @tile test 25788 4 (by kernel_check_true)

private theorem tile25792 : Holds test 25792 25796 :=
  @tile test 25792 4 (by kernel_check_true)

private theorem tile25796 : Holds test 25796 25800 :=
  @tile test 25796 4 (by kernel_check_true)

private theorem tile25800 : Holds test 25800 25804 :=
  @tile test 25800 4 (by kernel_check_true)

private theorem tile25804 : Holds test 25804 25808 :=
  @tile test 25804 4 (by kernel_check_true)

private theorem tile25808 : Holds test 25808 25812 :=
  @tile test 25808 4 (by kernel_check_true)

private theorem tile25812 : Holds test 25812 25816 :=
  @tile test 25812 4 (by kernel_check_true)

private theorem tile25816 : Holds test 25816 25820 :=
  @tile test 25816 4 (by kernel_check_true)

private theorem tile25820 : Holds test 25820 25824 :=
  @tile test 25820 4 (by kernel_check_true)

private theorem tile25824 : Holds test 25824 25828 :=
  @tile test 25824 4 (by kernel_check_true)

private theorem tile25828 : Holds test 25828 25832 :=
  @tile test 25828 4 (by kernel_check_true)

private theorem tile25832 : Holds test 25832 25836 :=
  @tile test 25832 4 (by kernel_check_true)

private theorem tile25836 : Holds test 25836 25840 :=
  @tile test 25836 4 (by kernel_check_true)

private theorem tile25840 : Holds test 25840 25844 :=
  @tile test 25840 4 (by kernel_check_true)

private theorem tile25844 : Holds test 25844 25848 :=
  @tile test 25844 4 (by kernel_check_true)

private theorem tile25848 : Holds test 25848 25852 :=
  @tile test 25848 4 (by kernel_check_true)

private theorem tile25852 : Holds test 25852 25856 :=
  @tile test 25852 4 (by kernel_check_true)

theorem rows25600 : Holds test 25600 25856 :=
  (join (join (join (join (join (join tile25600 tile25604) (join tile25608 tile25612)) (join (join tile25616 tile25620) (join tile25624 tile25628))) (join (join (join tile25632 tile25636) (join tile25640 tile25644)) (join (join tile25648 tile25652) (join tile25656 tile25660)))) (join (join (join (join tile25664 tile25668) (join tile25672 tile25676)) (join (join tile25680 tile25684) (join tile25688 tile25692))) (join (join (join tile25696 tile25700) (join tile25704 tile25708)) (join (join tile25712 tile25716) (join tile25720 tile25724))))) (join (join (join (join (join tile25728 tile25732) (join tile25736 tile25740)) (join (join tile25744 tile25748) (join tile25752 tile25756))) (join (join (join tile25760 tile25764) (join tile25768 tile25772)) (join (join tile25776 tile25780) (join tile25784 tile25788)))) (join (join (join (join tile25792 tile25796) (join tile25800 tile25804)) (join (join tile25808 tile25812) (join tile25816 tile25820))) (join (join (join tile25824 tile25828) (join tile25832 tile25836)) (join (join tile25840 tile25844) (join tile25848 tile25852))))))

end Levine.RankThreeLowModel
