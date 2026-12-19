import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile14080 : Holds test 14080 14084 :=
  @tile test 14080 4 (by kernel_check_true)

private theorem tile14084 : Holds test 14084 14088 :=
  @tile test 14084 4 (by kernel_check_true)

private theorem tile14088 : Holds test 14088 14092 :=
  @tile test 14088 4 (by kernel_check_true)

private theorem tile14092 : Holds test 14092 14096 :=
  @tile test 14092 4 (by kernel_check_true)

private theorem tile14096 : Holds test 14096 14100 :=
  @tile test 14096 4 (by kernel_check_true)

private theorem tile14100 : Holds test 14100 14104 :=
  @tile test 14100 4 (by kernel_check_true)

private theorem tile14104 : Holds test 14104 14108 :=
  @tile test 14104 4 (by kernel_check_true)

private theorem tile14108 : Holds test 14108 14112 :=
  @tile test 14108 4 (by kernel_check_true)

private theorem tile14112 : Holds test 14112 14116 :=
  @tile test 14112 4 (by kernel_check_true)

private theorem tile14116 : Holds test 14116 14120 :=
  @tile test 14116 4 (by kernel_check_true)

private theorem tile14120 : Holds test 14120 14124 :=
  @tile test 14120 4 (by kernel_check_true)

private theorem tile14124 : Holds test 14124 14128 :=
  @tile test 14124 4 (by kernel_check_true)

private theorem tile14128 : Holds test 14128 14132 :=
  @tile test 14128 4 (by kernel_check_true)

private theorem tile14132 : Holds test 14132 14136 :=
  @tile test 14132 4 (by kernel_check_true)

private theorem tile14136 : Holds test 14136 14140 :=
  @tile test 14136 4 (by kernel_check_true)

private theorem tile14140 : Holds test 14140 14144 :=
  @tile test 14140 4 (by kernel_check_true)

private theorem tile14144 : Holds test 14144 14148 :=
  @tile test 14144 4 (by kernel_check_true)

private theorem tile14148 : Holds test 14148 14152 :=
  @tile test 14148 4 (by kernel_check_true)

private theorem tile14152 : Holds test 14152 14156 :=
  @tile test 14152 4 (by kernel_check_true)

private theorem tile14156 : Holds test 14156 14160 :=
  @tile test 14156 4 (by kernel_check_true)

private theorem tile14160 : Holds test 14160 14164 :=
  @tile test 14160 4 (by kernel_check_true)

private theorem tile14164 : Holds test 14164 14168 :=
  @tile test 14164 4 (by kernel_check_true)

private theorem tile14168 : Holds test 14168 14172 :=
  @tile test 14168 4 (by kernel_check_true)

private theorem tile14172 : Holds test 14172 14176 :=
  @tile test 14172 4 (by kernel_check_true)

private theorem tile14176 : Holds test 14176 14177 :=
  @tile test 14176 1 (by kernel_check_true)

private theorem tile14177 : Holds test 14177 14178 :=
  @tile test 14177 1 (by kernel_check_true)

private theorem tile14178 : Holds test 14178 14179 :=
  @tile test 14178 1 (by kernel_check_true)

private theorem tile14179 : Holds test 14179 14180 :=
  @tile test 14179 1 (by kernel_check_true)

private theorem tile14180 : Holds test 14180 14184 :=
  @tile test 14180 4 (by kernel_check_true)

private theorem tile14184 : Holds test 14184 14188 :=
  @tile test 14184 4 (by kernel_check_true)

private theorem tile14188 : Holds test 14188 14192 :=
  @tile test 14188 4 (by kernel_check_true)

private theorem tile14192 : Holds test 14192 14196 :=
  @tile test 14192 4 (by kernel_check_true)

private theorem tile14196 : Holds test 14196 14200 :=
  @tile test 14196 4 (by kernel_check_true)

private theorem tile14200 : Holds test 14200 14204 :=
  @tile test 14200 4 (by kernel_check_true)

private theorem tile14204 : Holds test 14204 14208 :=
  @tile test 14204 4 (by kernel_check_true)

private theorem tile14208 : Holds test 14208 14212 :=
  @tile test 14208 4 (by kernel_check_true)

private theorem tile14212 : Holds test 14212 14216 :=
  @tile test 14212 4 (by kernel_check_true)

private theorem tile14216 : Holds test 14216 14220 :=
  @tile test 14216 4 (by kernel_check_true)

private theorem tile14220 : Holds test 14220 14224 :=
  @tile test 14220 4 (by kernel_check_true)

