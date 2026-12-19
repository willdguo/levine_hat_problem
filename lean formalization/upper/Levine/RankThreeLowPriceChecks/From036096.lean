import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile36096 : Holds test 36096 36100 :=
  @tile test 36096 4 (by kernel_check_true)

private theorem tile36100 : Holds test 36100 36104 :=
  @tile test 36100 4 (by kernel_check_true)

private theorem tile36104 : Holds test 36104 36108 :=
  @tile test 36104 4 (by kernel_check_true)

private theorem tile36108 : Holds test 36108 36112 :=
  @tile test 36108 4 (by kernel_check_true)

private theorem tile36112 : Holds test 36112 36116 :=
  @tile test 36112 4 (by kernel_check_true)

private theorem tile36116 : Holds test 36116 36120 :=
  @tile test 36116 4 (by kernel_check_true)

private theorem tile36120 : Holds test 36120 36124 :=
  @tile test 36120 4 (by kernel_check_true)

private theorem tile36124 : Holds test 36124 36128 :=
  @tile test 36124 4 (by kernel_check_true)

private theorem tile36128 : Holds test 36128 36132 :=
  @tile test 36128 4 (by kernel_check_true)

private theorem tile36132 : Holds test 36132 36136 :=
  @tile test 36132 4 (by kernel_check_true)

private theorem tile36136 : Holds test 36136 36140 :=
  @tile test 36136 4 (by kernel_check_true)

private theorem tile36140 : Holds test 36140 36144 :=
  @tile test 36140 4 (by kernel_check_true)

private theorem tile36144 : Holds test 36144 36148 :=
  @tile test 36144 4 (by kernel_check_true)

private theorem tile36148 : Holds test 36148 36152 :=
  @tile test 36148 4 (by kernel_check_true)

private theorem tile36152 : Holds test 36152 36156 :=
  @tile test 36152 4 (by kernel_check_true)

private theorem tile36156 : Holds test 36156 36160 :=
  @tile test 36156 4 (by kernel_check_true)

private theorem tile36160 : Holds test 36160 36164 :=
  @tile test 36160 4 (by kernel_check_true)

private theorem tile36164 : Holds test 36164 36168 :=
  @tile test 36164 4 (by kernel_check_true)

private theorem tile36168 : Holds test 36168 36172 :=
  @tile test 36168 4 (by kernel_check_true)

private theorem tile36172 : Holds test 36172 36176 :=
  @tile test 36172 4 (by kernel_check_true)

private theorem tile36176 : Holds test 36176 36180 :=
  @tile test 36176 4 (by kernel_check_true)

private theorem tile36180 : Holds test 36180 36184 :=
  @tile test 36180 4 (by kernel_check_true)

private theorem tile36184 : Holds test 36184 36188 :=
  @tile test 36184 4 (by kernel_check_true)

private theorem tile36188 : Holds test 36188 36192 :=
  @tile test 36188 4 (by kernel_check_true)

private theorem tile36192 : Holds test 36192 36196 :=
  @tile test 36192 4 (by kernel_check_true)

private theorem tile36196 : Holds test 36196 36200 :=
  @tile test 36196 4 (by kernel_check_true)

private theorem tile36200 : Holds test 36200 36204 :=
  @tile test 36200 4 (by kernel_check_true)

private theorem tile36204 : Holds test 36204 36208 :=
  @tile test 36204 4 (by kernel_check_true)

private theorem tile36208 : Holds test 36208 36212 :=
  @tile test 36208 4 (by kernel_check_true)

private theorem tile36212 : Holds test 36212 36216 :=
  @tile test 36212 4 (by kernel_check_true)

private theorem tile36216 : Holds test 36216 36220 :=
  @tile test 36216 4 (by kernel_check_true)

private theorem tile36220 : Holds test 36220 36224 :=
  @tile test 36220 4 (by kernel_check_true)

private theorem tile36224 : Holds test 36224 36228 :=
  @tile test 36224 4 (by kernel_check_true)

private theorem tile36228 : Holds test 36228 36232 :=
  @tile test 36228 4 (by kernel_check_true)

private theorem tile36232 : Holds test 36232 36236 :=
  @tile test 36232 4 (by kernel_check_true)

private theorem tile36236 : Holds test 36236 36240 :=
  @tile test 36236 4 (by kernel_check_true)

private theorem tile36240 : Holds test 36240 36244 :=
  @tile test 36240 4 (by kernel_check_true)

