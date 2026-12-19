import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile30976 : Holds test 30976 30980 :=
  @tile test 30976 4 (by kernel_check_true)

private theorem tile30980 : Holds test 30980 30984 :=
  @tile test 30980 4 (by kernel_check_true)

private theorem tile30984 : Holds test 30984 30988 :=
  @tile test 30984 4 (by kernel_check_true)

private theorem tile30988 : Holds test 30988 30992 :=
  @tile test 30988 4 (by kernel_check_true)

private theorem tile30992 : Holds test 30992 30996 :=
  @tile test 30992 4 (by kernel_check_true)

private theorem tile30996 : Holds test 30996 31000 :=
  @tile test 30996 4 (by kernel_check_true)

private theorem tile31000 : Holds test 31000 31004 :=
  @tile test 31000 4 (by kernel_check_true)

private theorem tile31004 : Holds test 31004 31008 :=
  @tile test 31004 4 (by kernel_check_true)

private theorem tile31008 : Holds test 31008 31012 :=
  @tile test 31008 4 (by kernel_check_true)

private theorem tile31012 : Holds test 31012 31016 :=
  @tile test 31012 4 (by kernel_check_true)

private theorem tile31016 : Holds test 31016 31020 :=
  @tile test 31016 4 (by kernel_check_true)

private theorem tile31020 : Holds test 31020 31024 :=
  @tile test 31020 4 (by kernel_check_true)

private theorem tile31024 : Holds test 31024 31028 :=
  @tile test 31024 4 (by kernel_check_true)

private theorem tile31028 : Holds test 31028 31032 :=
  @tile test 31028 4 (by kernel_check_true)

private theorem tile31032 : Holds test 31032 31036 :=
  @tile test 31032 4 (by kernel_check_true)

private theorem tile31036 : Holds test 31036 31040 :=
  @tile test 31036 4 (by kernel_check_true)

private theorem tile31040 : Holds test 31040 31044 :=
  @tile test 31040 4 (by kernel_check_true)

private theorem tile31044 : Holds test 31044 31048 :=
  @tile test 31044 4 (by kernel_check_true)

private theorem tile31048 : Holds test 31048 31052 :=
  @tile test 31048 4 (by kernel_check_true)

private theorem tile31052 : Holds test 31052 31056 :=
  @tile test 31052 4 (by kernel_check_true)

private theorem tile31056 : Holds test 31056 31060 :=
  @tile test 31056 4 (by kernel_check_true)

private theorem tile31060 : Holds test 31060 31064 :=
  @tile test 31060 4 (by kernel_check_true)

private theorem tile31064 : Holds test 31064 31068 :=
  @tile test 31064 4 (by kernel_check_true)

private theorem tile31068 : Holds test 31068 31072 :=
  @tile test 31068 4 (by kernel_check_true)

private theorem tile31072 : Holds test 31072 31076 :=
  @tile test 31072 4 (by kernel_check_true)

private theorem tile31076 : Holds test 31076 31080 :=
  @tile test 31076 4 (by kernel_check_true)

private theorem tile31080 : Holds test 31080 31084 :=
  @tile test 31080 4 (by kernel_check_true)

private theorem tile31084 : Holds test 31084 31088 :=
  @tile test 31084 4 (by kernel_check_true)

private theorem tile31088 : Holds test 31088 31092 :=
  @tile test 31088 4 (by kernel_check_true)

private theorem tile31092 : Holds test 31092 31096 :=
  @tile test 31092 4 (by kernel_check_true)

private theorem tile31096 : Holds test 31096 31100 :=
  @tile test 31096 4 (by kernel_check_true)

private theorem tile31100 : Holds test 31100 31104 :=
  @tile test 31100 4 (by kernel_check_true)

private theorem tile31104 : Holds test 31104 31108 :=
  @tile test 31104 4 (by kernel_check_true)

private theorem tile31108 : Holds test 31108 31112 :=
  @tile test 31108 4 (by kernel_check_true)

private theorem tile31112 : Holds test 31112 31116 :=
  @tile test 31112 4 (by kernel_check_true)

private theorem tile31116 : Holds test 31116 31120 :=
  @tile test 31116 4 (by kernel_check_true)

private theorem tile31120 : Holds test 31120 31124 :=
  @tile test 31120 4 (by kernel_check_true)

