import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile16640 : Holds test 16640 16644 :=
  @tile test 16640 4 (by kernel_check_true)

private theorem tile16644 : Holds test 16644 16648 :=
  @tile test 16644 4 (by kernel_check_true)

private theorem tile16648 : Holds test 16648 16652 :=
  @tile test 16648 4 (by kernel_check_true)

private theorem tile16652 : Holds test 16652 16656 :=
  @tile test 16652 4 (by kernel_check_true)

private theorem tile16656 : Holds test 16656 16660 :=
  @tile test 16656 4 (by kernel_check_true)

private theorem tile16660 : Holds test 16660 16664 :=
  @tile test 16660 4 (by kernel_check_true)

private theorem tile16664 : Holds test 16664 16668 :=
  @tile test 16664 4 (by kernel_check_true)

private theorem tile16668 : Holds test 16668 16672 :=
  @tile test 16668 4 (by kernel_check_true)

private theorem tile16672 : Holds test 16672 16676 :=
  @tile test 16672 4 (by kernel_check_true)

private theorem tile16676 : Holds test 16676 16680 :=
  @tile test 16676 4 (by kernel_check_true)

private theorem tile16680 : Holds test 16680 16684 :=
  @tile test 16680 4 (by kernel_check_true)

private theorem tile16684 : Holds test 16684 16688 :=
  @tile test 16684 4 (by kernel_check_true)

private theorem tile16688 : Holds test 16688 16692 :=
  @tile test 16688 4 (by kernel_check_true)

private theorem tile16692 : Holds test 16692 16696 :=
  @tile test 16692 4 (by kernel_check_true)

private theorem tile16696 : Holds test 16696 16700 :=
  @tile test 16696 4 (by kernel_check_true)

private theorem tile16700 : Holds test 16700 16704 :=
  @tile test 16700 4 (by kernel_check_true)

private theorem tile16704 : Holds test 16704 16708 :=
  @tile test 16704 4 (by kernel_check_true)

private theorem tile16708 : Holds test 16708 16712 :=
  @tile test 16708 4 (by kernel_check_true)

private theorem tile16712 : Holds test 16712 16716 :=
  @tile test 16712 4 (by kernel_check_true)

private theorem tile16716 : Holds test 16716 16720 :=
  @tile test 16716 4 (by kernel_check_true)

private theorem tile16720 : Holds test 16720 16724 :=
  @tile test 16720 4 (by kernel_check_true)

private theorem tile16724 : Holds test 16724 16728 :=
  @tile test 16724 4 (by kernel_check_true)

private theorem tile16728 : Holds test 16728 16732 :=
  @tile test 16728 4 (by kernel_check_true)

private theorem tile16732 : Holds test 16732 16736 :=
  @tile test 16732 4 (by kernel_check_true)

private theorem tile16736 : Holds test 16736 16740 :=
  @tile test 16736 4 (by kernel_check_true)

private theorem tile16740 : Holds test 16740 16744 :=
  @tile test 16740 4 (by kernel_check_true)

private theorem tile16744 : Holds test 16744 16748 :=
  @tile test 16744 4 (by kernel_check_true)

private theorem tile16748 : Holds test 16748 16752 :=
  @tile test 16748 4 (by kernel_check_true)

private theorem tile16752 : Holds test 16752 16756 :=
  @tile test 16752 4 (by kernel_check_true)

private theorem tile16756 : Holds test 16756 16760 :=
  @tile test 16756 4 (by kernel_check_true)

private theorem tile16760 : Holds test 16760 16764 :=
  @tile test 16760 4 (by kernel_check_true)

private theorem tile16764 : Holds test 16764 16768 :=
  @tile test 16764 4 (by kernel_check_true)

private theorem tile16768 : Holds test 16768 16772 :=
  @tile test 16768 4 (by kernel_check_true)

private theorem tile16772 : Holds test 16772 16776 :=
  @tile test 16772 4 (by kernel_check_true)

private theorem tile16776 : Holds test 16776 16780 :=
  @tile test 16776 4 (by kernel_check_true)

private theorem tile16780 : Holds test 16780 16784 :=
  @tile test 16780 4 (by kernel_check_true)

private theorem tile16784 : Holds test 16784 16788 :=
  @tile test 16784 4 (by kernel_check_true)

private theorem tile16788 : Holds test 16788 16792 :=
  @tile test 16788 4 (by kernel_check_true)

