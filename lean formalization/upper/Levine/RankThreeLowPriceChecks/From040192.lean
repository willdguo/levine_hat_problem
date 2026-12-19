import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile40192 : Holds test 40192 40196 :=
  @tile test 40192 4 (by kernel_check_true)

private theorem tile40196 : Holds test 40196 40200 :=
  @tile test 40196 4 (by kernel_check_true)

private theorem tile40200 : Holds test 40200 40204 :=
  @tile test 40200 4 (by kernel_check_true)

private theorem tile40204 : Holds test 40204 40208 :=
  @tile test 40204 4 (by kernel_check_true)

private theorem tile40208 : Holds test 40208 40212 :=
  @tile test 40208 4 (by kernel_check_true)

private theorem tile40212 : Holds test 40212 40216 :=
  @tile test 40212 4 (by kernel_check_true)

private theorem tile40216 : Holds test 40216 40220 :=
  @tile test 40216 4 (by kernel_check_true)

private theorem tile40220 : Holds test 40220 40224 :=
  @tile test 40220 4 (by kernel_check_true)

private theorem tile40224 : Holds test 40224 40228 :=
  @tile test 40224 4 (by kernel_check_true)

private theorem tile40228 : Holds test 40228 40232 :=
  @tile test 40228 4 (by kernel_check_true)

private theorem tile40232 : Holds test 40232 40236 :=
  @tile test 40232 4 (by kernel_check_true)

private theorem tile40236 : Holds test 40236 40240 :=
  @tile test 40236 4 (by kernel_check_true)

private theorem tile40240 : Holds test 40240 40244 :=
  @tile test 40240 4 (by kernel_check_true)

private theorem tile40244 : Holds test 40244 40248 :=
  @tile test 40244 4 (by kernel_check_true)

private theorem tile40248 : Holds test 40248 40252 :=
  @tile test 40248 4 (by kernel_check_true)

private theorem tile40252 : Holds test 40252 40256 :=
  @tile test 40252 4 (by kernel_check_true)

private theorem tile40256 : Holds test 40256 40260 :=
  @tile test 40256 4 (by kernel_check_true)

private theorem tile40260 : Holds test 40260 40264 :=
  @tile test 40260 4 (by kernel_check_true)

private theorem tile40264 : Holds test 40264 40268 :=
  @tile test 40264 4 (by kernel_check_true)

private theorem tile40268 : Holds test 40268 40272 :=
  @tile test 40268 4 (by kernel_check_true)

private theorem tile40272 : Holds test 40272 40276 :=
  @tile test 40272 4 (by kernel_check_true)

private theorem tile40276 : Holds test 40276 40280 :=
  @tile test 40276 4 (by kernel_check_true)

private theorem tile40280 : Holds test 40280 40284 :=
  @tile test 40280 4 (by kernel_check_true)

private theorem tile40284 : Holds test 40284 40288 :=
  @tile test 40284 4 (by kernel_check_true)

private theorem tile40288 : Holds test 40288 40292 :=
  @tile test 40288 4 (by kernel_check_true)

private theorem tile40292 : Holds test 40292 40296 :=
  @tile test 40292 4 (by kernel_check_true)

private theorem tile40296 : Holds test 40296 40300 :=
  @tile test 40296 4 (by kernel_check_true)

private theorem tile40300 : Holds test 40300 40304 :=
  @tile test 40300 4 (by kernel_check_true)

private theorem tile40304 : Holds test 40304 40308 :=
  @tile test 40304 4 (by kernel_check_true)

private theorem tile40308 : Holds test 40308 40312 :=
  @tile test 40308 4 (by kernel_check_true)

private theorem tile40312 : Holds test 40312 40316 :=
  @tile test 40312 4 (by kernel_check_true)

private theorem tile40316 : Holds test 40316 40320 :=
  @tile test 40316 4 (by kernel_check_true)

private theorem tile40320 : Holds test 40320 40324 :=
  @tile test 40320 4 (by kernel_check_true)

private theorem tile40324 : Holds test 40324 40328 :=
  @tile test 40324 4 (by kernel_check_true)

private theorem tile40328 : Holds test 40328 40332 :=
  @tile test 40328 4 (by kernel_check_true)

private theorem tile40332 : Holds test 40332 40336 :=
  @tile test 40332 4 (by kernel_check_true)

private theorem tile40336 : Holds test 40336 40340 :=
  @tile test 40336 4 (by kernel_check_true)

