import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile15616 : Holds test 15616 15620 :=
  @tile test 15616 4 (by kernel_check_true)

private theorem tile15620 : Holds test 15620 15624 :=
  @tile test 15620 4 (by kernel_check_true)

private theorem tile15624 : Holds test 15624 15628 :=
  @tile test 15624 4 (by kernel_check_true)

private theorem tile15628 : Holds test 15628 15632 :=
  @tile test 15628 4 (by kernel_check_true)

private theorem tile15632 : Holds test 15632 15636 :=
  @tile test 15632 4 (by kernel_check_true)

private theorem tile15636 : Holds test 15636 15640 :=
  @tile test 15636 4 (by kernel_check_true)

private theorem tile15640 : Holds test 15640 15644 :=
  @tile test 15640 4 (by kernel_check_true)

private theorem tile15644 : Holds test 15644 15648 :=
  @tile test 15644 4 (by kernel_check_true)

private theorem tile15648 : Holds test 15648 15652 :=
  @tile test 15648 4 (by kernel_check_true)

private theorem tile15652 : Holds test 15652 15656 :=
  @tile test 15652 4 (by kernel_check_true)

private theorem tile15656 : Holds test 15656 15660 :=
  @tile test 15656 4 (by kernel_check_true)

private theorem tile15660 : Holds test 15660 15664 :=
  @tile test 15660 4 (by kernel_check_true)

private theorem tile15664 : Holds test 15664 15668 :=
  @tile test 15664 4 (by kernel_check_true)

private theorem tile15668 : Holds test 15668 15672 :=
  @tile test 15668 4 (by kernel_check_true)

private theorem tile15672 : Holds test 15672 15676 :=
  @tile test 15672 4 (by kernel_check_true)

private theorem tile15676 : Holds test 15676 15680 :=
  @tile test 15676 4 (by kernel_check_true)

private theorem tile15680 : Holds test 15680 15684 :=
  @tile test 15680 4 (by kernel_check_true)

private theorem tile15684 : Holds test 15684 15688 :=
  @tile test 15684 4 (by kernel_check_true)

private theorem tile15688 : Holds test 15688 15692 :=
  @tile test 15688 4 (by kernel_check_true)

private theorem tile15692 : Holds test 15692 15696 :=
  @tile test 15692 4 (by kernel_check_true)

private theorem tile15696 : Holds test 15696 15700 :=
  @tile test 15696 4 (by kernel_check_true)

private theorem tile15700 : Holds test 15700 15704 :=
  @tile test 15700 4 (by kernel_check_true)

private theorem tile15704 : Holds test 15704 15708 :=
  @tile test 15704 4 (by kernel_check_true)

private theorem tile15708 : Holds test 15708 15712 :=
  @tile test 15708 4 (by kernel_check_true)

private theorem tile15712 : Holds test 15712 15716 :=
  @tile test 15712 4 (by kernel_check_true)

private theorem tile15716 : Holds test 15716 15720 :=
  @tile test 15716 4 (by kernel_check_true)

private theorem tile15720 : Holds test 15720 15724 :=
  @tile test 15720 4 (by kernel_check_true)

private theorem tile15724 : Holds test 15724 15728 :=
  @tile test 15724 4 (by kernel_check_true)

private theorem tile15728 : Holds test 15728 15732 :=
  @tile test 15728 4 (by kernel_check_true)

private theorem tile15732 : Holds test 15732 15736 :=
  @tile test 15732 4 (by kernel_check_true)

private theorem tile15736 : Holds test 15736 15740 :=
  @tile test 15736 4 (by kernel_check_true)

private theorem tile15740 : Holds test 15740 15744 :=
  @tile test 15740 4 (by kernel_check_true)

private theorem tile15744 : Holds test 15744 15748 :=
  @tile test 15744 4 (by kernel_check_true)

private theorem tile15748 : Holds test 15748 15752 :=
  @tile test 15748 4 (by kernel_check_true)

private theorem tile15752 : Holds test 15752 15756 :=
  @tile test 15752 4 (by kernel_check_true)

private theorem tile15756 : Holds test 15756 15760 :=
  @tile test 15756 4 (by kernel_check_true)

private theorem tile15760 : Holds test 15760 15764 :=
  @tile test 15760 4 (by kernel_check_true)

private theorem tile15764 : Holds test 15764 15768 :=
  @tile test 15764 4 (by kernel_check_true)

private theorem tile15768 : Holds test 15768 15772 :=
  @tile test 15768 4 (by kernel_check_true)

