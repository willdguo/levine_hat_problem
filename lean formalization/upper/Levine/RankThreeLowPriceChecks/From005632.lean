import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile5632 : Holds test 5632 5636 :=
  @tile test 5632 4 (by kernel_check_true)

private theorem tile5636 : Holds test 5636 5640 :=
  @tile test 5636 4 (by kernel_check_true)

private theorem tile5640 : Holds test 5640 5644 :=
  @tile test 5640 4 (by kernel_check_true)

private theorem tile5644 : Holds test 5644 5648 :=
  @tile test 5644 4 (by kernel_check_true)

private theorem tile5648 : Holds test 5648 5652 :=
  @tile test 5648 4 (by kernel_check_true)

private theorem tile5652 : Holds test 5652 5656 :=
  @tile test 5652 4 (by kernel_check_true)

private theorem tile5656 : Holds test 5656 5660 :=
  @tile test 5656 4 (by kernel_check_true)

private theorem tile5660 : Holds test 5660 5664 :=
  @tile test 5660 4 (by kernel_check_true)

private theorem tile5664 : Holds test 5664 5668 :=
  @tile test 5664 4 (by kernel_check_true)

private theorem tile5668 : Holds test 5668 5672 :=
  @tile test 5668 4 (by kernel_check_true)

private theorem tile5672 : Holds test 5672 5676 :=
  @tile test 5672 4 (by kernel_check_true)

private theorem tile5676 : Holds test 5676 5680 :=
  @tile test 5676 4 (by kernel_check_true)

private theorem tile5680 : Holds test 5680 5684 :=
  @tile test 5680 4 (by kernel_check_true)

private theorem tile5684 : Holds test 5684 5688 :=
  @tile test 5684 4 (by kernel_check_true)

private theorem tile5688 : Holds test 5688 5692 :=
  @tile test 5688 4 (by kernel_check_true)

private theorem tile5692 : Holds test 5692 5696 :=
  @tile test 5692 4 (by kernel_check_true)

private theorem tile5696 : Holds test 5696 5700 :=
  @tile test 5696 4 (by kernel_check_true)

private theorem tile5700 : Holds test 5700 5704 :=
  @tile test 5700 4 (by kernel_check_true)

private theorem tile5704 : Holds test 5704 5708 :=
  @tile test 5704 4 (by kernel_check_true)

private theorem tile5708 : Holds test 5708 5712 :=
  @tile test 5708 4 (by kernel_check_true)

private theorem tile5712 : Holds test 5712 5716 :=
  @tile test 5712 4 (by kernel_check_true)

private theorem tile5716 : Holds test 5716 5720 :=
  @tile test 5716 4 (by kernel_check_true)

private theorem tile5720 : Holds test 5720 5724 :=
  @tile test 5720 4 (by kernel_check_true)

private theorem tile5724 : Holds test 5724 5728 :=
  @tile test 5724 4 (by kernel_check_true)

private theorem tile5728 : Holds test 5728 5732 :=
  @tile test 5728 4 (by kernel_check_true)

private theorem tile5732 : Holds test 5732 5736 :=
  @tile test 5732 4 (by kernel_check_true)

private theorem tile5736 : Holds test 5736 5740 :=
  @tile test 5736 4 (by kernel_check_true)

private theorem tile5740 : Holds test 5740 5744 :=
  @tile test 5740 4 (by kernel_check_true)

private theorem tile5744 : Holds test 5744 5748 :=
  @tile test 5744 4 (by kernel_check_true)

private theorem tile5748 : Holds test 5748 5752 :=
  @tile test 5748 4 (by kernel_check_true)

private theorem tile5752 : Holds test 5752 5756 :=
  @tile test 5752 4 (by kernel_check_true)

private theorem tile5756 : Holds test 5756 5760 :=
  @tile test 5756 4 (by kernel_check_true)

private theorem tile5760 : Holds test 5760 5764 :=
  @tile test 5760 4 (by kernel_check_true)

private theorem tile5764 : Holds test 5764 5768 :=
  @tile test 5764 4 (by kernel_check_true)

private theorem tile5768 : Holds test 5768 5772 :=
  @tile test 5768 4 (by kernel_check_true)

private theorem tile5772 : Holds test 5772 5776 :=
  @tile test 5772 4 (by kernel_check_true)

private theorem tile5776 : Holds test 5776 5780 :=
  @tile test 5776 4 (by kernel_check_true)