private theorem tile14224 : Holds test 14224 14228 :=
  @tile test 14224 4 (by kernel_check_true)

private theorem tile14228 : Holds test 14228 14232 :=
  @tile test 14228 4 (by kernel_check_true)

private theorem tile14232 : Holds test 14232 14236 :=
  @tile test 14232 4 (by kernel_check_true)

private theorem tile14236 : Holds test 14236 14240 :=
  @tile test 14236 4 (by kernel_check_true)

private theorem tile14240 : Holds test 14240 14244 :=
  @tile test 14240 4 (by kernel_check_true)

private theorem tile14244 : Holds test 14244 14248 :=
  @tile test 14244 4 (by kernel_check_true)

private theorem tile14248 : Holds test 14248 14252 :=
  @tile test 14248 4 (by kernel_check_true)

private theorem tile14252 : Holds test 14252 14256 :=
  @tile test 14252 4 (by kernel_check_true)

private theorem tile14256 : Holds test 14256 14260 :=
  @tile test 14256 4 (by kernel_check_true)

private theorem tile14260 : Holds test 14260 14264 :=
  @tile test 14260 4 (by kernel_check_true)

private theorem tile14264 : Holds test 14264 14268 :=
  @tile test 14264 4 (by kernel_check_true)

private theorem tile14268 : Holds test 14268 14272 :=
  @tile test 14268 4 (by kernel_check_true)

private theorem tile14272 : Holds test 14272 14276 :=
  @tile test 14272 4 (by kernel_check_true)

private theorem tile14276 : Holds test 14276 14280 :=
  @tile test 14276 4 (by kernel_check_true)

private theorem tile14280 : Holds test 14280 14284 :=
  @tile test 14280 4 (by kernel_check_true)

private theorem tile14284 : Holds test 14284 14288 :=
  @tile test 14284 4 (by kernel_check_true)

private theorem tile14288 : Holds test 14288 14292 :=
  @tile test 14288 4 (by kernel_check_true)

private theorem tile14292 : Holds test 14292 14296 :=
  @tile test 14292 4 (by kernel_check_true)

private theorem tile14296 : Holds test 14296 14300 :=
  @tile test 14296 4 (by kernel_check_true)

private theorem tile14300 : Holds test 14300 14304 :=
  @tile test 14300 4 (by kernel_check_true)

private theorem tile14304 : Holds test 14304 14308 :=
  @tile test 14304 4 (by kernel_check_true)

private theorem tile14308 : Holds test 14308 14312 :=
  @tile test 14308 4 (by kernel_check_true)

private theorem tile14312 : Holds test 14312 14316 :=
  @tile test 14312 4 (by kernel_check_true)

private theorem tile14316 : Holds test 14316 14320 :=
  @tile test 14316 4 (by kernel_check_true)

private theorem tile14320 : Holds test 14320 14324 :=
  @tile test 14320 4 (by kernel_check_true)

private theorem tile14324 : Holds test 14324 14328 :=
  @tile test 14324 4 (by kernel_check_true)

private theorem tile14328 : Holds test 14328 14332 :=
  @tile test 14328 4 (by kernel_check_true)

private theorem tile14332 : Holds test 14332 14336 :=
  @tile test 14332 4 (by kernel_check_true)

theorem rows14080 : Holds test 14080 14336 :=
  (join (join (join (join (join (join tile14080 tile14084) (join tile14088 tile14092)) (join (join tile14096 tile14100) (join tile14104 tile14108))) (join (join (join tile14112 tile14116) (join tile14120 tile14124)) (join (join tile14128 tile14132) (join tile14136 tile14140)))) (join (join (join (join tile14144 tile14148) (join tile14152 tile14156)) (join (join tile14160 tile14164) (join tile14168 tile14172))) (join (join (join tile14176 tile14177) (join tile14178 tile14179)) (join (join tile14180 tile14184) (join tile14188 (join tile14192 tile14196)))))) (join (join (join (join (join tile14200 tile14204) (join tile14208 tile14212)) (join (join tile14216 tile14220) (join tile14224 tile14228))) (join (join (join tile14232 tile14236) (join tile14240 tile14244)) (join (join tile14248 tile14252) (join tile14256 (join tile14260 tile14264))))) (join (join (join (join tile14268 tile14272) (join tile14276 tile14280)) (join (join tile14284 tile14288) (join tile14292 tile14296))) (join (join (join tile14300 tile14304) (join tile14308 tile14312)) (join (join tile14316 tile14320) (join tile14324 (join tile14328 tile14332)))))))

end Levine.RankThreeLowModel
