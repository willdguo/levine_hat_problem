import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile17920 : Holds test 17920 17924 :=
  @tile test 17920 4 (by kernel_check_true)

private theorem tile17924 : Holds test 17924 17928 :=
  @tile test 17924 4 (by kernel_check_true)

private theorem tile17928 : Holds test 17928 17932 :=
  @tile test 17928 4 (by kernel_check_true)

private theorem tile17932 : Holds test 17932 17936 :=
  @tile test 17932 4 (by kernel_check_true)

private theorem tile17936 : Holds test 17936 17940 :=
  @tile test 17936 4 (by kernel_check_true)

private theorem tile17940 : Holds test 17940 17944 :=
  @tile test 17940 4 (by kernel_check_true)

private theorem tile17944 : Holds test 17944 17948 :=
  @tile test 17944 4 (by kernel_check_true)

private theorem tile17948 : Holds test 17948 17952 :=
  @tile test 17948 4 (by kernel_check_true)

private theorem tile17952 : Holds test 17952 17956 :=
  @tile test 17952 4 (by kernel_check_true)

private theorem tile17956 : Holds test 17956 17960 :=
  @tile test 17956 4 (by kernel_check_true)

private theorem tile17960 : Holds test 17960 17964 :=
  @tile test 17960 4 (by kernel_check_true)

private theorem tile17964 : Holds test 17964 17968 :=
  @tile test 17964 4 (by kernel_check_true)

private theorem tile17968 : Holds test 17968 17972 :=
  @tile test 17968 4 (by kernel_check_true)

private theorem tile17972 : Holds test 17972 17976 :=
  @tile test 17972 4 (by kernel_check_true)

private theorem tile17976 : Holds test 17976 17980 :=
  @tile test 17976 4 (by kernel_check_true)

private theorem tile17980 : Holds test 17980 17984 :=
  @tile test 17980 4 (by kernel_check_true)

private theorem tile17984 : Holds test 17984 17988 :=
  @tile test 17984 4 (by kernel_check_true)

private theorem tile17988 : Holds test 17988 17992 :=
  @tile test 17988 4 (by kernel_check_true)

private theorem tile17992 : Holds test 17992 17996 :=
  @tile test 17992 4 (by kernel_check_true)

private theorem tile17996 : Holds test 17996 18000 :=
  @tile test 17996 4 (by kernel_check_true)

private theorem tile18000 : Holds test 18000 18004 :=
  @tile test 18000 4 (by kernel_check_true)

private theorem tile18004 : Holds test 18004 18008 :=
  @tile test 18004 4 (by kernel_check_true)

private theorem tile18008 : Holds test 18008 18012 :=
  @tile test 18008 4 (by kernel_check_true)

private theorem tile18012 : Holds test 18012 18016 :=
  @tile test 18012 4 (by kernel_check_true)

private theorem tile18016 : Holds test 18016 18020 :=
  @tile test 18016 4 (by kernel_check_true)

private theorem tile18020 : Holds test 18020 18024 :=
  @tile test 18020 4 (by kernel_check_true)

private theorem tile18024 : Holds test 18024 18028 :=
  @tile test 18024 4 (by kernel_check_true)

private theorem tile18028 : Holds test 18028 18032 :=
  @tile test 18028 4 (by kernel_check_true)

private theorem tile18032 : Holds test 18032 18036 :=
  @tile test 18032 4 (by kernel_check_true)

private theorem tile18036 : Holds test 18036 18040 :=
  @tile test 18036 4 (by kernel_check_true)

private theorem tile18040 : Holds test 18040 18044 :=
  @tile test 18040 4 (by kernel_check_true)

private theorem tile18044 : Holds test 18044 18048 :=
  @tile test 18044 4 (by kernel_check_true)

private theorem tile18048 : Holds test 18048 18052 :=
  @tile test 18048 4 (by kernel_check_true)

private theorem tile18052 : Holds test 18052 18056 :=
  @tile test 18052 4 (by kernel_check_true)

private theorem tile18056 : Holds test 18056 18060 :=
  @tile test 18056 4 (by kernel_check_true)

private theorem tile18060 : Holds test 18060 18064 :=
  @tile test 18060 4 (by kernel_check_true)

private theorem tile18064 : Holds test 18064 18068 :=
  @tile test 18064 4 (by kernel_check_true)

