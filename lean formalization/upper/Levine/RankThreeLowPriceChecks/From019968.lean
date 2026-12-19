import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile19968 : Holds test 19968 19972 :=
  @tile test 19968 4 (by kernel_check_true)

private theorem tile19972 : Holds test 19972 19976 :=
  @tile test 19972 4 (by kernel_check_true)

private theorem tile19976 : Holds test 19976 19980 :=
  @tile test 19976 4 (by kernel_check_true)

private theorem tile19980 : Holds test 19980 19984 :=
  @tile test 19980 4 (by kernel_check_true)

private theorem tile19984 : Holds test 19984 19988 :=
  @tile test 19984 4 (by kernel_check_true)

private theorem tile19988 : Holds test 19988 19992 :=
  @tile test 19988 4 (by kernel_check_true)

private theorem tile19992 : Holds test 19992 19996 :=
  @tile test 19992 4 (by kernel_check_true)

private theorem tile19996 : Holds test 19996 20000 :=
  @tile test 19996 4 (by kernel_check_true)

private theorem tile20000 : Holds test 20000 20004 :=
  @tile test 20000 4 (by kernel_check_true)

private theorem tile20004 : Holds test 20004 20008 :=
  @tile test 20004 4 (by kernel_check_true)

private theorem tile20008 : Holds test 20008 20012 :=
  @tile test 20008 4 (by kernel_check_true)

private theorem tile20012 : Holds test 20012 20016 :=
  @tile test 20012 4 (by kernel_check_true)

private theorem tile20016 : Holds test 20016 20020 :=
  @tile test 20016 4 (by kernel_check_true)

private theorem tile20020 : Holds test 20020 20024 :=
  @tile test 20020 4 (by kernel_check_true)

private theorem tile20024 : Holds test 20024 20028 :=
  @tile test 20024 4 (by kernel_check_true)

private theorem tile20028 : Holds test 20028 20032 :=
  @tile test 20028 4 (by kernel_check_true)

private theorem tile20032 : Holds test 20032 20036 :=
  @tile test 20032 4 (by kernel_check_true)

private theorem tile20036 : Holds test 20036 20040 :=
  @tile test 20036 4 (by kernel_check_true)

private theorem tile20040 : Holds test 20040 20044 :=
  @tile test 20040 4 (by kernel_check_true)

private theorem tile20044 : Holds test 20044 20048 :=
  @tile test 20044 4 (by kernel_check_true)

private theorem tile20048 : Holds test 20048 20052 :=
  @tile test 20048 4 (by kernel_check_true)

private theorem tile20052 : Holds test 20052 20056 :=
  @tile test 20052 4 (by kernel_check_true)

private theorem tile20056 : Holds test 20056 20060 :=
  @tile test 20056 4 (by kernel_check_true)

private theorem tile20060 : Holds test 20060 20064 :=
  @tile test 20060 4 (by kernel_check_true)

private theorem tile20064 : Holds test 20064 20068 :=
  @tile test 20064 4 (by kernel_check_true)

private theorem tile20068 : Holds test 20068 20072 :=
  @tile test 20068 4 (by kernel_check_true)

private theorem tile20072 : Holds test 20072 20076 :=
  @tile test 20072 4 (by kernel_check_true)

private theorem tile20076 : Holds test 20076 20080 :=
  @tile test 20076 4 (by kernel_check_true)

private theorem tile20080 : Holds test 20080 20084 :=
  @tile test 20080 4 (by kernel_check_true)

private theorem tile20084 : Holds test 20084 20088 :=
  @tile test 20084 4 (by kernel_check_true)

private theorem tile20088 : Holds test 20088 20092 :=
  @tile test 20088 4 (by kernel_check_true)

private theorem tile20092 : Holds test 20092 20096 :=
  @tile test 20092 4 (by kernel_check_true)

private theorem tile20096 : Holds test 20096 20100 :=
  @tile test 20096 4 (by kernel_check_true)

private theorem tile20100 : Holds test 20100 20104 :=
  @tile test 20100 4 (by kernel_check_true)

private theorem tile20104 : Holds test 20104 20108 :=
  @tile test 20104 4 (by kernel_check_true)

private theorem tile20108 : Holds test 20108 20112 :=
  @tile test 20108 4 (by kernel_check_true)

private theorem tile20112 : Holds test 20112 20116 :=
  @tile test 20112 4 (by kernel_check_true)

