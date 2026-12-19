import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile6656 : Holds test 6656 6660 :=
  @tile test 6656 4 (by kernel_check_true)

private theorem tile6660 : Holds test 6660 6664 :=
  @tile test 6660 4 (by kernel_check_true)

private theorem tile6664 : Holds test 6664 6668 :=
  @tile test 6664 4 (by kernel_check_true)

private theorem tile6668 : Holds test 6668 6672 :=
  @tile test 6668 4 (by kernel_check_true)

private theorem tile6672 : Holds test 6672 6676 :=
  @tile test 6672 4 (by kernel_check_true)

private theorem tile6676 : Holds test 6676 6680 :=
  @tile test 6676 4 (by kernel_check_true)

private theorem tile6680 : Holds test 6680 6684 :=
  @tile test 6680 4 (by kernel_check_true)

private theorem tile6684 : Holds test 6684 6688 :=
  @tile test 6684 4 (by kernel_check_true)

private theorem tile6688 : Holds test 6688 6692 :=
  @tile test 6688 4 (by kernel_check_true)

private theorem tile6692 : Holds test 6692 6696 :=
  @tile test 6692 4 (by kernel_check_true)

private theorem tile6696 : Holds test 6696 6700 :=
  @tile test 6696 4 (by kernel_check_true)

private theorem tile6700 : Holds test 6700 6704 :=
  @tile test 6700 4 (by kernel_check_true)

private theorem tile6704 : Holds test 6704 6708 :=
  @tile test 6704 4 (by kernel_check_true)

private theorem tile6708 : Holds test 6708 6712 :=
  @tile test 6708 4 (by kernel_check_true)

private theorem tile6712 : Holds test 6712 6716 :=
  @tile test 6712 4 (by kernel_check_true)

private theorem tile6716 : Holds test 6716 6720 :=
  @tile test 6716 4 (by kernel_check_true)

private theorem tile6720 : Holds test 6720 6724 :=
  @tile test 6720 4 (by kernel_check_true)

private theorem tile6724 : Holds test 6724 6728 :=
  @tile test 6724 4 (by kernel_check_true)

private theorem tile6728 : Holds test 6728 6732 :=
  @tile test 6728 4 (by kernel_check_true)

private theorem tile6732 : Holds test 6732 6736 :=
  @tile test 6732 4 (by kernel_check_true)

private theorem tile6736 : Holds test 6736 6740 :=
  @tile test 6736 4 (by kernel_check_true)

private theorem tile6740 : Holds test 6740 6744 :=
  @tile test 6740 4 (by kernel_check_true)

private theorem tile6744 : Holds test 6744 6748 :=
  @tile test 6744 4 (by kernel_check_true)

private theorem tile6748 : Holds test 6748 6752 :=
  @tile test 6748 4 (by kernel_check_true)

private theorem tile6752 : Holds test 6752 6756 :=
  @tile test 6752 4 (by kernel_check_true)

private theorem tile6756 : Holds test 6756 6760 :=
  @tile test 6756 4 (by kernel_check_true)

private theorem tile6760 : Holds test 6760 6764 :=
  @tile test 6760 4 (by kernel_check_true)

private theorem tile6764 : Holds test 6764 6768 :=
  @tile test 6764 4 (by kernel_check_true)

private theorem tile6768 : Holds test 6768 6772 :=
  @tile test 6768 4 (by kernel_check_true)

private theorem tile6772 : Holds test 6772 6776 :=
  @tile test 6772 4 (by kernel_check_true)

private theorem tile6776 : Holds test 6776 6780 :=
  @tile test 6776 4 (by kernel_check_true)

private theorem tile6780 : Holds test 6780 6784 :=
  @tile test 6780 4 (by kernel_check_true)

private theorem tile6784 : Holds test 6784 6788 :=
  @tile test 6784 4 (by kernel_check_true)

private theorem tile6788 : Holds test 6788 6792 :=
  @tile test 6788 4 (by kernel_check_true)

private theorem tile6792 : Holds test 6792 6796 :=
  @tile test 6792 4 (by kernel_check_true)

private theorem tile6796 : Holds test 6796 6800 :=
  @tile test 6796 4 (by kernel_check_true)

private theorem tile6800 : Holds test 6800 6804 :=
  @tile test 6800 4 (by kernel_check_true)

