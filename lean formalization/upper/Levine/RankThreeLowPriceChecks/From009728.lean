import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile9728 : Holds test 9728 9732 :=
  @tile test 9728 4 (by kernel_check_true)

private theorem tile9732 : Holds test 9732 9736 :=
  @tile test 9732 4 (by kernel_check_true)

private theorem tile9736 : Holds test 9736 9740 :=
  @tile test 9736 4 (by kernel_check_true)

private theorem tile9740 : Holds test 9740 9744 :=
  @tile test 9740 4 (by kernel_check_true)

private theorem tile9744 : Holds test 9744 9748 :=
  @tile test 9744 4 (by kernel_check_true)

private theorem tile9748 : Holds test 9748 9752 :=
  @tile test 9748 4 (by kernel_check_true)

private theorem tile9752 : Holds test 9752 9756 :=
  @tile test 9752 4 (by kernel_check_true)

private theorem tile9756 : Holds test 9756 9760 :=
  @tile test 9756 4 (by kernel_check_true)

private theorem tile9760 : Holds test 9760 9764 :=
  @tile test 9760 4 (by kernel_check_true)

private theorem tile9764 : Holds test 9764 9768 :=
  @tile test 9764 4 (by kernel_check_true)

private theorem tile9768 : Holds test 9768 9772 :=
  @tile test 9768 4 (by kernel_check_true)

private theorem tile9772 : Holds test 9772 9776 :=
  @tile test 9772 4 (by kernel_check_true)

private theorem tile9776 : Holds test 9776 9780 :=
  @tile test 9776 4 (by kernel_check_true)

private theorem tile9780 : Holds test 9780 9784 :=
  @tile test 9780 4 (by kernel_check_true)

private theorem tile9784 : Holds test 9784 9788 :=
  @tile test 9784 4 (by kernel_check_true)

private theorem tile9788 : Holds test 9788 9792 :=
  @tile test 9788 4 (by kernel_check_true)

private theorem tile9792 : Holds test 9792 9796 :=
  @tile test 9792 4 (by kernel_check_true)

private theorem tile9796 : Holds test 9796 9800 :=
  @tile test 9796 4 (by kernel_check_true)

private theorem tile9800 : Holds test 9800 9804 :=
  @tile test 9800 4 (by kernel_check_true)

private theorem tile9804 : Holds test 9804 9808 :=
  @tile test 9804 4 (by kernel_check_true)

private theorem tile9808 : Holds test 9808 9812 :=
  @tile test 9808 4 (by kernel_check_true)

private theorem tile9812 : Holds test 9812 9816 :=
  @tile test 9812 4 (by kernel_check_true)

private theorem tile9816 : Holds test 9816 9820 :=
  @tile test 9816 4 (by kernel_check_true)

private theorem tile9820 : Holds test 9820 9824 :=
  @tile test 9820 4 (by kernel_check_true)

private theorem tile9824 : Holds test 9824 9828 :=
  @tile test 9824 4 (by kernel_check_true)

private theorem tile9828 : Holds test 9828 9832 :=
  @tile test 9828 4 (by kernel_check_true)

private theorem tile9832 : Holds test 9832 9836 :=
  @tile test 9832 4 (by kernel_check_true)

private theorem tile9836 : Holds test 9836 9840 :=
  @tile test 9836 4 (by kernel_check_true)

private theorem tile9840 : Holds test 9840 9844 :=
  @tile test 9840 4 (by kernel_check_true)

private theorem tile9844 : Holds test 9844 9848 :=
  @tile test 9844 4 (by kernel_check_true)

private theorem tile9848 : Holds test 9848 9852 :=
  @tile test 9848 4 (by kernel_check_true)

private theorem tile9852 : Holds test 9852 9856 :=
  @tile test 9852 4 (by kernel_check_true)

private theorem tile9856 : Holds test 9856 9860 :=
  @tile test 9856 4 (by kernel_check_true)

private theorem tile9860 : Holds test 9860 9864 :=
  @tile test 9860 4 (by kernel_check_true)

private theorem tile9864 : Holds test 9864 9868 :=
  @tile test 9864 4 (by kernel_check_true)

private theorem tile9868 : Holds test 9868 9872 :=
  @tile test 9868 4 (by kernel_check_true)

private theorem tile9872 : Holds test 9872 9876 :=
  @tile test 9872 4 (by kernel_check_true)

