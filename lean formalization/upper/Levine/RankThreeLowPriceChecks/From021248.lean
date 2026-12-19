import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile21248 : Holds test 21248 21252 :=
  @tile test 21248 4 (by kernel_check_true)

private theorem tile21252 : Holds test 21252 21256 :=
  @tile test 21252 4 (by kernel_check_true)

private theorem tile21256 : Holds test 21256 21260 :=
  @tile test 21256 4 (by kernel_check_true)

private theorem tile21260 : Holds test 21260 21264 :=
  @tile test 21260 4 (by kernel_check_true)

private theorem tile21264 : Holds test 21264 21268 :=
  @tile test 21264 4 (by kernel_check_true)

private theorem tile21268 : Holds test 21268 21272 :=
  @tile test 21268 4 (by kernel_check_true)

private theorem tile21272 : Holds test 21272 21276 :=
  @tile test 21272 4 (by kernel_check_true)

private theorem tile21276 : Holds test 21276 21280 :=
  @tile test 21276 4 (by kernel_check_true)

private theorem tile21280 : Holds test 21280 21284 :=
  @tile test 21280 4 (by kernel_check_true)

private theorem tile21284 : Holds test 21284 21288 :=
  @tile test 21284 4 (by kernel_check_true)

private theorem tile21288 : Holds test 21288 21292 :=
  @tile test 21288 4 (by kernel_check_true)

private theorem tile21292 : Holds test 21292 21296 :=
  @tile test 21292 4 (by kernel_check_true)

private theorem tile21296 : Holds test 21296 21300 :=
  @tile test 21296 4 (by kernel_check_true)

private theorem tile21300 : Holds test 21300 21304 :=
  @tile test 21300 4 (by kernel_check_true)

private theorem tile21304 : Holds test 21304 21308 :=
  @tile test 21304 4 (by kernel_check_true)

private theorem tile21308 : Holds test 21308 21312 :=
  @tile test 21308 4 (by kernel_check_true)

private theorem tile21312 : Holds test 21312 21316 :=
  @tile test 21312 4 (by kernel_check_true)

private theorem tile21316 : Holds test 21316 21320 :=
  @tile test 21316 4 (by kernel_check_true)

private theorem tile21320 : Holds test 21320 21324 :=
  @tile test 21320 4 (by kernel_check_true)

private theorem tile21324 : Holds test 21324 21328 :=
  @tile test 21324 4 (by kernel_check_true)

private theorem tile21328 : Holds test 21328 21332 :=
  @tile test 21328 4 (by kernel_check_true)

private theorem tile21332 : Holds test 21332 21336 :=
  @tile test 21332 4 (by kernel_check_true)

private theorem tile21336 : Holds test 21336 21340 :=
  @tile test 21336 4 (by kernel_check_true)

private theorem tile21340 : Holds test 21340 21344 :=
  @tile test 21340 4 (by kernel_check_true)

private theorem tile21344 : Holds test 21344 21348 :=
  @tile test 21344 4 (by kernel_check_true)

private theorem tile21348 : Holds test 21348 21352 :=
  @tile test 21348 4 (by kernel_check_true)

private theorem tile21352 : Holds test 21352 21356 :=
  @tile test 21352 4 (by kernel_check_true)

private theorem tile21356 : Holds test 21356 21360 :=
  @tile test 21356 4 (by kernel_check_true)

private theorem tile21360 : Holds test 21360 21364 :=
  @tile test 21360 4 (by kernel_check_true)

private theorem tile21364 : Holds test 21364 21368 :=
  @tile test 21364 4 (by kernel_check_true)

private theorem tile21368 : Holds test 21368 21372 :=
  @tile test 21368 4 (by kernel_check_true)

private theorem tile21372 : Holds test 21372 21376 :=
  @tile test 21372 4 (by kernel_check_true)

private theorem tile21376 : Holds test 21376 21380 :=
  @tile test 21376 4 (by kernel_check_true)

private theorem tile21380 : Holds test 21380 21384 :=
  @tile test 21380 4 (by kernel_check_true)

private theorem tile21384 : Holds test 21384 21388 :=
  @tile test 21384 4 (by kernel_check_true)

private theorem tile21388 : Holds test 21388 21392 :=
  @tile test 21388 4 (by kernel_check_true)

private theorem tile21392 : Holds test 21392 21396 :=
  @tile test 21392 4 (by kernel_check_true)