private theorem tile6804 : Holds test 6804 6808 :=
  @tile test 6804 4 (by kernel_check_true)

private theorem tile6808 : Holds test 6808 6812 :=
  @tile test 6808 4 (by kernel_check_true)

private theorem tile6812 : Holds test 6812 6816 :=
  @tile test 6812 4 (by kernel_check_true)

private theorem tile6816 : Holds test 6816 6820 :=
  @tile test 6816 4 (by kernel_check_true)

private theorem tile6820 : Holds test 6820 6824 :=
  @tile test 6820 4 (by kernel_check_true)

private theorem tile6824 : Holds test 6824 6828 :=
  @tile test 6824 4 (by kernel_check_true)

private theorem tile6828 : Holds test 6828 6832 :=
  @tile test 6828 4 (by kernel_check_true)

private theorem tile6832 : Holds test 6832 6836 :=
  @tile test 6832 4 (by kernel_check_true)

private theorem tile6836 : Holds test 6836 6840 :=
  @tile test 6836 4 (by kernel_check_true)

private theorem tile6840 : Holds test 6840 6844 :=
  @tile test 6840 4 (by kernel_check_true)

private theorem tile6844 : Holds test 6844 6848 :=
  @tile test 6844 4 (by kernel_check_true)

private theorem tile6848 : Holds test 6848 6852 :=
  @tile test 6848 4 (by kernel_check_true)

private theorem tile6852 : Holds test 6852 6856 :=
  @tile test 6852 4 (by kernel_check_true)

private theorem tile6856 : Holds test 6856 6860 :=
  @tile test 6856 4 (by kernel_check_true)

private theorem tile6860 : Holds test 6860 6864 :=
  @tile test 6860 4 (by kernel_check_true)

private theorem tile6864 : Holds test 6864 6868 :=
  @tile test 6864 4 (by kernel_check_true)

private theorem tile6868 : Holds test 6868 6872 :=
  @tile test 6868 4 (by kernel_check_true)

private theorem tile6872 : Holds test 6872 6876 :=
  @tile test 6872 4 (by kernel_check_true)

private theorem tile6876 : Holds test 6876 6880 :=
  @tile test 6876 4 (by kernel_check_true)

private theorem tile6880 : Holds test 6880 6884 :=
  @tile test 6880 4 (by kernel_check_true)

private theorem tile6884 : Holds test 6884 6888 :=
  @tile test 6884 4 (by kernel_check_true)

private theorem tile6888 : Holds test 6888 6892 :=
  @tile test 6888 4 (by kernel_check_true)

private theorem tile6892 : Holds test 6892 6896 :=
  @tile test 6892 4 (by kernel_check_true)

private theorem tile6896 : Holds test 6896 6900 :=
  @tile test 6896 4 (by kernel_check_true)

private theorem tile6900 : Holds test 6900 6904 :=
  @tile test 6900 4 (by kernel_check_true)

private theorem tile6904 : Holds test 6904 6908 :=
  @tile test 6904 4 (by kernel_check_true)

private theorem tile6908 : Holds test 6908 6912 :=
  @tile test 6908 4 (by kernel_check_true)

theorem rows6656 : Holds test 6656 6912 :=
  (join (join (join (join (join (join tile6656 tile6660) (join tile6664 tile6668)) (join (join tile6672 tile6676) (join tile6680 tile6684))) (join (join (join tile6688 tile6692) (join tile6696 tile6700)) (join (join tile6704 tile6708) (join tile6712 tile6716)))) (join (join (join (join tile6720 tile6724) (join tile6728 tile6732)) (join (join tile6736 tile6740) (join tile6744 tile6748))) (join (join (join tile6752 tile6756) (join tile6760 tile6764)) (join (join tile6768 tile6772) (join tile6776 tile6780))))) (join (join (join (join (join tile6784 tile6788) (join tile6792 tile6796)) (join (join tile6800 tile6804) (join tile6808 tile6812))) (join (join (join tile6816 tile6820) (join tile6824 tile6828)) (join (join tile6832 tile6836) (join tile6840 tile6844)))) (join (join (join (join tile6848 tile6852) (join tile6856 tile6860)) (join (join tile6864 tile6868) (join tile6872 tile6876))) (join (join (join tile6880 tile6884) (join tile6888 tile6892)) (join (join tile6896 tile6900) (join tile6904 tile6908))))))

end Levine.RankThreeLowModel