private theorem tile15772 : Holds test 15772 15776 :=
  @tile test 15772 4 (by kernel_check_true)

private theorem tile15776 : Holds test 15776 15780 :=
  @tile test 15776 4 (by kernel_check_true)

private theorem tile15780 : Holds test 15780 15784 :=
  @tile test 15780 4 (by kernel_check_true)

private theorem tile15784 : Holds test 15784 15788 :=
  @tile test 15784 4 (by kernel_check_true)

private theorem tile15788 : Holds test 15788 15792 :=
  @tile test 15788 4 (by kernel_check_true)

private theorem tile15792 : Holds test 15792 15793 :=
  @tile test 15792 1 (by kernel_check_true)

private theorem tile15793 : Holds test 15793 15794 :=
  @tile test 15793 1 (by kernel_check_true)

private theorem tile15794 : Holds test 15794 15795 :=
  @tile test 15794 1 (by kernel_check_true)

private theorem tile15795 : Holds test 15795 15796 :=
  @tile test 15795 1 (by kernel_check_true)

private theorem tile15796 : Holds test 15796 15800 :=
  @tile test 15796 4 (by kernel_check_true)

private theorem tile15800 : Holds test 15800 15804 :=
  @tile test 15800 4 (by kernel_check_true)

private theorem tile15804 : Holds test 15804 15808 :=
  @tile test 15804 4 (by kernel_check_true)

private theorem tile15808 : Holds test 15808 15812 :=
  @tile test 15808 4 (by kernel_check_true)

private theorem tile15812 : Holds test 15812 15816 :=
  @tile test 15812 4 (by kernel_check_true)

private theorem tile15816 : Holds test 15816 15820 :=
  @tile test 15816 4 (by kernel_check_true)

private theorem tile15820 : Holds test 15820 15824 :=
  @tile test 15820 4 (by kernel_check_true)

private theorem tile15824 : Holds test 15824 15828 :=
  @tile test 15824 4 (by kernel_check_true)

private theorem tile15828 : Holds test 15828 15832 :=
  @tile test 15828 4 (by kernel_check_true)

private theorem tile15832 : Holds test 15832 15836 :=
  @tile test 15832 4 (by kernel_check_true)

private theorem tile15836 : Holds test 15836 15840 :=
  @tile test 15836 4 (by kernel_check_true)

private theorem tile15840 : Holds test 15840 15844 :=
  @tile test 15840 4 (by kernel_check_true)

private theorem tile15844 : Holds test 15844 15848 :=
  @tile test 15844 4 (by kernel_check_true)

private theorem tile15848 : Holds test 15848 15852 :=
  @tile test 15848 4 (by kernel_check_true)

private theorem tile15852 : Holds test 15852 15856 :=
  @tile test 15852 4 (by kernel_check_true)

private theorem tile15856 : Holds test 15856 15860 :=
  @tile test 15856 4 (by kernel_check_true)

private theorem tile15860 : Holds test 15860 15864 :=
  @tile test 15860 4 (by kernel_check_true)

private theorem tile15864 : Holds test 15864 15868 :=
  @tile test 15864 4 (by kernel_check_true)

private theorem tile15868 : Holds test 15868 15872 :=
  @tile test 15868 4 (by kernel_check_true)

theorem rows15616 : Holds test 15616 15872 :=
  (join (join (join (join (join (join tile15616 tile15620) (join tile15624 tile15628)) (join (join tile15632 tile15636) (join tile15640 tile15644))) (join (join (join tile15648 tile15652) (join tile15656 tile15660)) (join (join tile15664 tile15668) (join tile15672 tile15676)))) (join (join (join (join tile15680 tile15684) (join tile15688 tile15692)) (join (join tile15696 tile15700) (join tile15704 tile15708))) (join (join (join tile15712 tile15716) (join tile15720 tile15724)) (join (join tile15728 tile15732) (join tile15736 (join tile15740 tile15744)))))) (join (join (join (join (join tile15748 tile15752) (join tile15756 tile15760)) (join (join tile15764 tile15768) (join tile15772 tile15776))) (join (join (join tile15780 tile15784) (join tile15788 tile15792)) (join (join tile15793 tile15794) (join tile15795 (join tile15796 tile15800))))) (join (join (join (join tile15804 tile15808) (join tile15812 tile15816)) (join (join tile15820 tile15824) (join tile15828 tile15832))) (join (join (join tile15836 tile15840) (join tile15844 tile15848)) (join (join tile15852 tile15856) (join tile15860 (join tile15864 tile15868)))))))

end Levine.RankThreeLowModel
