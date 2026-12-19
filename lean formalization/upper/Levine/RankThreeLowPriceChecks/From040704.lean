import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile40704 : Holds test 40704 40708 :=
  @tile test 40704 4 (by kernel_check_true)

private theorem tile40708 : Holds test 40708 40712 :=
  @tile test 40708 4 (by kernel_check_true)

private theorem tile40712 : Holds test 40712 40716 :=
  @tile test 40712 4 (by kernel_check_true)

private theorem tile40716 : Holds test 40716 40720 :=
  @tile test 40716 4 (by kernel_check_true)

private theorem tile40720 : Holds test 40720 40724 :=
  @tile test 40720 4 (by kernel_check_true)

private theorem tile40724 : Holds test 40724 40728 :=
  @tile test 40724 4 (by kernel_check_true)

private theorem tile40728 : Holds test 40728 40732 :=
  @tile test 40728 4 (by kernel_check_true)

private theorem tile40732 : Holds test 40732 40736 :=
  @tile test 40732 4 (by kernel_check_true)

private theorem tile40736 : Holds test 40736 40740 :=
  @tile test 40736 4 (by kernel_check_true)

private theorem tile40740 : Holds test 40740 40744 :=
  @tile test 40740 4 (by kernel_check_true)

private theorem tile40744 : Holds test 40744 40748 :=
  @tile test 40744 4 (by kernel_check_true)

private theorem tile40748 : Holds test 40748 40752 :=
  @tile test 40748 4 (by kernel_check_true)

private theorem tile40752 : Holds test 40752 40756 :=
  @tile test 40752 4 (by kernel_check_true)

private theorem tile40756 : Holds test 40756 40760 :=
  @tile test 40756 4 (by kernel_check_true)

private theorem tile40760 : Holds test 40760 40764 :=
  @tile test 40760 4 (by kernel_check_true)

private theorem tile40764 : Holds test 40764 40768 :=
  @tile test 40764 4 (by kernel_check_true)

private theorem tile40768 : Holds test 40768 40772 :=
  @tile test 40768 4 (by kernel_check_true)

private theorem tile40772 : Holds test 40772 40776 :=
  @tile test 40772 4 (by kernel_check_true)

private theorem tile40776 : Holds test 40776 40780 :=
  @tile test 40776 4 (by kernel_check_true)

private theorem tile40780 : Holds test 40780 40784 :=
  @tile test 40780 4 (by kernel_check_true)

private theorem tile40784 : Holds test 40784 40788 :=
  @tile test 40784 4 (by kernel_check_true)

private theorem tile40788 : Holds test 40788 40792 :=
  @tile test 40788 4 (by kernel_check_true)

private theorem tile40792 : Holds test 40792 40796 :=
  @tile test 40792 4 (by kernel_check_true)

private theorem tile40796 : Holds test 40796 40800 :=
  @tile test 40796 4 (by kernel_check_true)

private theorem tile40800 : Holds test 40800 40804 :=
  @tile test 40800 4 (by kernel_check_true)

private theorem tile40804 : Holds test 40804 40808 :=
  @tile test 40804 4 (by kernel_check_true)

private theorem tile40808 : Holds test 40808 40812 :=
  @tile test 40808 4 (by kernel_check_true)

private theorem tile40812 : Holds test 40812 40816 :=
  @tile test 40812 4 (by kernel_check_true)

private theorem tile40816 : Holds test 40816 40820 :=
  @tile test 40816 4 (by kernel_check_true)

private theorem tile40820 : Holds test 40820 40824 :=
  @tile test 40820 4 (by kernel_check_true)

private theorem tile40824 : Holds test 40824 40828 :=
  @tile test 40824 4 (by kernel_check_true)

private theorem tile40828 : Holds test 40828 40832 :=
  @tile test 40828 4 (by kernel_check_true)

private theorem tile40832 : Holds test 40832 40836 :=
  @tile test 40832 4 (by kernel_check_true)

private theorem tile40836 : Holds test 40836 40840 :=
  @tile test 40836 4 (by kernel_check_true)

private theorem tile40840 : Holds test 40840 40844 :=
  @tile test 40840 4 (by kernel_check_true)

private theorem tile40844 : Holds test 40844 40848 :=
  @tile test 40844 4 (by kernel_check_true)

private theorem tile40848 : Holds test 40848 40852 :=
  @tile test 40848 4 (by kernel_check_true)

