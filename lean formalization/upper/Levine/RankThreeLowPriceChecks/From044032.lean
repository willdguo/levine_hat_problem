import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile44032 : Holds test 44032 44036 :=
  @tile test 44032 4 (by kernel_check_true)

private theorem tile44036 : Holds test 44036 44040 :=
  @tile test 44036 4 (by kernel_check_true)

private theorem tile44040 : Holds test 44040 44044 :=
  @tile test 44040 4 (by kernel_check_true)

private theorem tile44044 : Holds test 44044 44048 :=
  @tile test 44044 4 (by kernel_check_true)

private theorem tile44048 : Holds test 44048 44052 :=
  @tile test 44048 4 (by kernel_check_true)

private theorem tile44052 : Holds test 44052 44056 :=
  @tile test 44052 4 (by kernel_check_true)

private theorem tile44056 : Holds test 44056 44060 :=
  @tile test 44056 4 (by kernel_check_true)

private theorem tile44060 : Holds test 44060 44064 :=
  @tile test 44060 4 (by kernel_check_true)

private theorem tile44064 : Holds test 44064 44068 :=
  @tile test 44064 4 (by kernel_check_true)

private theorem tile44068 : Holds test 44068 44072 :=
  @tile test 44068 4 (by kernel_check_true)

private theorem tile44072 : Holds test 44072 44076 :=
  @tile test 44072 4 (by kernel_check_true)

private theorem tile44076 : Holds test 44076 44080 :=
  @tile test 44076 4 (by kernel_check_true)

private theorem tile44080 : Holds test 44080 44084 :=
  @tile test 44080 4 (by kernel_check_true)

private theorem tile44084 : Holds test 44084 44088 :=
  @tile test 44084 4 (by kernel_check_true)

private theorem tile44088 : Holds test 44088 44092 :=
  @tile test 44088 4 (by kernel_check_true)

private theorem tile44092 : Holds test 44092 44096 :=
  @tile test 44092 4 (by kernel_check_true)

private theorem tile44096 : Holds test 44096 44100 :=
  @tile test 44096 4 (by kernel_check_true)

private theorem tile44100 : Holds test 44100 44104 :=
  @tile test 44100 4 (by kernel_check_true)

private theorem tile44104 : Holds test 44104 44108 :=
  @tile test 44104 4 (by kernel_check_true)

private theorem tile44108 : Holds test 44108 44112 :=
  @tile test 44108 4 (by kernel_check_true)

private theorem tile44112 : Holds test 44112 44116 :=
  @tile test 44112 4 (by kernel_check_true)

private theorem tile44116 : Holds test 44116 44120 :=
  @tile test 44116 4 (by kernel_check_true)

private theorem tile44120 : Holds test 44120 44124 :=
  @tile test 44120 4 (by kernel_check_true)

private theorem tile44124 : Holds test 44124 44128 :=
  @tile test 44124 4 (by kernel_check_true)

private theorem tile44128 : Holds test 44128 44132 :=
  @tile test 44128 4 (by kernel_check_true)

private theorem tile44132 : Holds test 44132 44136 :=
  @tile test 44132 4 (by kernel_check_true)

private theorem tile44136 : Holds test 44136 44140 :=
  @tile test 44136 4 (by kernel_check_true)

private theorem tile44140 : Holds test 44140 44144 :=
  @tile test 44140 4 (by kernel_check_true)

private theorem tile44144 : Holds test 44144 44148 :=
  @tile test 44144 4 (by kernel_check_true)

private theorem tile44148 : Holds test 44148 44152 :=
  @tile test 44148 4 (by kernel_check_true)

private theorem tile44152 : Holds test 44152 44156 :=
  @tile test 44152 4 (by kernel_check_true)

private theorem tile44156 : Holds test 44156 44160 :=
  @tile test 44156 4 (by kernel_check_true)

private theorem tile44160 : Holds test 44160 44164 :=
  @tile test 44160 4 (by kernel_check_true)

private theorem tile44164 : Holds test 44164 44168 :=
  @tile test 44164 4 (by kernel_check_true)

private theorem tile44168 : Holds test 44168 44172 :=
  @tile test 44168 4 (by kernel_check_true)

private theorem tile44172 : Holds test 44172 44176 :=
  @tile test 44172 4 (by kernel_check_true)

private theorem tile44176 : Holds test 44176 44180 :=
  @tile test 44176 4 (by kernel_check_true)

