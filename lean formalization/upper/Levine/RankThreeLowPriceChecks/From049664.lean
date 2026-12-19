import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile49664 : Holds test 49664 49668 :=
  @tile test 49664 4 (by kernel_check_true)

private theorem tile49668 : Holds test 49668 49672 :=
  @tile test 49668 4 (by kernel_check_true)

private theorem tile49672 : Holds test 49672 49676 :=
  @tile test 49672 4 (by kernel_check_true)

private theorem tile49676 : Holds test 49676 49680 :=
  @tile test 49676 4 (by kernel_check_true)

private theorem tile49680 : Holds test 49680 49684 :=
  @tile test 49680 4 (by kernel_check_true)

private theorem tile49684 : Holds test 49684 49688 :=
  @tile test 49684 4 (by kernel_check_true)

private theorem tile49688 : Holds test 49688 49692 :=
  @tile test 49688 4 (by kernel_check_true)

private theorem tile49692 : Holds test 49692 49696 :=
  @tile test 49692 4 (by kernel_check_true)

private theorem tile49696 : Holds test 49696 49700 :=
  @tile test 49696 4 (by kernel_check_true)

private theorem tile49700 : Holds test 49700 49704 :=
  @tile test 49700 4 (by kernel_check_true)

private theorem tile49704 : Holds test 49704 49708 :=
  @tile test 49704 4 (by kernel_check_true)

private theorem tile49708 : Holds test 49708 49712 :=
  @tile test 49708 4 (by kernel_check_true)

private theorem tile49712 : Holds test 49712 49716 :=
  @tile test 49712 4 (by kernel_check_true)

private theorem tile49716 : Holds test 49716 49720 :=
  @tile test 49716 4 (by kernel_check_true)

private theorem tile49720 : Holds test 49720 49724 :=
  @tile test 49720 4 (by kernel_check_true)

private theorem tile49724 : Holds test 49724 49728 :=
  @tile test 49724 4 (by kernel_check_true)

private theorem tile49728 : Holds test 49728 49732 :=
  @tile test 49728 4 (by kernel_check_true)

private theorem tile49732 : Holds test 49732 49736 :=
  @tile test 49732 4 (by kernel_check_true)

private theorem tile49736 : Holds test 49736 49740 :=
  @tile test 49736 4 (by kernel_check_true)

private theorem tile49740 : Holds test 49740 49744 :=
  @tile test 49740 4 (by kernel_check_true)

private theorem tile49744 : Holds test 49744 49748 :=
  @tile test 49744 4 (by kernel_check_true)

private theorem tile49748 : Holds test 49748 49752 :=
  @tile test 49748 4 (by kernel_check_true)

private theorem tile49752 : Holds test 49752 49756 :=
  @tile test 49752 4 (by kernel_check_true)

private theorem tile49756 : Holds test 49756 49760 :=
  @tile test 49756 4 (by kernel_check_true)

private theorem tile49760 : Holds test 49760 49764 :=
  @tile test 49760 4 (by kernel_check_true)

private theorem tile49764 : Holds test 49764 49768 :=
  @tile test 49764 4 (by kernel_check_true)

private theorem tile49768 : Holds test 49768 49772 :=
  @tile test 49768 4 (by kernel_check_true)

private theorem tile49772 : Holds test 49772 49776 :=
  @tile test 49772 4 (by kernel_check_true)

private theorem tile49776 : Holds test 49776 49780 :=
  @tile test 49776 4 (by kernel_check_true)

private theorem tile49780 : Holds test 49780 49784 :=
  @tile test 49780 4 (by kernel_check_true)

private theorem tile49784 : Holds test 49784 49788 :=
  @tile test 49784 4 (by kernel_check_true)

private theorem tile49788 : Holds test 49788 49792 :=
  @tile test 49788 4 (by kernel_check_true)

private theorem tile49792 : Holds test 49792 49796 :=
  @tile test 49792 4 (by kernel_check_true)

private theorem tile49796 : Holds test 49796 49800 :=
  @tile test 49796 4 (by kernel_check_true)

private theorem tile49800 : Holds test 49800 49804 :=
  @tile test 49800 4 (by kernel_check_true)

private theorem tile49804 : Holds test 49804 49808 :=
  @tile test 49804 4 (by kernel_check_true)

private theorem tile49808 : Holds test 49808 49812 :=
  @tile test 49808 4 (by kernel_check_true)

