import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile19712 : Holds test 19712 19716 :=
  @tile test 19712 4 (by kernel_check_true)

private theorem tile19716 : Holds test 19716 19720 :=
  @tile test 19716 4 (by kernel_check_true)

private theorem tile19720 : Holds test 19720 19724 :=
  @tile test 19720 4 (by kernel_check_true)

private theorem tile19724 : Holds test 19724 19728 :=
  @tile test 19724 4 (by kernel_check_true)

private theorem tile19728 : Holds test 19728 19732 :=
  @tile test 19728 4 (by kernel_check_true)

private theorem tile19732 : Holds test 19732 19736 :=
  @tile test 19732 4 (by kernel_check_true)

private theorem tile19736 : Holds test 19736 19740 :=
  @tile test 19736 4 (by kernel_check_true)

private theorem tile19740 : Holds test 19740 19744 :=
  @tile test 19740 4 (by kernel_check_true)

private theorem tile19744 : Holds test 19744 19748 :=
  @tile test 19744 4 (by kernel_check_true)

private theorem tile19748 : Holds test 19748 19752 :=
  @tile test 19748 4 (by kernel_check_true)

private theorem tile19752 : Holds test 19752 19756 :=
  @tile test 19752 4 (by kernel_check_true)

private theorem tile19756 : Holds test 19756 19760 :=
  @tile test 19756 4 (by kernel_check_true)

private theorem tile19760 : Holds test 19760 19764 :=
  @tile test 19760 4 (by kernel_check_true)

private theorem tile19764 : Holds test 19764 19768 :=
  @tile test 19764 4 (by kernel_check_true)

private theorem tile19768 : Holds test 19768 19772 :=
  @tile test 19768 4 (by kernel_check_true)

private theorem tile19772 : Holds test 19772 19776 :=
  @tile test 19772 4 (by kernel_check_true)

private theorem tile19776 : Holds test 19776 19780 :=
  @tile test 19776 4 (by kernel_check_true)

private theorem tile19780 : Holds test 19780 19784 :=
  @tile test 19780 4 (by kernel_check_true)

private theorem tile19784 : Holds test 19784 19788 :=
  @tile test 19784 4 (by kernel_check_true)

private theorem tile19788 : Holds test 19788 19792 :=
  @tile test 19788 4 (by kernel_check_true)

private theorem tile19792 : Holds test 19792 19796 :=
  @tile test 19792 4 (by kernel_check_true)

private theorem tile19796 : Holds test 19796 19800 :=
  @tile test 19796 4 (by kernel_check_true)

private theorem tile19800 : Holds test 19800 19804 :=
  @tile test 19800 4 (by kernel_check_true)

private theorem tile19804 : Holds test 19804 19808 :=
  @tile test 19804 4 (by kernel_check_true)

private theorem tile19808 : Holds test 19808 19812 :=
  @tile test 19808 4 (by kernel_check_true)

private theorem tile19812 : Holds test 19812 19816 :=
  @tile test 19812 4 (by kernel_check_true)

private theorem tile19816 : Holds test 19816 19820 :=
  @tile test 19816 4 (by kernel_check_true)

private theorem tile19820 : Holds test 19820 19824 :=
  @tile test 19820 4 (by kernel_check_true)

private theorem tile19824 : Holds test 19824 19828 :=
  @tile test 19824 4 (by kernel_check_true)

private theorem tile19828 : Holds test 19828 19832 :=
  @tile test 19828 4 (by kernel_check_true)

private theorem tile19832 : Holds test 19832 19836 :=
  @tile test 19832 4 (by kernel_check_true)

private theorem tile19836 : Holds test 19836 19840 :=
  @tile test 19836 4 (by kernel_check_true)

private theorem tile19840 : Holds test 19840 19844 :=
  @tile test 19840 4 (by kernel_check_true)

private theorem tile19844 : Holds test 19844 19848 :=
  @tile test 19844 4 (by kernel_check_true)

private theorem tile19848 : Holds test 19848 19852 :=
  @tile test 19848 4 (by kernel_check_true)

private theorem tile19852 : Holds test 19852 19856 :=
  @tile test 19852 4 (by kernel_check_true)

private theorem tile19856 : Holds test 19856 19860 :=
  @tile test 19856 4 (by kernel_check_true)

private theorem tile19860 : Holds test 19860 19864 :=
  @tile test 19860 4 (by kernel_check_true)