private theorem tile9876 : Holds test 9876 9880 :=
  @tile test 9876 4 (by kernel_check_true)

private theorem tile9880 : Holds test 9880 9884 :=
  @tile test 9880 4 (by kernel_check_true)

private theorem tile9884 : Holds test 9884 9888 :=
  @tile test 9884 4 (by kernel_check_true)

private theorem tile9888 : Holds test 9888 9892 :=
  @tile test 9888 4 (by kernel_check_true)

private theorem tile9892 : Holds test 9892 9896 :=
  @tile test 9892 4 (by kernel_check_true)

private theorem tile9896 : Holds test 9896 9900 :=
  @tile test 9896 4 (by kernel_check_true)

private theorem tile9900 : Holds test 9900 9904 :=
  @tile test 9900 4 (by kernel_check_true)

private theorem tile9904 : Holds test 9904 9908 :=
  @tile test 9904 4 (by kernel_check_true)

private theorem tile9908 : Holds test 9908 9912 :=
  @tile test 9908 4 (by kernel_check_true)

private theorem tile9912 : Holds test 9912 9916 :=
  @tile test 9912 4 (by kernel_check_true)

private theorem tile9916 : Holds test 9916 9920 :=
  @tile test 9916 4 (by kernel_check_true)

private theorem tile9920 : Holds test 9920 9924 :=
  @tile test 9920 4 (by kernel_check_true)

private theorem tile9924 : Holds test 9924 9928 :=
  @tile test 9924 4 (by kernel_check_true)

private theorem tile9928 : Holds test 9928 9932 :=
  @tile test 9928 4 (by kernel_check_true)

private theorem tile9932 : Holds test 9932 9936 :=
  @tile test 9932 4 (by kernel_check_true)

private theorem tile9936 : Holds test 9936 9940 :=
  @tile test 9936 4 (by kernel_check_true)

private theorem tile9940 : Holds test 9940 9944 :=
  @tile test 9940 4 (by kernel_check_true)

private theorem tile9944 : Holds test 9944 9948 :=
  @tile test 9944 4 (by kernel_check_true)

private theorem tile9948 : Holds test 9948 9952 :=
  @tile test 9948 4 (by kernel_check_true)

private theorem tile9952 : Holds test 9952 9956 :=
  @tile test 9952 4 (by kernel_check_true)

private theorem tile9956 : Holds test 9956 9960 :=
  @tile test 9956 4 (by kernel_check_true)

private theorem tile9960 : Holds test 9960 9964 :=
  @tile test 9960 4 (by kernel_check_true)

private theorem tile9964 : Holds test 9964 9968 :=
  @tile test 9964 4 (by kernel_check_true)

private theorem tile9968 : Holds test 9968 9972 :=
  @tile test 9968 4 (by kernel_check_true)

private theorem tile9972 : Holds test 9972 9976 :=
  @tile test 9972 4 (by kernel_check_true)

private theorem tile9976 : Holds test 9976 9980 :=
  @tile test 9976 4 (by kernel_check_true)

private theorem tile9980 : Holds test 9980 9984 :=
  @tile test 9980 4 (by kernel_check_true)

theorem rows9728 : Holds test 9728 9984 :=
  (join (join (join (join (join (join tile9728 tile9732) (join tile9736 tile9740)) (join (join tile9744 tile9748) (join tile9752 tile9756))) (join (join (join tile9760 tile9764) (join tile9768 tile9772)) (join (join tile9776 tile9780) (join tile9784 tile9788)))) (join (join (join (join tile9792 tile9796) (join tile9800 tile9804)) (join (join tile9808 tile9812) (join tile9816 tile9820))) (join (join (join tile9824 tile9828) (join tile9832 tile9836)) (join (join tile9840 tile9844) (join tile9848 tile9852))))) (join (join (join (join (join tile9856 tile9860) (join tile9864 tile9868)) (join (join tile9872 tile9876) (join tile9880 tile9884))) (join (join (join tile9888 tile9892) (join tile9896 tile9900)) (join (join tile9904 tile9908) (join tile9912 tile9916)))) (join (join (join (join tile9920 tile9924) (join tile9928 tile9932)) (join (join tile9936 tile9940) (join tile9944 tile9948))) (join (join (join tile9952 tile9956) (join tile9960 tile9964)) (join (join tile9968 tile9972) (join tile9976 tile9980))))))

end Levine.RankThreeLowModel
