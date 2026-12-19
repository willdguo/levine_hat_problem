import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile31232 : Holds test 31232 31236 :=
  @tile test 31232 4 (by kernel_check_true)

private theorem tile31236 : Holds test 31236 31240 :=
  @tile test 31236 4 (by kernel_check_true)

private theorem tile31240 : Holds test 31240 31244 :=
  @tile test 31240 4 (by kernel_check_true)

private theorem tile31244 : Holds test 31244 31248 :=
  @tile test 31244 4 (by kernel_check_true)

private theorem tile31248 : Holds test 31248 31252 :=
  @tile test 31248 4 (by kernel_check_true)

private theorem tile31252 : Holds test 31252 31256 :=
  @tile test 31252 4 (by kernel_check_true)

private theorem tile31256 : Holds test 31256 31260 :=
  @tile test 31256 4 (by kernel_check_true)

private theorem tile31260 : Holds test 31260 31264 :=
  @tile test 31260 4 (by kernel_check_true)

private theorem tile31264 : Holds test 31264 31268 :=
  @tile test 31264 4 (by kernel_check_true)

private theorem tile31268 : Holds test 31268 31272 :=
  @tile test 31268 4 (by kernel_check_true)

private theorem tile31272 : Holds test 31272 31276 :=
  @tile test 31272 4 (by kernel_check_true)

private theorem tile31276 : Holds test 31276 31280 :=
  @tile test 31276 4 (by kernel_check_true)

private theorem tile31280 : Holds test 31280 31284 :=
  @tile test 31280 4 (by kernel_check_true)

private theorem tile31284 : Holds test 31284 31288 :=
  @tile test 31284 4 (by kernel_check_true)

private theorem tile31288 : Holds test 31288 31292 :=
  @tile test 31288 4 (by kernel_check_true)

private theorem tile31292 : Holds test 31292 31296 :=
  @tile test 31292 4 (by kernel_check_true)

private theorem tile31296 : Holds test 31296 31300 :=
  @tile test 31296 4 (by kernel_check_true)

private theorem tile31300 : Holds test 31300 31304 :=
  @tile test 31300 4 (by kernel_check_true)

private theorem tile31304 : Holds test 31304 31308 :=
  @tile test 31304 4 (by kernel_check_true)

private theorem tile31308 : Holds test 31308 31312 :=
  @tile test 31308 4 (by kernel_check_true)

private theorem tile31312 : Holds test 31312 31316 :=
  @tile test 31312 4 (by kernel_check_true)

private theorem tile31316 : Holds test 31316 31320 :=
  @tile test 31316 4 (by kernel_check_true)

private theorem tile31320 : Holds test 31320 31324 :=
  @tile test 31320 4 (by kernel_check_true)

private theorem tile31324 : Holds test 31324 31328 :=
  @tile test 31324 4 (by kernel_check_true)

private theorem tile31328 : Holds test 31328 31332 :=
  @tile test 31328 4 (by kernel_check_true)

private theorem tile31332 : Holds test 31332 31336 :=
  @tile test 31332 4 (by kernel_check_true)

private theorem tile31336 : Holds test 31336 31340 :=
  @tile test 31336 4 (by kernel_check_true)

private theorem tile31340 : Holds test 31340 31344 :=
  @tile test 31340 4 (by kernel_check_true)

private theorem tile31344 : Holds test 31344 31348 :=
  @tile test 31344 4 (by kernel_check_true)

private theorem tile31348 : Holds test 31348 31352 :=
  @tile test 31348 4 (by kernel_check_true)

private theorem tile31352 : Holds test 31352 31356 :=
  @tile test 31352 4 (by kernel_check_true)

private theorem tile31356 : Holds test 31356 31360 :=
  @tile test 31356 4 (by kernel_check_true)

private theorem tile31360 : Holds test 31360 31364 :=
  @tile test 31360 4 (by kernel_check_true)

private theorem tile31364 : Holds test 31364 31368 :=
  @tile test 31364 4 (by kernel_check_true)

private theorem tile31368 : Holds test 31368 31372 :=
  @tile test 31368 4 (by kernel_check_true)

private theorem tile31372 : Holds test 31372 31376 :=
  @tile test 31372 4 (by kernel_check_true)

private theorem tile31376 : Holds test 31376 31380 :=
  @tile test 31376 4 (by kernel_check_true)