private theorem tile20116 : Holds test 20116 20120 :=
  @tile test 20116 4 (by kernel_check_true)

private theorem tile20120 : Holds test 20120 20124 :=
  @tile test 20120 4 (by kernel_check_true)

private theorem tile20124 : Holds test 20124 20128 :=
  @tile test 20124 4 (by kernel_check_true)

private theorem tile20128 : Holds test 20128 20132 :=
  @tile test 20128 4 (by kernel_check_true)

private theorem tile20132 : Holds test 20132 20136 :=
  @tile test 20132 4 (by kernel_check_true)

private theorem tile20136 : Holds test 20136 20140 :=
  @tile test 20136 4 (by kernel_check_true)

private theorem tile20140 : Holds test 20140 20144 :=
  @tile test 20140 4 (by kernel_check_true)

private theorem tile20144 : Holds test 20144 20148 :=
  @tile test 20144 4 (by kernel_check_true)

private theorem tile20148 : Holds test 20148 20152 :=
  @tile test 20148 4 (by kernel_check_true)

private theorem tile20152 : Holds test 20152 20156 :=
  @tile test 20152 4 (by kernel_check_true)

private theorem tile20156 : Holds test 20156 20160 :=
  @tile test 20156 4 (by kernel_check_true)

private theorem tile20160 : Holds test 20160 20164 :=
  @tile test 20160 4 (by kernel_check_true)

private theorem tile20164 : Holds test 20164 20168 :=
  @tile test 20164 4 (by kernel_check_true)

private theorem tile20168 : Holds test 20168 20172 :=
  @tile test 20168 4 (by kernel_check_true)

private theorem tile20172 : Holds test 20172 20176 :=
  @tile test 20172 4 (by kernel_check_true)

private theorem tile20176 : Holds test 20176 20180 :=
  @tile test 20176 4 (by kernel_check_true)

private theorem tile20180 : Holds test 20180 20184 :=
  @tile test 20180 4 (by kernel_check_true)

private theorem tile20184 : Holds test 20184 20188 :=
  @tile test 20184 4 (by kernel_check_true)

private theorem tile20188 : Holds test 20188 20192 :=
  @tile test 20188 4 (by kernel_check_true)

private theorem tile20192 : Holds test 20192 20196 :=
  @tile test 20192 4 (by kernel_check_true)

private theorem tile20196 : Holds test 20196 20200 :=
  @tile test 20196 4 (by kernel_check_true)

private theorem tile20200 : Holds test 20200 20204 :=
  @tile test 20200 4 (by kernel_check_true)

private theorem tile20204 : Holds test 20204 20208 :=
  @tile test 20204 4 (by kernel_check_true)

private theorem tile20208 : Holds test 20208 20212 :=
  @tile test 20208 4 (by kernel_check_true)

private theorem tile20212 : Holds test 20212 20216 :=
  @tile test 20212 4 (by kernel_check_true)

private theorem tile20216 : Holds test 20216 20220 :=
  @tile test 20216 4 (by kernel_check_true)

private theorem tile20220 : Holds test 20220 20224 :=
  @tile test 20220 4 (by kernel_check_true)

theorem rows19968 : Holds test 19968 20224 :=
  (join (join (join (join (join (join tile19968 tile19972) (join tile19976 tile19980)) (join (join tile19984 tile19988) (join tile19992 tile19996))) (join (join (join tile20000 tile20004) (join tile20008 tile20012)) (join (join tile20016 tile20020) (join tile20024 tile20028)))) (join (join (join (join tile20032 tile20036) (join tile20040 tile20044)) (join (join tile20048 tile20052) (join tile20056 tile20060))) (join (join (join tile20064 tile20068) (join tile20072 tile20076)) (join (join tile20080 tile20084) (join tile20088 tile20092))))) (join (join (join (join (join tile20096 tile20100) (join tile20104 tile20108)) (join (join tile20112 tile20116) (join tile20120 tile20124))) (join (join (join tile20128 tile20132) (join tile20136 tile20140)) (join (join tile20144 tile20148) (join tile20152 tile20156)))) (join (join (join (join tile20160 tile20164) (join tile20168 tile20172)) (join (join tile20176 tile20180) (join tile20184 tile20188))) (join (join (join tile20192 tile20196) (join tile20200 tile20204)) (join (join tile20208 tile20212) (join tile20216 tile20220))))))

end Levine.RankThreeLowModel