private theorem tile40852 : Holds test 40852 40856 :=
  @tile test 40852 4 (by kernel_check_true)

private theorem tile40856 : Holds test 40856 40860 :=
  @tile test 40856 4 (by kernel_check_true)

private theorem tile40860 : Holds test 40860 40864 :=
  @tile test 40860 4 (by kernel_check_true)

private theorem tile40864 : Holds test 40864 40868 :=
  @tile test 40864 4 (by kernel_check_true)

private theorem tile40868 : Holds test 40868 40872 :=
  @tile test 40868 4 (by kernel_check_true)

private theorem tile40872 : Holds test 40872 40876 :=
  @tile test 40872 4 (by kernel_check_true)

private theorem tile40876 : Holds test 40876 40880 :=
  @tile test 40876 4 (by kernel_check_true)

private theorem tile40880 : Holds test 40880 40884 :=
  @tile test 40880 4 (by kernel_check_true)

private theorem tile40884 : Holds test 40884 40888 :=
  @tile test 40884 4 (by kernel_check_true)

private theorem tile40888 : Holds test 40888 40892 :=
  @tile test 40888 4 (by kernel_check_true)

private theorem tile40892 : Holds test 40892 40896 :=
  @tile test 40892 4 (by kernel_check_true)

private theorem tile40896 : Holds test 40896 40900 :=
  @tile test 40896 4 (by kernel_check_true)

private theorem tile40900 : Holds test 40900 40904 :=
  @tile test 40900 4 (by kernel_check_true)

private theorem tile40904 : Holds test 40904 40908 :=
  @tile test 40904 4 (by kernel_check_true)

private theorem tile40908 : Holds test 40908 40912 :=
  @tile test 40908 4 (by kernel_check_true)

private theorem tile40912 : Holds test 40912 40916 :=
  @tile test 40912 4 (by kernel_check_true)

private theorem tile40916 : Holds test 40916 40920 :=
  @tile test 40916 4 (by kernel_check_true)

private theorem tile40920 : Holds test 40920 40924 :=
  @tile test 40920 4 (by kernel_check_true)

private theorem tile40924 : Holds test 40924 40928 :=
  @tile test 40924 4 (by kernel_check_true)

private theorem tile40928 : Holds test 40928 40932 :=
  @tile test 40928 4 (by kernel_check_true)

private theorem tile40932 : Holds test 40932 40936 :=
  @tile test 40932 4 (by kernel_check_true)

private theorem tile40936 : Holds test 40936 40940 :=
  @tile test 40936 4 (by kernel_check_true)

private theorem tile40940 : Holds test 40940 40944 :=
  @tile test 40940 4 (by kernel_check_true)

private theorem tile40944 : Holds test 40944 40948 :=
  @tile test 40944 4 (by kernel_check_true)

private theorem tile40948 : Holds test 40948 40952 :=
  @tile test 40948 4 (by kernel_check_true)

private theorem tile40952 : Holds test 40952 40956 :=
  @tile test 40952 4 (by kernel_check_true)

private theorem tile40956 : Holds test 40956 40960 :=
  @tile test 40956 4 (by kernel_check_true)

theorem rows40704 : Holds test 40704 40960 :=
  (join (join (join (join (join (join tile40704 tile40708) (join tile40712 tile40716)) (join (join tile40720 tile40724) (join tile40728 tile40732))) (join (join (join tile40736 tile40740) (join tile40744 tile40748)) (join (join tile40752 tile40756) (join tile40760 tile40764)))) (join (join (join (join tile40768 tile40772) (join tile40776 tile40780)) (join (join tile40784 tile40788) (join tile40792 tile40796))) (join (join (join tile40800 tile40804) (join tile40808 tile40812)) (join (join tile40816 tile40820) (join tile40824 tile40828))))) (join (join (join (join (join tile40832 tile40836) (join tile40840 tile40844)) (join (join tile40848 tile40852) (join tile40856 tile40860))) (join (join (join tile40864 tile40868) (join tile40872 tile40876)) (join (join tile40880 tile40884) (join tile40888 tile40892)))) (join (join (join (join tile40896 tile40900) (join tile40904 tile40908)) (join (join tile40912 tile40916) (join tile40920 tile40924))) (join (join (join tile40928 tile40932) (join tile40936 tile40940)) (join (join tile40944 tile40948) (join tile40952 tile40956))))))

end Levine.RankThreeLowModel