private theorem tile31380 : Holds test 31380 31384 :=
  @tile test 31380 4 (by kernel_check_true)

private theorem tile31384 : Holds test 31384 31388 :=
  @tile test 31384 4 (by kernel_check_true)

private theorem tile31388 : Holds test 31388 31392 :=
  @tile test 31388 4 (by kernel_check_true)

private theorem tile31392 : Holds test 31392 31396 :=
  @tile test 31392 4 (by kernel_check_true)

private theorem tile31396 : Holds test 31396 31400 :=
  @tile test 31396 4 (by kernel_check_true)

private theorem tile31400 : Holds test 31400 31404 :=
  @tile test 31400 4 (by kernel_check_true)

private theorem tile31404 : Holds test 31404 31408 :=
  @tile test 31404 4 (by kernel_check_true)

private theorem tile31408 : Holds test 31408 31412 :=
  @tile test 31408 4 (by kernel_check_true)

private theorem tile31412 : Holds test 31412 31416 :=
  @tile test 31412 4 (by kernel_check_true)

private theorem tile31416 : Holds test 31416 31420 :=
  @tile test 31416 4 (by kernel_check_true)

private theorem tile31420 : Holds test 31420 31424 :=
  @tile test 31420 4 (by kernel_check_true)

private theorem tile31424 : Holds test 31424 31428 :=
  @tile test 31424 4 (by kernel_check_true)

private theorem tile31428 : Holds test 31428 31432 :=
  @tile test 31428 4 (by kernel_check_true)

private theorem tile31432 : Holds test 31432 31436 :=
  @tile test 31432 4 (by kernel_check_true)

private theorem tile31436 : Holds test 31436 31440 :=
  @tile test 31436 4 (by kernel_check_true)

private theorem tile31440 : Holds test 31440 31444 :=
  @tile test 31440 4 (by kernel_check_true)

private theorem tile31444 : Holds test 31444 31448 :=
  @tile test 31444 4 (by kernel_check_true)

private theorem tile31448 : Holds test 31448 31452 :=
  @tile test 31448 4 (by kernel_check_true)

private theorem tile31452 : Holds test 31452 31456 :=
  @tile test 31452 4 (by kernel_check_true)

private theorem tile31456 : Holds test 31456 31460 :=
  @tile test 31456 4 (by kernel_check_true)

private theorem tile31460 : Holds test 31460 31464 :=
  @tile test 31460 4 (by kernel_check_true)

private theorem tile31464 : Holds test 31464 31468 :=
  @tile test 31464 4 (by kernel_check_true)

private theorem tile31468 : Holds test 31468 31472 :=
  @tile test 31468 4 (by kernel_check_true)

private theorem tile31472 : Holds test 31472 31476 :=
  @tile test 31472 4 (by kernel_check_true)

private theorem tile31476 : Holds test 31476 31480 :=
  @tile test 31476 4 (by kernel_check_true)

private theorem tile31480 : Holds test 31480 31484 :=
  @tile test 31480 4 (by kernel_check_true)

private theorem tile31484 : Holds test 31484 31488 :=
  @tile test 31484 4 (by kernel_check_true)

theorem rows31232 : Holds test 31232 31488 :=
  (join (join (join (join (join (join tile31232 tile31236) (join tile31240 tile31244)) (join (join tile31248 tile31252) (join tile31256 tile31260))) (join (join (join tile31264 tile31268) (join tile31272 tile31276)) (join (join tile31280 tile31284) (join tile31288 tile31292)))) (join (join (join (join tile31296 tile31300) (join tile31304 tile31308)) (join (join tile31312 tile31316) (join tile31320 tile31324))) (join (join (join tile31328 tile31332) (join tile31336 tile31340)) (join (join tile31344 tile31348) (join tile31352 tile31356))))) (join (join (join (join (join tile31360 tile31364) (join tile31368 tile31372)) (join (join tile31376 tile31380) (join tile31384 tile31388))) (join (join (join tile31392 tile31396) (join tile31400 tile31404)) (join (join tile31408 tile31412) (join tile31416 tile31420)))) (join (join (join (join tile31424 tile31428) (join tile31432 tile31436)) (join (join tile31440 tile31444) (join tile31448 tile31452))) (join (join (join tile31456 tile31460) (join tile31464 tile31468)) (join (join tile31472 tile31476) (join tile31480 tile31484))))))

end Levine.RankThreeLowModel