private theorem tile16792 : Holds test 16792 16796 :=
  @tile test 16792 4 (by kernel_check_true)

private theorem tile16796 : Holds test 16796 16800 :=
  @tile test 16796 4 (by kernel_check_true)

private theorem tile16800 : Holds test 16800 16804 :=
  @tile test 16800 4 (by kernel_check_true)

private theorem tile16804 : Holds test 16804 16808 :=
  @tile test 16804 4 (by kernel_check_true)

private theorem tile16808 : Holds test 16808 16812 :=
  @tile test 16808 4 (by kernel_check_true)

private theorem tile16812 : Holds test 16812 16816 :=
  @tile test 16812 4 (by kernel_check_true)

private theorem tile16816 : Holds test 16816 16820 :=
  @tile test 16816 4 (by kernel_check_true)

private theorem tile16820 : Holds test 16820 16824 :=
  @tile test 16820 4 (by kernel_check_true)

private theorem tile16824 : Holds test 16824 16828 :=
  @tile test 16824 4 (by kernel_check_true)

private theorem tile16828 : Holds test 16828 16832 :=
  @tile test 16828 4 (by kernel_check_true)

private theorem tile16832 : Holds test 16832 16836 :=
  @tile test 16832 4 (by kernel_check_true)

private theorem tile16836 : Holds test 16836 16840 :=
  @tile test 16836 4 (by kernel_check_true)

private theorem tile16840 : Holds test 16840 16844 :=
  @tile test 16840 4 (by kernel_check_true)

private theorem tile16844 : Holds test 16844 16848 :=
  @tile test 16844 4 (by kernel_check_true)

private theorem tile16848 : Holds test 16848 16852 :=
  @tile test 16848 4 (by kernel_check_true)

private theorem tile16852 : Holds test 16852 16856 :=
  @tile test 16852 4 (by kernel_check_true)

private theorem tile16856 : Holds test 16856 16860 :=
  @tile test 16856 4 (by kernel_check_true)

private theorem tile16860 : Holds test 16860 16864 :=
  @tile test 16860 4 (by kernel_check_true)

private theorem tile16864 : Holds test 16864 16868 :=
  @tile test 16864 4 (by kernel_check_true)

private theorem tile16868 : Holds test 16868 16872 :=
  @tile test 16868 4 (by kernel_check_true)

private theorem tile16872 : Holds test 16872 16876 :=
  @tile test 16872 4 (by kernel_check_true)

private theorem tile16876 : Holds test 16876 16880 :=
  @tile test 16876 4 (by kernel_check_true)

private theorem tile16880 : Holds test 16880 16884 :=
  @tile test 16880 4 (by kernel_check_true)

private theorem tile16884 : Holds test 16884 16888 :=
  @tile test 16884 4 (by kernel_check_true)

private theorem tile16888 : Holds test 16888 16892 :=
  @tile test 16888 4 (by kernel_check_true)

private theorem tile16892 : Holds test 16892 16896 :=
  @tile test 16892 4 (by kernel_check_true)

theorem rows16640 : Holds test 16640 16896 :=
  (join (join (join (join (join (join tile16640 tile16644) (join tile16648 tile16652)) (join (join tile16656 tile16660) (join tile16664 tile16668))) (join (join (join tile16672 tile16676) (join tile16680 tile16684)) (join (join tile16688 tile16692) (join tile16696 tile16700)))) (join (join (join (join tile16704 tile16708) (join tile16712 tile16716)) (join (join tile16720 tile16724) (join tile16728 tile16732))) (join (join (join tile16736 tile16740) (join tile16744 tile16748)) (join (join tile16752 tile16756) (join tile16760 tile16764))))) (join (join (join (join (join tile16768 tile16772) (join tile16776 tile16780)) (join (join tile16784 tile16788) (join tile16792 tile16796))) (join (join (join tile16800 tile16804) (join tile16808 tile16812)) (join (join tile16816 tile16820) (join tile16824 tile16828)))) (join (join (join (join tile16832 tile16836) (join tile16840 tile16844)) (join (join tile16848 tile16852) (join tile16856 tile16860))) (join (join (join tile16864 tile16868) (join tile16872 tile16876)) (join (join tile16880 tile16884) (join tile16888 tile16892))))))

end Levine.RankThreeLowModel
