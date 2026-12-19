import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile25856 : Holds test 25856 25860 :=
  @tile test 25856 4 (by kernel_check_true)

private theorem tile25860 : Holds test 25860 25864 :=
  @tile test 25860 4 (by kernel_check_true)

private theorem tile25864 : Holds test 25864 25868 :=
  @tile test 25864 4 (by kernel_check_true)

private theorem tile25868 : Holds test 25868 25872 :=
  @tile test 25868 4 (by kernel_check_true)

private theorem tile25872 : Holds test 25872 25876 :=
  @tile test 25872 4 (by kernel_check_true)

private theorem tile25876 : Holds test 25876 25880 :=
  @tile test 25876 4 (by kernel_check_true)

private theorem tile25880 : Holds test 25880 25884 :=
  @tile test 25880 4 (by kernel_check_true)

private theorem tile25884 : Holds test 25884 25888 :=
  @tile test 25884 4 (by kernel_check_true)

private theorem tile25888 : Holds test 25888 25892 :=
  @tile test 25888 4 (by kernel_check_true)

private theorem tile25892 : Holds test 25892 25896 :=
  @tile test 25892 4 (by kernel_check_true)

private theorem tile25896 : Holds test 25896 25900 :=
  @tile test 25896 4 (by kernel_check_true)

private theorem tile25900 : Holds test 25900 25904 :=
  @tile test 25900 4 (by kernel_check_true)

private theorem tile25904 : Holds test 25904 25908 :=
  @tile test 25904 4 (by kernel_check_true)

private theorem tile25908 : Holds test 25908 25912 :=
  @tile test 25908 4 (by kernel_check_true)

private theorem tile25912 : Holds test 25912 25916 :=
  @tile test 25912 4 (by kernel_check_true)

private theorem tile25916 : Holds test 25916 25920 :=
  @tile test 25916 4 (by kernel_check_true)

private theorem tile25920 : Holds test 25920 25924 :=
  @tile test 25920 4 (by kernel_check_true)

private theorem tile25924 : Holds test 25924 25928 :=
  @tile test 25924 4 (by kernel_check_true)

private theorem tile25928 : Holds test 25928 25932 :=
  @tile test 25928 4 (by kernel_check_true)

private theorem tile25932 : Holds test 25932 25936 :=
  @tile test 25932 4 (by kernel_check_true)

private theorem tile25936 : Holds test 25936 25940 :=
  @tile test 25936 4 (by kernel_check_true)

private theorem tile25940 : Holds test 25940 25944 :=
  @tile test 25940 4 (by kernel_check_true)

private theorem tile25944 : Holds test 25944 25948 :=
  @tile test 25944 4 (by kernel_check_true)

private theorem tile25948 : Holds test 25948 25952 :=
  @tile test 25948 4 (by kernel_check_true)

private theorem tile25952 : Holds test 25952 25956 :=
  @tile test 25952 4 (by kernel_check_true)

private theorem tile25956 : Holds test 25956 25960 :=
  @tile test 25956 4 (by kernel_check_true)

private theorem tile25960 : Holds test 25960 25964 :=
  @tile test 25960 4 (by kernel_check_true)

private theorem tile25964 : Holds test 25964 25968 :=
  @tile test 25964 4 (by kernel_check_true)

private theorem tile25968 : Holds test 25968 25972 :=
  @tile test 25968 4 (by kernel_check_true)

private theorem tile25972 : Holds test 25972 25976 :=
  @tile test 25972 4 (by kernel_check_true)

private theorem tile25976 : Holds test 25976 25980 :=
  @tile test 25976 4 (by kernel_check_true)

private theorem tile25980 : Holds test 25980 25984 :=
  @tile test 25980 4 (by kernel_check_true)

private theorem tile25984 : Holds test 25984 25988 :=
  @tile test 25984 4 (by kernel_check_true)

private theorem tile25988 : Holds test 25988 25992 :=
  @tile test 25988 4 (by kernel_check_true)

private theorem tile25992 : Holds test 25992 25996 :=
  @tile test 25992 4 (by kernel_check_true)

private theorem tile25996 : Holds test 25996 26000 :=
  @tile test 25996 4 (by kernel_check_true)

private theorem tile26000 : Holds test 26000 26004 :=
  @tile test 26000 4 (by kernel_check_true)