private theorem tile18068 : Holds test 18068 18072 :=
  @tile test 18068 4 (by kernel_check_true)

private theorem tile18072 : Holds test 18072 18076 :=
  @tile test 18072 4 (by kernel_check_true)

private theorem tile18076 : Holds test 18076 18080 :=
  @tile test 18076 4 (by kernel_check_true)

private theorem tile18080 : Holds test 18080 18084 :=
  @tile test 18080 4 (by kernel_check_true)

private theorem tile18084 : Holds test 18084 18088 :=
  @tile test 18084 4 (by kernel_check_true)

private theorem tile18088 : Holds test 18088 18092 :=
  @tile test 18088 4 (by kernel_check_true)

private theorem tile18092 : Holds test 18092 18096 :=
  @tile test 18092 4 (by kernel_check_true)

private theorem tile18096 : Holds test 18096 18100 :=
  @tile test 18096 4 (by kernel_check_true)

private theorem tile18100 : Holds test 18100 18104 :=
  @tile test 18100 4 (by kernel_check_true)

private theorem tile18104 : Holds test 18104 18108 :=
  @tile test 18104 4 (by kernel_check_true)

private theorem tile18108 : Holds test 18108 18112 :=
  @tile test 18108 4 (by kernel_check_true)

private theorem tile18112 : Holds test 18112 18116 :=
  @tile test 18112 4 (by kernel_check_true)

private theorem tile18116 : Holds test 18116 18120 :=
  @tile test 18116 4 (by kernel_check_true)

private theorem tile18120 : Holds test 18120 18124 :=
  @tile test 18120 4 (by kernel_check_true)

private theorem tile18124 : Holds test 18124 18128 :=
  @tile test 18124 4 (by kernel_check_true)

private theorem tile18128 : Holds test 18128 18132 :=
  @tile test 18128 4 (by kernel_check_true)

private theorem tile18132 : Holds test 18132 18136 :=
  @tile test 18132 4 (by kernel_check_true)

private theorem tile18136 : Holds test 18136 18140 :=
  @tile test 18136 4 (by kernel_check_true)

private theorem tile18140 : Holds test 18140 18144 :=
  @tile test 18140 4 (by kernel_check_true)

private theorem tile18144 : Holds test 18144 18148 :=
  @tile test 18144 4 (by kernel_check_true)

private theorem tile18148 : Holds test 18148 18152 :=
  @tile test 18148 4 (by kernel_check_true)

private theorem tile18152 : Holds test 18152 18156 :=
  @tile test 18152 4 (by kernel_check_true)

private theorem tile18156 : Holds test 18156 18160 :=
  @tile test 18156 4 (by kernel_check_true)

private theorem tile18160 : Holds test 18160 18164 :=
  @tile test 18160 4 (by kernel_check_true)

private theorem tile18164 : Holds test 18164 18168 :=
  @tile test 18164 4 (by kernel_check_true)

private theorem tile18168 : Holds test 18168 18172 :=
  @tile test 18168 4 (by kernel_check_true)

private theorem tile18172 : Holds test 18172 18176 :=
  @tile test 18172 4 (by kernel_check_true)

theorem rows17920 : Holds test 17920 18176 :=
  (join (join (join (join (join (join tile17920 tile17924) (join tile17928 tile17932)) (join (join tile17936 tile17940) (join tile17944 tile17948))) (join (join (join tile17952 tile17956) (join tile17960 tile17964)) (join (join tile17968 tile17972) (join tile17976 tile17980)))) (join (join (join (join tile17984 tile17988) (join tile17992 tile17996)) (join (join tile18000 tile18004) (join tile18008 tile18012))) (join (join (join tile18016 tile18020) (join tile18024 tile18028)) (join (join tile18032 tile18036) (join tile18040 tile18044))))) (join (join (join (join (join tile18048 tile18052) (join tile18056 tile18060)) (join (join tile18064 tile18068) (join tile18072 tile18076))) (join (join (join tile18080 tile18084) (join tile18088 tile18092)) (join (join tile18096 tile18100) (join tile18104 tile18108)))) (join (join (join (join tile18112 tile18116) (join tile18120 tile18124)) (join (join tile18128 tile18132) (join tile18136 tile18140))) (join (join (join tile18144 tile18148) (join tile18152 tile18156)) (join (join tile18160 tile18164) (join tile18168 tile18172))))))

end Levine.RankThreeLowModel