private theorem tile44180 : Holds test 44180 44184 :=
  @tile test 44180 4 (by kernel_check_true)

private theorem tile44184 : Holds test 44184 44188 :=
  @tile test 44184 4 (by kernel_check_true)

private theorem tile44188 : Holds test 44188 44192 :=
  @tile test 44188 4 (by kernel_check_true)

private theorem tile44192 : Holds test 44192 44196 :=
  @tile test 44192 4 (by kernel_check_true)

private theorem tile44196 : Holds test 44196 44200 :=
  @tile test 44196 4 (by kernel_check_true)

private theorem tile44200 : Holds test 44200 44204 :=
  @tile test 44200 4 (by kernel_check_true)

private theorem tile44204 : Holds test 44204 44208 :=
  @tile test 44204 4 (by kernel_check_true)

private theorem tile44208 : Holds test 44208 44212 :=
  @tile test 44208 4 (by kernel_check_true)

private theorem tile44212 : Holds test 44212 44216 :=
  @tile test 44212 4 (by kernel_check_true)

private theorem tile44216 : Holds test 44216 44220 :=
  @tile test 44216 4 (by kernel_check_true)

private theorem tile44220 : Holds test 44220 44224 :=
  @tile test 44220 4 (by kernel_check_true)

private theorem tile44224 : Holds test 44224 44228 :=
  @tile test 44224 4 (by kernel_check_true)

private theorem tile44228 : Holds test 44228 44232 :=
  @tile test 44228 4 (by kernel_check_true)

private theorem tile44232 : Holds test 44232 44236 :=
  @tile test 44232 4 (by kernel_check_true)

private theorem tile44236 : Holds test 44236 44240 :=
  @tile test 44236 4 (by kernel_check_true)

private theorem tile44240 : Holds test 44240 44244 :=
  @tile test 44240 4 (by kernel_check_true)

private theorem tile44244 : Holds test 44244 44248 :=
  @tile test 44244 4 (by kernel_check_true)

private theorem tile44248 : Holds test 44248 44252 :=
  @tile test 44248 4 (by kernel_check_true)

private theorem tile44252 : Holds test 44252 44256 :=
  @tile test 44252 4 (by kernel_check_true)

private theorem tile44256 : Holds test 44256 44260 :=
  @tile test 44256 4 (by kernel_check_true)

private theorem tile44260 : Holds test 44260 44264 :=
  @tile test 44260 4 (by kernel_check_true)

private theorem tile44264 : Holds test 44264 44268 :=
  @tile test 44264 4 (by kernel_check_true)

private theorem tile44268 : Holds test 44268 44272 :=
  @tile test 44268 4 (by kernel_check_true)

private theorem tile44272 : Holds test 44272 44276 :=
  @tile test 44272 4 (by kernel_check_true)

private theorem tile44276 : Holds test 44276 44280 :=
  @tile test 44276 4 (by kernel_check_true)

private theorem tile44280 : Holds test 44280 44284 :=
  @tile test 44280 4 (by kernel_check_true)

private theorem tile44284 : Holds test 44284 44288 :=
  @tile test 44284 4 (by kernel_check_true)

theorem rows44032 : Holds test 44032 44288 :=
  (join (join (join (join (join (join tile44032 tile44036) (join tile44040 tile44044)) (join (join tile44048 tile44052) (join tile44056 tile44060))) (join (join (join tile44064 tile44068) (join tile44072 tile44076)) (join (join tile44080 tile44084) (join tile44088 tile44092)))) (join (join (join (join tile44096 tile44100) (join tile44104 tile44108)) (join (join tile44112 tile44116) (join tile44120 tile44124))) (join (join (join tile44128 tile44132) (join tile44136 tile44140)) (join (join tile44144 tile44148) (join tile44152 tile44156))))) (join (join (join (join (join tile44160 tile44164) (join tile44168 tile44172)) (join (join tile44176 tile44180) (join tile44184 tile44188))) (join (join (join tile44192 tile44196) (join tile44200 tile44204)) (join (join tile44208 tile44212) (join tile44216 tile44220)))) (join (join (join (join tile44224 tile44228) (join tile44232 tile44236)) (join (join tile44240 tile44244) (join tile44248 tile44252))) (join (join (join tile44256 tile44260) (join tile44264 tile44268)) (join (join tile44272 tile44276) (join tile44280 tile44284))))))

end Levine.RankThreeLowModel