private theorem tile36244 : Holds test 36244 36248 :=
  @tile test 36244 4 (by kernel_check_true)

private theorem tile36248 : Holds test 36248 36252 :=
  @tile test 36248 4 (by kernel_check_true)

private theorem tile36252 : Holds test 36252 36256 :=
  @tile test 36252 4 (by kernel_check_true)

private theorem tile36256 : Holds test 36256 36260 :=
  @tile test 36256 4 (by kernel_check_true)

private theorem tile36260 : Holds test 36260 36264 :=
  @tile test 36260 4 (by kernel_check_true)

private theorem tile36264 : Holds test 36264 36268 :=
  @tile test 36264 4 (by kernel_check_true)

private theorem tile36268 : Holds test 36268 36272 :=
  @tile test 36268 4 (by kernel_check_true)

private theorem tile36272 : Holds test 36272 36276 :=
  @tile test 36272 4 (by kernel_check_true)

private theorem tile36276 : Holds test 36276 36280 :=
  @tile test 36276 4 (by kernel_check_true)

private theorem tile36280 : Holds test 36280 36284 :=
  @tile test 36280 4 (by kernel_check_true)

private theorem tile36284 : Holds test 36284 36288 :=
  @tile test 36284 4 (by kernel_check_true)

private theorem tile36288 : Holds test 36288 36292 :=
  @tile test 36288 4 (by kernel_check_true)

private theorem tile36292 : Holds test 36292 36296 :=
  @tile test 36292 4 (by kernel_check_true)

private theorem tile36296 : Holds test 36296 36300 :=
  @tile test 36296 4 (by kernel_check_true)

private theorem tile36300 : Holds test 36300 36304 :=
  @tile test 36300 4 (by kernel_check_true)

private theorem tile36304 : Holds test 36304 36308 :=
  @tile test 36304 4 (by kernel_check_true)

private theorem tile36308 : Holds test 36308 36312 :=
  @tile test 36308 4 (by kernel_check_true)

private theorem tile36312 : Holds test 36312 36316 :=
  @tile test 36312 4 (by kernel_check_true)

private theorem tile36316 : Holds test 36316 36320 :=
  @tile test 36316 4 (by kernel_check_true)

private theorem tile36320 : Holds test 36320 36324 :=
  @tile test 36320 4 (by kernel_check_true)

private theorem tile36324 : Holds test 36324 36328 :=
  @tile test 36324 4 (by kernel_check_true)

private theorem tile36328 : Holds test 36328 36332 :=
  @tile test 36328 4 (by kernel_check_true)

private theorem tile36332 : Holds test 36332 36336 :=
  @tile test 36332 4 (by kernel_check_true)

private theorem tile36336 : Holds test 36336 36340 :=
  @tile test 36336 4 (by kernel_check_true)

private theorem tile36340 : Holds test 36340 36344 :=
  @tile test 36340 4 (by kernel_check_true)

private theorem tile36344 : Holds test 36344 36348 :=
  @tile test 36344 4 (by kernel_check_true)

private theorem tile36348 : Holds test 36348 36352 :=
  @tile test 36348 4 (by kernel_check_true)

theorem rows36096 : Holds test 36096 36352 :=
  (join (join (join (join (join (join tile36096 tile36100) (join tile36104 tile36108)) (join (join tile36112 tile36116) (join tile36120 tile36124))) (join (join (join tile36128 tile36132) (join tile36136 tile36140)) (join (join tile36144 tile36148) (join tile36152 tile36156)))) (join (join (join (join tile36160 tile36164) (join tile36168 tile36172)) (join (join tile36176 tile36180) (join tile36184 tile36188))) (join (join (join tile36192 tile36196) (join tile36200 tile36204)) (join (join tile36208 tile36212) (join tile36216 tile36220))))) (join (join (join (join (join tile36224 tile36228) (join tile36232 tile36236)) (join (join tile36240 tile36244) (join tile36248 tile36252))) (join (join (join tile36256 tile36260) (join tile36264 tile36268)) (join (join tile36272 tile36276) (join tile36280 tile36284)))) (join (join (join (join tile36288 tile36292) (join tile36296 tile36300)) (join (join tile36304 tile36308) (join tile36312 tile36316))) (join (join (join tile36320 tile36324) (join tile36328 tile36332)) (join (join tile36336 tile36340) (join tile36344 tile36348))))))

end Levine.RankThreeLowModel