private theorem tile40340 : Holds test 40340 40344 :=
  @tile test 40340 4 (by kernel_check_true)

private theorem tile40344 : Holds test 40344 40348 :=
  @tile test 40344 4 (by kernel_check_true)

private theorem tile40348 : Holds test 40348 40352 :=
  @tile test 40348 4 (by kernel_check_true)

private theorem tile40352 : Holds test 40352 40356 :=
  @tile test 40352 4 (by kernel_check_true)

private theorem tile40356 : Holds test 40356 40360 :=
  @tile test 40356 4 (by kernel_check_true)

private theorem tile40360 : Holds test 40360 40364 :=
  @tile test 40360 4 (by kernel_check_true)

private theorem tile40364 : Holds test 40364 40368 :=
  @tile test 40364 4 (by kernel_check_true)

private theorem tile40368 : Holds test 40368 40372 :=
  @tile test 40368 4 (by kernel_check_true)

private theorem tile40372 : Holds test 40372 40376 :=
  @tile test 40372 4 (by kernel_check_true)

private theorem tile40376 : Holds test 40376 40380 :=
  @tile test 40376 4 (by kernel_check_true)

private theorem tile40380 : Holds test 40380 40384 :=
  @tile test 40380 4 (by kernel_check_true)

private theorem tile40384 : Holds test 40384 40388 :=
  @tile test 40384 4 (by kernel_check_true)

private theorem tile40388 : Holds test 40388 40392 :=
  @tile test 40388 4 (by kernel_check_true)

private theorem tile40392 : Holds test 40392 40396 :=
  @tile test 40392 4 (by kernel_check_true)

private theorem tile40396 : Holds test 40396 40400 :=
  @tile test 40396 4 (by kernel_check_true)

private theorem tile40400 : Holds test 40400 40404 :=
  @tile test 40400 4 (by kernel_check_true)

private theorem tile40404 : Holds test 40404 40408 :=
  @tile test 40404 4 (by kernel_check_true)

private theorem tile40408 : Holds test 40408 40412 :=
  @tile test 40408 4 (by kernel_check_true)

private theorem tile40412 : Holds test 40412 40416 :=
  @tile test 40412 4 (by kernel_check_true)

private theorem tile40416 : Holds test 40416 40420 :=
  @tile test 40416 4 (by kernel_check_true)

private theorem tile40420 : Holds test 40420 40424 :=
  @tile test 40420 4 (by kernel_check_true)

private theorem tile40424 : Holds test 40424 40428 :=
  @tile test 40424 4 (by kernel_check_true)

private theorem tile40428 : Holds test 40428 40432 :=
  @tile test 40428 4 (by kernel_check_true)

private theorem tile40432 : Holds test 40432 40436 :=
  @tile test 40432 4 (by kernel_check_true)

private theorem tile40436 : Holds test 40436 40440 :=
  @tile test 40436 4 (by kernel_check_true)

private theorem tile40440 : Holds test 40440 40444 :=
  @tile test 40440 4 (by kernel_check_true)

private theorem tile40444 : Holds test 40444 40448 :=
  @tile test 40444 4 (by kernel_check_true)

theorem rows40192 : Holds test 40192 40448 :=
  (join (join (join (join (join (join tile40192 tile40196) (join tile40200 tile40204)) (join (join tile40208 tile40212) (join tile40216 tile40220))) (join (join (join tile40224 tile40228) (join tile40232 tile40236)) (join (join tile40240 tile40244) (join tile40248 tile40252)))) (join (join (join (join tile40256 tile40260) (join tile40264 tile40268)) (join (join tile40272 tile40276) (join tile40280 tile40284))) (join (join (join tile40288 tile40292) (join tile40296 tile40300)) (join (join tile40304 tile40308) (join tile40312 tile40316))))) (join (join (join (join (join tile40320 tile40324) (join tile40328 tile40332)) (join (join tile40336 tile40340) (join tile40344 tile40348))) (join (join (join tile40352 tile40356) (join tile40360 tile40364)) (join (join tile40368 tile40372) (join tile40376 tile40380)))) (join (join (join (join tile40384 tile40388) (join tile40392 tile40396)) (join (join tile40400 tile40404) (join tile40408 tile40412))) (join (join (join tile40416 tile40420) (join tile40424 tile40428)) (join (join tile40432 tile40436) (join tile40440 tile40444))))))

end Levine.RankThreeLowModel