private theorem tile5780 : Holds test 5780 5784 :=
  @tile test 5780 4 (by kernel_check_true)

private theorem tile5784 : Holds test 5784 5788 :=
  @tile test 5784 4 (by kernel_check_true)

private theorem tile5788 : Holds test 5788 5792 :=
  @tile test 5788 4 (by kernel_check_true)

private theorem tile5792 : Holds test 5792 5796 :=
  @tile test 5792 4 (by kernel_check_true)

private theorem tile5796 : Holds test 5796 5800 :=
  @tile test 5796 4 (by kernel_check_true)

private theorem tile5800 : Holds test 5800 5804 :=
  @tile test 5800 4 (by kernel_check_true)

private theorem tile5804 : Holds test 5804 5808 :=
  @tile test 5804 4 (by kernel_check_true)

private theorem tile5808 : Holds test 5808 5812 :=
  @tile test 5808 4 (by kernel_check_true)

private theorem tile5812 : Holds test 5812 5816 :=
  @tile test 5812 4 (by kernel_check_true)

private theorem tile5816 : Holds test 5816 5820 :=
  @tile test 5816 4 (by kernel_check_true)

private theorem tile5820 : Holds test 5820 5824 :=
  @tile test 5820 4 (by kernel_check_true)

private theorem tile5824 : Holds test 5824 5828 :=
  @tile test 5824 4 (by kernel_check_true)

private theorem tile5828 : Holds test 5828 5832 :=
  @tile test 5828 4 (by kernel_check_true)

private theorem tile5832 : Holds test 5832 5836 :=
  @tile test 5832 4 (by kernel_check_true)

private theorem tile5836 : Holds test 5836 5840 :=
  @tile test 5836 4 (by kernel_check_true)

private theorem tile5840 : Holds test 5840 5844 :=
  @tile test 5840 4 (by kernel_check_true)

private theorem tile5844 : Holds test 5844 5848 :=
  @tile test 5844 4 (by kernel_check_true)

private theorem tile5848 : Holds test 5848 5852 :=
  @tile test 5848 4 (by kernel_check_true)

private theorem tile5852 : Holds test 5852 5856 :=
  @tile test 5852 4 (by kernel_check_true)

private theorem tile5856 : Holds test 5856 5860 :=
  @tile test 5856 4 (by kernel_check_true)

private theorem tile5860 : Holds test 5860 5864 :=
  @tile test 5860 4 (by kernel_check_true)

private theorem tile5864 : Holds test 5864 5868 :=
  @tile test 5864 4 (by kernel_check_true)

private theorem tile5868 : Holds test 5868 5872 :=
  @tile test 5868 4 (by kernel_check_true)

private theorem tile5872 : Holds test 5872 5876 :=
  @tile test 5872 4 (by kernel_check_true)

private theorem tile5876 : Holds test 5876 5880 :=
  @tile test 5876 4 (by kernel_check_true)

private theorem tile5880 : Holds test 5880 5884 :=
  @tile test 5880 4 (by kernel_check_true)

private theorem tile5884 : Holds test 5884 5888 :=
  @tile test 5884 4 (by kernel_check_true)

theorem rows5632 : Holds test 5632 5888 :=
  (join (join (join (join (join (join tile5632 tile5636) (join tile5640 tile5644)) (join (join tile5648 tile5652) (join tile5656 tile5660))) (join (join (join tile5664 tile5668) (join tile5672 tile5676)) (join (join tile5680 tile5684) (join tile5688 tile5692)))) (join (join (join (join tile5696 tile5700) (join tile5704 tile5708)) (join (join tile5712 tile5716) (join tile5720 tile5724))) (join (join (join tile5728 tile5732) (join tile5736 tile5740)) (join (join tile5744 tile5748) (join tile5752 tile5756))))) (join (join (join (join (join tile5760 tile5764) (join tile5768 tile5772)) (join (join tile5776 tile5780) (join tile5784 tile5788))) (join (join (join tile5792 tile5796) (join tile5800 tile5804)) (join (join tile5808 tile5812) (join tile5816 tile5820)))) (join (join (join (join tile5824 tile5828) (join tile5832 tile5836)) (join (join tile5840 tile5844) (join tile5848 tile5852))) (join (join (join tile5856 tile5860) (join tile5864 tile5868)) (join (join tile5872 tile5876) (join tile5880 tile5884))))))

end Levine.RankThreeLowModel
