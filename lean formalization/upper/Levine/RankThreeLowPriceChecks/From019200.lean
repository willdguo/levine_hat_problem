import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile19200 : Holds test 19200 19204 :=
  @tile test 19200 4 (by kernel_check_true)

private theorem tile19204 : Holds test 19204 19208 :=
  @tile test 19204 4 (by kernel_check_true)

private theorem tile19208 : Holds test 19208 19212 :=
  @tile test 19208 4 (by kernel_check_true)

private theorem tile19212 : Holds test 19212 19216 :=
  @tile test 19212 4 (by kernel_check_true)

private theorem tile19216 : Holds test 19216 19220 :=
  @tile test 19216 4 (by kernel_check_true)

private theorem tile19220 : Holds test 19220 19224 :=
  @tile test 19220 4 (by kernel_check_true)

private theorem tile19224 : Holds test 19224 19228 :=
  @tile test 19224 4 (by kernel_check_true)

private theorem tile19228 : Holds test 19228 19232 :=
  @tile test 19228 4 (by kernel_check_true)

private theorem tile19232 : Holds test 19232 19236 :=
  @tile test 19232 4 (by kernel_check_true)

private theorem tile19236 : Holds test 19236 19240 :=
  @tile test 19236 4 (by kernel_check_true)

private theorem tile19240 : Holds test 19240 19244 :=
  @tile test 19240 4 (by kernel_check_true)

private theorem tile19244 : Holds test 19244 19248 :=
  @tile test 19244 4 (by kernel_check_true)

private theorem tile19248 : Holds test 19248 19252 :=
  @tile test 19248 4 (by kernel_check_true)

private theorem tile19252 : Holds test 19252 19256 :=
  @tile test 19252 4 (by kernel_check_true)

private theorem tile19256 : Holds test 19256 19260 :=
  @tile test 19256 4 (by kernel_check_true)

private theorem tile19260 : Holds test 19260 19264 :=
  @tile test 19260 4 (by kernel_check_true)

private theorem tile19264 : Holds test 19264 19268 :=
  @tile test 19264 4 (by kernel_check_true)

private theorem tile19268 : Holds test 19268 19272 :=
  @tile test 19268 4 (by kernel_check_true)

private theorem tile19272 : Holds test 19272 19276 :=
  @tile test 19272 4 (by kernel_check_true)

private theorem tile19276 : Holds test 19276 19280 :=
  @tile test 19276 4 (by kernel_check_true)

private theorem tile19280 : Holds test 19280 19284 :=
  @tile test 19280 4 (by kernel_check_true)

private theorem tile19284 : Holds test 19284 19288 :=
  @tile test 19284 4 (by kernel_check_true)

private theorem tile19288 : Holds test 19288 19292 :=
  @tile test 19288 4 (by kernel_check_true)

private theorem tile19292 : Holds test 19292 19296 :=
  @tile test 19292 4 (by kernel_check_true)

private theorem tile19296 : Holds test 19296 19300 :=
  @tile test 19296 4 (by kernel_check_true)

private theorem tile19300 : Holds test 19300 19304 :=
  @tile test 19300 4 (by kernel_check_true)

private theorem tile19304 : Holds test 19304 19308 :=
  @tile test 19304 4 (by kernel_check_true)

private theorem tile19308 : Holds test 19308 19312 :=
  @tile test 19308 4 (by kernel_check_true)

private theorem tile19312 : Holds test 19312 19316 :=
  @tile test 19312 4 (by kernel_check_true)

private theorem tile19316 : Holds test 19316 19320 :=
  @tile test 19316 4 (by kernel_check_true)

private theorem tile19320 : Holds test 19320 19324 :=
  @tile test 19320 4 (by kernel_check_true)

private theorem tile19324 : Holds test 19324 19328 :=
  @tile test 19324 4 (by kernel_check_true)

private theorem tile19328 : Holds test 19328 19332 :=
  @tile test 19328 4 (by kernel_check_true)

private theorem tile19332 : Holds test 19332 19336 :=
  @tile test 19332 4 (by kernel_check_true)

private theorem tile19336 : Holds test 19336 19340 :=
  @tile test 19336 4 (by kernel_check_true)

private theorem tile19340 : Holds test 19340 19344 :=
  @tile test 19340 4 (by kernel_check_true)

private theorem tile19344 : Holds test 19344 19348 :=
  @tile test 19344 4 (by kernel_check_true)