private theorem tile26004 : Holds test 26004 26008 :=
  @tile test 26004 4 (by kernel_check_true)

private theorem tile26008 : Holds test 26008 26012 :=
  @tile test 26008 4 (by kernel_check_true)

private theorem tile26012 : Holds test 26012 26016 :=
  @tile test 26012 4 (by kernel_check_true)

private theorem tile26016 : Holds test 26016 26020 :=
  @tile test 26016 4 (by kernel_check_true)

private theorem tile26020 : Holds test 26020 26024 :=
  @tile test 26020 4 (by kernel_check_true)

private theorem tile26024 : Holds test 26024 26028 :=
  @tile test 26024 4 (by kernel_check_true)

private theorem tile26028 : Holds test 26028 26032 :=
  @tile test 26028 4 (by kernel_check_true)

private theorem tile26032 : Holds test 26032 26036 :=
  @tile test 26032 4 (by kernel_check_true)

private theorem tile26036 : Holds test 26036 26040 :=
  @tile test 26036 4 (by kernel_check_true)

private theorem tile26040 : Holds test 26040 26044 :=
  @tile test 26040 4 (by kernel_check_true)

private theorem tile26044 : Holds test 26044 26048 :=
  @tile test 26044 4 (by kernel_check_true)

private theorem tile26048 : Holds test 26048 26052 :=
  @tile test 26048 4 (by kernel_check_true)

private theorem tile26052 : Holds test 26052 26056 :=
  @tile test 26052 4 (by kernel_check_true)

private theorem tile26056 : Holds test 26056 26060 :=
  @tile test 26056 4 (by kernel_check_true)

private theorem tile26060 : Holds test 26060 26064 :=
  @tile test 26060 4 (by kernel_check_true)

private theorem tile26064 : Holds test 26064 26068 :=
  @tile test 26064 4 (by kernel_check_true)

private theorem tile26068 : Holds test 26068 26072 :=
  @tile test 26068 4 (by kernel_check_true)

private theorem tile26072 : Holds test 26072 26076 :=
  @tile test 26072 4 (by kernel_check_true)

private theorem tile26076 : Holds test 26076 26080 :=
  @tile test 26076 4 (by kernel_check_true)

private theorem tile26080 : Holds test 26080 26084 :=
  @tile test 26080 4 (by kernel_check_true)

private theorem tile26084 : Holds test 26084 26088 :=
  @tile test 26084 4 (by kernel_check_true)

private theorem tile26088 : Holds test 26088 26092 :=
  @tile test 26088 4 (by kernel_check_true)

private theorem tile26092 : Holds test 26092 26096 :=
  @tile test 26092 4 (by kernel_check_true)

private theorem tile26096 : Holds test 26096 26100 :=
  @tile test 26096 4 (by kernel_check_true)

private theorem tile26100 : Holds test 26100 26104 :=
  @tile test 26100 4 (by kernel_check_true)

private theorem tile26104 : Holds test 26104 26108 :=
  @tile test 26104 4 (by kernel_check_true)

private theorem tile26108 : Holds test 26108 26112 :=
  @tile test 26108 4 (by kernel_check_true)

theorem rows25856 : Holds test 25856 26112 :=
  (join (join (join (join (join (join tile25856 tile25860) (join tile25864 tile25868)) (join (join tile25872 tile25876) (join tile25880 tile25884))) (join (join (join tile25888 tile25892) (join tile25896 tile25900)) (join (join tile25904 tile25908) (join tile25912 tile25916)))) (join (join (join (join tile25920 tile25924) (join tile25928 tile25932)) (join (join tile25936 tile25940) (join tile25944 tile25948))) (join (join (join tile25952 tile25956) (join tile25960 tile25964)) (join (join tile25968 tile25972) (join tile25976 tile25980))))) (join (join (join (join (join tile25984 tile25988) (join tile25992 tile25996)) (join (join tile26000 tile26004) (join tile26008 tile26012))) (join (join (join tile26016 tile26020) (join tile26024 tile26028)) (join (join tile26032 tile26036) (join tile26040 tile26044)))) (join (join (join (join tile26048 tile26052) (join tile26056 tile26060)) (join (join tile26064 tile26068) (join tile26072 tile26076))) (join (join (join tile26080 tile26084) (join tile26088 tile26092)) (join (join tile26096 tile26100) (join tile26104 tile26108))))))

end Levine.RankThreeLowModel
