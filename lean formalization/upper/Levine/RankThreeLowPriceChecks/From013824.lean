import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile13824 : Holds test 13824 13828 :=
  @tile test 13824 4 (by kernel_check_true)

private theorem tile13828 : Holds test 13828 13832 :=
  @tile test 13828 4 (by kernel_check_true)

private theorem tile13832 : Holds test 13832 13836 :=
  @tile test 13832 4 (by kernel_check_true)

private theorem tile13836 : Holds test 13836 13840 :=
  @tile test 13836 4 (by kernel_check_true)

private theorem tile13840 : Holds test 13840 13844 :=
  @tile test 13840 4 (by kernel_check_true)

private theorem tile13844 : Holds test 13844 13848 :=
  @tile test 13844 4 (by kernel_check_true)

private theorem tile13848 : Holds test 13848 13852 :=
  @tile test 13848 4 (by kernel_check_true)

private theorem tile13852 : Holds test 13852 13856 :=
  @tile test 13852 4 (by kernel_check_true)

private theorem tile13856 : Holds test 13856 13860 :=
  @tile test 13856 4 (by kernel_check_true)

private theorem tile13860 : Holds test 13860 13864 :=
  @tile test 13860 4 (by kernel_check_true)

private theorem tile13864 : Holds test 13864 13868 :=
  @tile test 13864 4 (by kernel_check_true)

private theorem tile13868 : Holds test 13868 13872 :=
  @tile test 13868 4 (by kernel_check_true)

private theorem tile13872 : Holds test 13872 13876 :=
  @tile test 13872 4 (by kernel_check_true)

private theorem tile13876 : Holds test 13876 13880 :=
  @tile test 13876 4 (by kernel_check_true)

private theorem tile13880 : Holds test 13880 13884 :=
  @tile test 13880 4 (by kernel_check_true)

private theorem tile13884 : Holds test 13884 13888 :=
  @tile test 13884 4 (by kernel_check_true)

private theorem tile13888 : Holds test 13888 13892 :=
  @tile test 13888 4 (by kernel_check_true)

private theorem tile13892 : Holds test 13892 13896 :=
  @tile test 13892 4 (by kernel_check_true)

private theorem tile13896 : Holds test 13896 13900 :=
  @tile test 13896 4 (by kernel_check_true)

private theorem tile13900 : Holds test 13900 13904 :=
  @tile test 13900 4 (by kernel_check_true)

private theorem tile13904 : Holds test 13904 13908 :=
  @tile test 13904 4 (by kernel_check_true)

private theorem tile13908 : Holds test 13908 13912 :=
  @tile test 13908 4 (by kernel_check_true)

private theorem tile13912 : Holds test 13912 13916 :=
  @tile test 13912 4 (by kernel_check_true)

private theorem tile13916 : Holds test 13916 13920 :=
  @tile test 13916 4 (by kernel_check_true)

private theorem tile13920 : Holds test 13920 13924 :=
  @tile test 13920 4 (by kernel_check_true)

private theorem tile13924 : Holds test 13924 13928 :=
  @tile test 13924 4 (by kernel_check_true)

private theorem tile13928 : Holds test 13928 13932 :=
  @tile test 13928 4 (by kernel_check_true)

private theorem tile13932 : Holds test 13932 13936 :=
  @tile test 13932 4 (by kernel_check_true)

private theorem tile13936 : Holds test 13936 13940 :=
  @tile test 13936 4 (by kernel_check_true)

private theorem tile13940 : Holds test 13940 13944 :=
  @tile test 13940 4 (by kernel_check_true)

private theorem tile13944 : Holds test 13944 13948 :=
  @tile test 13944 4 (by kernel_check_true)

private theorem tile13948 : Holds test 13948 13952 :=
  @tile test 13948 4 (by kernel_check_true)

private theorem tile13952 : Holds test 13952 13956 :=
  @tile test 13952 4 (by kernel_check_true)

private theorem tile13956 : Holds test 13956 13960 :=
  @tile test 13956 4 (by kernel_check_true)

private theorem tile13960 : Holds test 13960 13964 :=
  @tile test 13960 4 (by kernel_check_true)

private theorem tile13964 : Holds test 13964 13968 :=
  @tile test 13964 4 (by kernel_check_true)

private theorem tile13968 : Holds test 13968 13972 :=
  @tile test 13968 4 (by kernel_check_true)