private theorem tile19348 : Holds test 19348 19352 :=
  @tile test 19348 4 (by kernel_check_true)

private theorem tile19352 : Holds test 19352 19356 :=
  @tile test 19352 4 (by kernel_check_true)

private theorem tile19356 : Holds test 19356 19360 :=
  @tile test 19356 4 (by kernel_check_true)

private theorem tile19360 : Holds test 19360 19364 :=
  @tile test 19360 4 (by kernel_check_true)

private theorem tile19364 : Holds test 19364 19368 :=
  @tile test 19364 4 (by kernel_check_true)

private theorem tile19368 : Holds test 19368 19372 :=
  @tile test 19368 4 (by kernel_check_true)

private theorem tile19372 : Holds test 19372 19376 :=
  @tile test 19372 4 (by kernel_check_true)

private theorem tile19376 : Holds test 19376 19380 :=
  @tile test 19376 4 (by kernel_check_true)

private theorem tile19380 : Holds test 19380 19384 :=
  @tile test 19380 4 (by kernel_check_true)

private theorem tile19384 : Holds test 19384 19388 :=
  @tile test 19384 4 (by kernel_check_true)

private theorem tile19388 : Holds test 19388 19392 :=
  @tile test 19388 4 (by kernel_check_true)

private theorem tile19392 : Holds test 19392 19396 :=
  @tile test 19392 4 (by kernel_check_true)

private theorem tile19396 : Holds test 19396 19400 :=
  @tile test 19396 4 (by kernel_check_true)

private theorem tile19400 : Holds test 19400 19404 :=
  @tile test 19400 4 (by kernel_check_true)

private theorem tile19404 : Holds test 19404 19408 :=
  @tile test 19404 4 (by kernel_check_true)

private theorem tile19408 : Holds test 19408 19412 :=
  @tile test 19408 4 (by kernel_check_true)

private theorem tile19412 : Holds test 19412 19416 :=
  @tile test 19412 4 (by kernel_check_true)

private theorem tile19416 : Holds test 19416 19420 :=
  @tile test 19416 4 (by kernel_check_true)

private theorem tile19420 : Holds test 19420 19424 :=
  @tile test 19420 4 (by kernel_check_true)

private theorem tile19424 : Holds test 19424 19428 :=
  @tile test 19424 4 (by kernel_check_true)

private theorem tile19428 : Holds test 19428 19432 :=
  @tile test 19428 4 (by kernel_check_true)

private theorem tile19432 : Holds test 19432 19436 :=
  @tile test 19432 4 (by kernel_check_true)

private theorem tile19436 : Holds test 19436 19440 :=
  @tile test 19436 4 (by kernel_check_true)

private theorem tile19440 : Holds test 19440 19444 :=
  @tile test 19440 4 (by kernel_check_true)

private theorem tile19444 : Holds test 19444 19448 :=
  @tile test 19444 4 (by kernel_check_true)

private theorem tile19448 : Holds test 19448 19452 :=
  @tile test 19448 4 (by kernel_check_true)

private theorem tile19452 : Holds test 19452 19456 :=
  @tile test 19452 4 (by kernel_check_true)

theorem rows19200 : Holds test 19200 19456 :=
  (join (join (join (join (join (join tile19200 tile19204) (join tile19208 tile19212)) (join (join tile19216 tile19220) (join tile19224 tile19228))) (join (join (join tile19232 tile19236) (join tile19240 tile19244)) (join (join tile19248 tile19252) (join tile19256 tile19260)))) (join (join (join (join tile19264 tile19268) (join tile19272 tile19276)) (join (join tile19280 tile19284) (join tile19288 tile19292))) (join (join (join tile19296 tile19300) (join tile19304 tile19308)) (join (join tile19312 tile19316) (join tile19320 tile19324))))) (join (join (join (join (join tile19328 tile19332) (join tile19336 tile19340)) (join (join tile19344 tile19348) (join tile19352 tile19356))) (join (join (join tile19360 tile19364) (join tile19368 tile19372)) (join (join tile19376 tile19380) (join tile19384 tile19388)))) (join (join (join (join tile19392 tile19396) (join tile19400 tile19404)) (join (join tile19408 tile19412) (join tile19416 tile19420))) (join (join (join tile19424 tile19428) (join tile19432 tile19436)) (join (join tile19440 tile19444) (join tile19448 tile19452))))))

end Levine.RankThreeLowModel