private theorem tile31124 : Holds test 31124 31128 :=
  @tile test 31124 4 (by kernel_check_true)

private theorem tile31128 : Holds test 31128 31132 :=
  @tile test 31128 4 (by kernel_check_true)

private theorem tile31132 : Holds test 31132 31136 :=
  @tile test 31132 4 (by kernel_check_true)

private theorem tile31136 : Holds test 31136 31140 :=
  @tile test 31136 4 (by kernel_check_true)

private theorem tile31140 : Holds test 31140 31144 :=
  @tile test 31140 4 (by kernel_check_true)

private theorem tile31144 : Holds test 31144 31148 :=
  @tile test 31144 4 (by kernel_check_true)

private theorem tile31148 : Holds test 31148 31152 :=
  @tile test 31148 4 (by kernel_check_true)

private theorem tile31152 : Holds test 31152 31156 :=
  @tile test 31152 4 (by kernel_check_true)

private theorem tile31156 : Holds test 31156 31160 :=
  @tile test 31156 4 (by kernel_check_true)

private theorem tile31160 : Holds test 31160 31164 :=
  @tile test 31160 4 (by kernel_check_true)

private theorem tile31164 : Holds test 31164 31168 :=
  @tile test 31164 4 (by kernel_check_true)

private theorem tile31168 : Holds test 31168 31172 :=
  @tile test 31168 4 (by kernel_check_true)

private theorem tile31172 : Holds test 31172 31176 :=
  @tile test 31172 4 (by kernel_check_true)

private theorem tile31176 : Holds test 31176 31180 :=
  @tile test 31176 4 (by kernel_check_true)

private theorem tile31180 : Holds test 31180 31184 :=
  @tile test 31180 4 (by kernel_check_true)

private theorem tile31184 : Holds test 31184 31188 :=
  @tile test 31184 4 (by kernel_check_true)

private theorem tile31188 : Holds test 31188 31192 :=
  @tile test 31188 4 (by kernel_check_true)

private theorem tile31192 : Holds test 31192 31196 :=
  @tile test 31192 4 (by kernel_check_true)

private theorem tile31196 : Holds test 31196 31200 :=
  @tile test 31196 4 (by kernel_check_true)

private theorem tile31200 : Holds test 31200 31204 :=
  @tile test 31200 4 (by kernel_check_true)

private theorem tile31204 : Holds test 31204 31208 :=
  @tile test 31204 4 (by kernel_check_true)

private theorem tile31208 : Holds test 31208 31212 :=
  @tile test 31208 4 (by kernel_check_true)

private theorem tile31212 : Holds test 31212 31216 :=
  @tile test 31212 4 (by kernel_check_true)

private theorem tile31216 : Holds test 31216 31220 :=
  @tile test 31216 4 (by kernel_check_true)

private theorem tile31220 : Holds test 31220 31224 :=
  @tile test 31220 4 (by kernel_check_true)

private theorem tile31224 : Holds test 31224 31228 :=
  @tile test 31224 4 (by kernel_check_true)

private theorem tile31228 : Holds test 31228 31232 :=
  @tile test 31228 4 (by kernel_check_true)

theorem rows30976 : Holds test 30976 31232 :=
  (join (join (join (join (join (join tile30976 tile30980) (join tile30984 tile30988)) (join (join tile30992 tile30996) (join tile31000 tile31004))) (join (join (join tile31008 tile31012) (join tile31016 tile31020)) (join (join tile31024 tile31028) (join tile31032 tile31036)))) (join (join (join (join tile31040 tile31044) (join tile31048 tile31052)) (join (join tile31056 tile31060) (join tile31064 tile31068))) (join (join (join tile31072 tile31076) (join tile31080 tile31084)) (join (join tile31088 tile31092) (join tile31096 tile31100))))) (join (join (join (join (join tile31104 tile31108) (join tile31112 tile31116)) (join (join tile31120 tile31124) (join tile31128 tile31132))) (join (join (join tile31136 tile31140) (join tile31144 tile31148)) (join (join tile31152 tile31156) (join tile31160 tile31164)))) (join (join (join (join tile31168 tile31172) (join tile31176 tile31180)) (join (join tile31184 tile31188) (join tile31192 tile31196))) (join (join (join tile31200 tile31204) (join tile31208 tile31212)) (join (join tile31216 tile31220) (join tile31224 tile31228))))))

end Levine.RankThreeLowModel