private theorem tile21396 : Holds test 21396 21400 :=
  @tile test 21396 4 (by kernel_check_true)

private theorem tile21400 : Holds test 21400 21404 :=
  @tile test 21400 4 (by kernel_check_true)

private theorem tile21404 : Holds test 21404 21408 :=
  @tile test 21404 4 (by kernel_check_true)

private theorem tile21408 : Holds test 21408 21412 :=
  @tile test 21408 4 (by kernel_check_true)

private theorem tile21412 : Holds test 21412 21416 :=
  @tile test 21412 4 (by kernel_check_true)

private theorem tile21416 : Holds test 21416 21420 :=
  @tile test 21416 4 (by kernel_check_true)

private theorem tile21420 : Holds test 21420 21424 :=
  @tile test 21420 4 (by kernel_check_true)

private theorem tile21424 : Holds test 21424 21428 :=
  @tile test 21424 4 (by kernel_check_true)

private theorem tile21428 : Holds test 21428 21432 :=
  @tile test 21428 4 (by kernel_check_true)

private theorem tile21432 : Holds test 21432 21436 :=
  @tile test 21432 4 (by kernel_check_true)

private theorem tile21436 : Holds test 21436 21440 :=
  @tile test 21436 4 (by kernel_check_true)

private theorem tile21440 : Holds test 21440 21444 :=
  @tile test 21440 4 (by kernel_check_true)

private theorem tile21444 : Holds test 21444 21448 :=
  @tile test 21444 4 (by kernel_check_true)

private theorem tile21448 : Holds test 21448 21452 :=
  @tile test 21448 4 (by kernel_check_true)

private theorem tile21452 : Holds test 21452 21456 :=
  @tile test 21452 4 (by kernel_check_true)

private theorem tile21456 : Holds test 21456 21460 :=
  @tile test 21456 4 (by kernel_check_true)

private theorem tile21460 : Holds test 21460 21464 :=
  @tile test 21460 4 (by kernel_check_true)

private theorem tile21464 : Holds test 21464 21468 :=
  @tile test 21464 4 (by kernel_check_true)

private theorem tile21468 : Holds test 21468 21472 :=
  @tile test 21468 4 (by kernel_check_true)

private theorem tile21472 : Holds test 21472 21476 :=
  @tile test 21472 4 (by kernel_check_true)

private theorem tile21476 : Holds test 21476 21480 :=
  @tile test 21476 4 (by kernel_check_true)

private theorem tile21480 : Holds test 21480 21484 :=
  @tile test 21480 4 (by kernel_check_true)

private theorem tile21484 : Holds test 21484 21488 :=
  @tile test 21484 4 (by kernel_check_true)

private theorem tile21488 : Holds test 21488 21492 :=
  @tile test 21488 4 (by kernel_check_true)

private theorem tile21492 : Holds test 21492 21496 :=
  @tile test 21492 4 (by kernel_check_true)

private theorem tile21496 : Holds test 21496 21500 :=
  @tile test 21496 4 (by kernel_check_true)

private theorem tile21500 : Holds test 21500 21504 :=
  @tile test 21500 4 (by kernel_check_true)

theorem rows21248 : Holds test 21248 21504 :=
  (join (join (join (join (join (join tile21248 tile21252) (join tile21256 tile21260)) (join (join tile21264 tile21268) (join tile21272 tile21276))) (join (join (join tile21280 tile21284) (join tile21288 tile21292)) (join (join tile21296 tile21300) (join tile21304 tile21308)))) (join (join (join (join tile21312 tile21316) (join tile21320 tile21324)) (join (join tile21328 tile21332) (join tile21336 tile21340))) (join (join (join tile21344 tile21348) (join tile21352 tile21356)) (join (join tile21360 tile21364) (join tile21368 tile21372))))) (join (join (join (join (join tile21376 tile21380) (join tile21384 tile21388)) (join (join tile21392 tile21396) (join tile21400 tile21404))) (join (join (join tile21408 tile21412) (join tile21416 tile21420)) (join (join tile21424 tile21428) (join tile21432 tile21436)))) (join (join (join (join tile21440 tile21444) (join tile21448 tile21452)) (join (join tile21456 tile21460) (join tile21464 tile21468))) (join (join (join tile21472 tile21476) (join tile21480 tile21484)) (join (join tile21488 tile21492) (join tile21496 tile21500))))))

end Levine.RankThreeLowModel