private theorem tile49812 : Holds test 49812 49816 :=
  @tile test 49812 4 (by kernel_check_true)

private theorem tile49816 : Holds test 49816 49820 :=
  @tile test 49816 4 (by kernel_check_true)

private theorem tile49820 : Holds test 49820 49824 :=
  @tile test 49820 4 (by kernel_check_true)

private theorem tile49824 : Holds test 49824 49828 :=
  @tile test 49824 4 (by kernel_check_true)

private theorem tile49828 : Holds test 49828 49832 :=
  @tile test 49828 4 (by kernel_check_true)

private theorem tile49832 : Holds test 49832 49836 :=
  @tile test 49832 4 (by kernel_check_true)

private theorem tile49836 : Holds test 49836 49840 :=
  @tile test 49836 4 (by kernel_check_true)

private theorem tile49840 : Holds test 49840 49844 :=
  @tile test 49840 4 (by kernel_check_true)

private theorem tile49844 : Holds test 49844 49848 :=
  @tile test 49844 4 (by kernel_check_true)

private theorem tile49848 : Holds test 49848 49852 :=
  @tile test 49848 4 (by kernel_check_true)

private theorem tile49852 : Holds test 49852 49856 :=
  @tile test 49852 4 (by kernel_check_true)

private theorem tile49856 : Holds test 49856 49860 :=
  @tile test 49856 4 (by kernel_check_true)

private theorem tile49860 : Holds test 49860 49864 :=
  @tile test 49860 4 (by kernel_check_true)

private theorem tile49864 : Holds test 49864 49868 :=
  @tile test 49864 4 (by kernel_check_true)

private theorem tile49868 : Holds test 49868 49872 :=
  @tile test 49868 4 (by kernel_check_true)

private theorem tile49872 : Holds test 49872 49876 :=
  @tile test 49872 4 (by kernel_check_true)

private theorem tile49876 : Holds test 49876 49880 :=
  @tile test 49876 4 (by kernel_check_true)

private theorem tile49880 : Holds test 49880 49884 :=
  @tile test 49880 4 (by kernel_check_true)

private theorem tile49884 : Holds test 49884 49888 :=
  @tile test 49884 4 (by kernel_check_true)

private theorem tile49888 : Holds test 49888 49892 :=
  @tile test 49888 4 (by kernel_check_true)

private theorem tile49892 : Holds test 49892 49896 :=
  @tile test 49892 4 (by kernel_check_true)

private theorem tile49896 : Holds test 49896 49900 :=
  @tile test 49896 4 (by kernel_check_true)

private theorem tile49900 : Holds test 49900 49904 :=
  @tile test 49900 4 (by kernel_check_true)

private theorem tile49904 : Holds test 49904 49908 :=
  @tile test 49904 4 (by kernel_check_true)

private theorem tile49908 : Holds test 49908 49912 :=
  @tile test 49908 4 (by kernel_check_true)

private theorem tile49912 : Holds test 49912 49916 :=
  @tile test 49912 4 (by kernel_check_true)

private theorem tile49916 : Holds test 49916 49920 :=
  @tile test 49916 4 (by kernel_check_true)

theorem rows49664 : Holds test 49664 49920 :=
  (join (join (join (join (join (join tile49664 tile49668) (join tile49672 tile49676)) (join (join tile49680 tile49684) (join tile49688 tile49692))) (join (join (join tile49696 tile49700) (join tile49704 tile49708)) (join (join tile49712 tile49716) (join tile49720 tile49724)))) (join (join (join (join tile49728 tile49732) (join tile49736 tile49740)) (join (join tile49744 tile49748) (join tile49752 tile49756))) (join (join (join tile49760 tile49764) (join tile49768 tile49772)) (join (join tile49776 tile49780) (join tile49784 tile49788))))) (join (join (join (join (join tile49792 tile49796) (join tile49800 tile49804)) (join (join tile49808 tile49812) (join tile49816 tile49820))) (join (join (join tile49824 tile49828) (join tile49832 tile49836)) (join (join tile49840 tile49844) (join tile49848 tile49852)))) (join (join (join (join tile49856 tile49860) (join tile49864 tile49868)) (join (join tile49872 tile49876) (join tile49880 tile49884))) (join (join (join tile49888 tile49892) (join tile49896 tile49900)) (join (join tile49904 tile49908) (join tile49912 tile49916))))))

end Levine.RankThreeLowModel