private theorem tile19864 : Holds test 19864 19868 :=
  @tile test 19864 4 (by kernel_check_true)

private theorem tile19868 : Holds test 19868 19872 :=
  @tile test 19868 4 (by kernel_check_true)

private theorem tile19872 : Holds test 19872 19876 :=
  @tile test 19872 4 (by kernel_check_true)

private theorem tile19876 : Holds test 19876 19880 :=
  @tile test 19876 4 (by kernel_check_true)

private theorem tile19880 : Holds test 19880 19884 :=
  @tile test 19880 4 (by kernel_check_true)

private theorem tile19884 : Holds test 19884 19888 :=
  @tile test 19884 4 (by kernel_check_true)

private theorem tile19888 : Holds test 19888 19892 :=
  @tile test 19888 4 (by kernel_check_true)

private theorem tile19892 : Holds test 19892 19896 :=
  @tile test 19892 4 (by kernel_check_true)

private theorem tile19896 : Holds test 19896 19900 :=
  @tile test 19896 4 (by kernel_check_true)

private theorem tile19900 : Holds test 19900 19904 :=
  @tile test 19900 4 (by kernel_check_true)

private theorem tile19904 : Holds test 19904 19908 :=
  @tile test 19904 4 (by kernel_check_true)

private theorem tile19908 : Holds test 19908 19912 :=
  @tile test 19908 4 (by kernel_check_true)

private theorem tile19912 : Holds test 19912 19916 :=
  @tile test 19912 4 (by kernel_check_true)

private theorem tile19916 : Holds test 19916 19920 :=
  @tile test 19916 4 (by kernel_check_true)

private theorem tile19920 : Holds test 19920 19924 :=
  @tile test 19920 4 (by kernel_check_true)

private theorem tile19924 : Holds test 19924 19928 :=
  @tile test 19924 4 (by kernel_check_true)

private theorem tile19928 : Holds test 19928 19932 :=
  @tile test 19928 4 (by kernel_check_true)

private theorem tile19932 : Holds test 19932 19936 :=
  @tile test 19932 4 (by kernel_check_true)

private theorem tile19936 : Holds test 19936 19940 :=
  @tile test 19936 4 (by kernel_check_true)

private theorem tile19940 : Holds test 19940 19944 :=
  @tile test 19940 4 (by kernel_check_true)

private theorem tile19944 : Holds test 19944 19948 :=
  @tile test 19944 4 (by kernel_check_true)

private theorem tile19948 : Holds test 19948 19952 :=
  @tile test 19948 4 (by kernel_check_true)

private theorem tile19952 : Holds test 19952 19956 :=
  @tile test 19952 4 (by kernel_check_true)

private theorem tile19956 : Holds test 19956 19960 :=
  @tile test 19956 4 (by kernel_check_true)

private theorem tile19960 : Holds test 19960 19964 :=
  @tile test 19960 4 (by kernel_check_true)

private theorem tile19964 : Holds test 19964 19968 :=
  @tile test 19964 4 (by kernel_check_true)

theorem rows19712 : Holds test 19712 19968 :=
  (join (join (join (join (join (join tile19712 tile19716) (join tile19720 tile19724)) (join (join tile19728 tile19732) (join tile19736 tile19740))) (join (join (join tile19744 tile19748) (join tile19752 tile19756)) (join (join tile19760 tile19764) (join tile19768 tile19772)))) (join (join (join (join tile19776 tile19780) (join tile19784 tile19788)) (join (join tile19792 tile19796) (join tile19800 tile19804))) (join (join (join tile19808 tile19812) (join tile19816 tile19820)) (join (join tile19824 tile19828) (join tile19832 tile19836))))) (join (join (join (join (join tile19840 tile19844) (join tile19848 tile19852)) (join (join tile19856 tile19860) (join tile19864 tile19868))) (join (join (join tile19872 tile19876) (join tile19880 tile19884)) (join (join tile19888 tile19892) (join tile19896 tile19900)))) (join (join (join (join tile19904 tile19908) (join tile19912 tile19916)) (join (join tile19920 tile19924) (join tile19928 tile19932))) (join (join (join tile19936 tile19940) (join tile19944 tile19948)) (join (join tile19952 tile19956) (join tile19960 tile19964))))))

end Levine.RankThreeLowModel