private theorem tile13972 : Holds test 13972 13976 :=
  @tile test 13972 4 (by kernel_check_true)

private theorem tile13976 : Holds test 13976 13980 :=
  @tile test 13976 4 (by kernel_check_true)

private theorem tile13980 : Holds test 13980 13984 :=
  @tile test 13980 4 (by kernel_check_true)

private theorem tile13984 : Holds test 13984 13988 :=
  @tile test 13984 4 (by kernel_check_true)

private theorem tile13988 : Holds test 13988 13992 :=
  @tile test 13988 4 (by kernel_check_true)

private theorem tile13992 : Holds test 13992 13996 :=
  @tile test 13992 4 (by kernel_check_true)

private theorem tile13996 : Holds test 13996 14000 :=
  @tile test 13996 4 (by kernel_check_true)

private theorem tile14000 : Holds test 14000 14004 :=
  @tile test 14000 4 (by kernel_check_true)

private theorem tile14004 : Holds test 14004 14008 :=
  @tile test 14004 4 (by kernel_check_true)

private theorem tile14008 : Holds test 14008 14012 :=
  @tile test 14008 4 (by kernel_check_true)

private theorem tile14012 : Holds test 14012 14016 :=
  @tile test 14012 4 (by kernel_check_true)

private theorem tile14016 : Holds test 14016 14020 :=
  @tile test 14016 4 (by kernel_check_true)

private theorem tile14020 : Holds test 14020 14024 :=
  @tile test 14020 4 (by kernel_check_true)

private theorem tile14024 : Holds test 14024 14028 :=
  @tile test 14024 4 (by kernel_check_true)

private theorem tile14028 : Holds test 14028 14032 :=
  @tile test 14028 4 (by kernel_check_true)

private theorem tile14032 : Holds test 14032 14036 :=
  @tile test 14032 4 (by kernel_check_true)

private theorem tile14036 : Holds test 14036 14040 :=
  @tile test 14036 4 (by kernel_check_true)

private theorem tile14040 : Holds test 14040 14044 :=
  @tile test 14040 4 (by kernel_check_true)

private theorem tile14044 : Holds test 14044 14048 :=
  @tile test 14044 4 (by kernel_check_true)

private theorem tile14048 : Holds test 14048 14052 :=
  @tile test 14048 4 (by kernel_check_true)

private theorem tile14052 : Holds test 14052 14056 :=
  @tile test 14052 4 (by kernel_check_true)

private theorem tile14056 : Holds test 14056 14060 :=
  @tile test 14056 4 (by kernel_check_true)

private theorem tile14060 : Holds test 14060 14064 :=
  @tile test 14060 4 (by kernel_check_true)

private theorem tile14064 : Holds test 14064 14068 :=
  @tile test 14064 4 (by kernel_check_true)

private theorem tile14068 : Holds test 14068 14072 :=
  @tile test 14068 4 (by kernel_check_true)

private theorem tile14072 : Holds test 14072 14076 :=
  @tile test 14072 4 (by kernel_check_true)

private theorem tile14076 : Holds test 14076 14080 :=
  @tile test 14076 4 (by kernel_check_true)

theorem rows13824 : Holds test 13824 14080 :=
  (join (join (join (join (join (join tile13824 tile13828) (join tile13832 tile13836)) (join (join tile13840 tile13844) (join tile13848 tile13852))) (join (join (join tile13856 tile13860) (join tile13864 tile13868)) (join (join tile13872 tile13876) (join tile13880 tile13884)))) (join (join (join (join tile13888 tile13892) (join tile13896 tile13900)) (join (join tile13904 tile13908) (join tile13912 tile13916))) (join (join (join tile13920 tile13924) (join tile13928 tile13932)) (join (join tile13936 tile13940) (join tile13944 tile13948))))) (join (join (join (join (join tile13952 tile13956) (join tile13960 tile13964)) (join (join tile13968 tile13972) (join tile13976 tile13980))) (join (join (join tile13984 tile13988) (join tile13992 tile13996)) (join (join tile14000 tile14004) (join tile14008 tile14012)))) (join (join (join (join tile14016 tile14020) (join tile14024 tile14028)) (join (join tile14032 tile14036) (join tile14040 tile14044))) (join (join (join tile14048 tile14052) (join tile14056 tile14060)) (join (join tile14064 tile14068) (join tile14072 tile14076))))))

end Levine.RankThreeLowModel
