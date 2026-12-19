import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile10240 : Holds test 10240 10244 :=
  @tile test 10240 4 (by kernel_check_true)

private theorem tile10244 : Holds test 10244 10248 :=
  @tile test 10244 4 (by kernel_check_true)

private theorem tile10248 : Holds test 10248 10252 :=
  @tile test 10248 4 (by kernel_check_true)

private theorem tile10252 : Holds test 10252 10256 :=
  @tile test 10252 4 (by kernel_check_true)

private theorem tile10256 : Holds test 10256 10260 :=
  @tile test 10256 4 (by kernel_check_true)

private theorem tile10260 : Holds test 10260 10264 :=
  @tile test 10260 4 (by kernel_check_true)

private theorem tile10264 : Holds test 10264 10268 :=
  @tile test 10264 4 (by kernel_check_true)

private theorem tile10268 : Holds test 10268 10272 :=
  @tile test 10268 4 (by kernel_check_true)

private theorem tile10272 : Holds test 10272 10276 :=
  @tile test 10272 4 (by kernel_check_true)

private theorem tile10276 : Holds test 10276 10280 :=
  @tile test 10276 4 (by kernel_check_true)

private theorem tile10280 : Holds test 10280 10284 :=
  @tile test 10280 4 (by kernel_check_true)

private theorem tile10284 : Holds test 10284 10288 :=
  @tile test 10284 4 (by kernel_check_true)

private theorem tile10288 : Holds test 10288 10292 :=
  @tile test 10288 4 (by kernel_check_true)

private theorem tile10292 : Holds test 10292 10296 :=
  @tile test 10292 4 (by kernel_check_true)

private theorem tile10296 : Holds test 10296 10300 :=
  @tile test 10296 4 (by kernel_check_true)

private theorem tile10300 : Holds test 10300 10304 :=
  @tile test 10300 4 (by kernel_check_true)

private theorem tile10304 : Holds test 10304 10308 :=
  @tile test 10304 4 (by kernel_check_true)

private theorem tile10308 : Holds test 10308 10312 :=
  @tile test 10308 4 (by kernel_check_true)

private theorem tile10312 : Holds test 10312 10316 :=
  @tile test 10312 4 (by kernel_check_true)

private theorem tile10316 : Holds test 10316 10320 :=
  @tile test 10316 4 (by kernel_check_true)

private theorem tile10320 : Holds test 10320 10324 :=
  @tile test 10320 4 (by kernel_check_true)

private theorem tile10324 : Holds test 10324 10328 :=
  @tile test 10324 4 (by kernel_check_true)

private theorem tile10328 : Holds test 10328 10332 :=
  @tile test 10328 4 (by kernel_check_true)

private theorem tile10332 : Holds test 10332 10336 :=
  @tile test 10332 4 (by kernel_check_true)

private theorem tile10336 : Holds test 10336 10340 :=
  @tile test 10336 4 (by kernel_check_true)

private theorem tile10340 : Holds test 10340 10344 :=
  @tile test 10340 4 (by kernel_check_true)

private theorem tile10344 : Holds test 10344 10348 :=
  @tile test 10344 4 (by kernel_check_true)

private theorem tile10348 : Holds test 10348 10352 :=
  @tile test 10348 4 (by kernel_check_true)

private theorem tile10352 : Holds test 10352 10356 :=
  @tile test 10352 4 (by kernel_check_true)

private theorem tile10356 : Holds test 10356 10360 :=
  @tile test 10356 4 (by kernel_check_true)

private theorem tile10360 : Holds test 10360 10364 :=
  @tile test 10360 4 (by kernel_check_true)

private theorem tile10364 : Holds test 10364 10368 :=
  @tile test 10364 4 (by kernel_check_true)

private theorem tile10368 : Holds test 10368 10372 :=
  @tile test 10368 4 (by kernel_check_true)

private theorem tile10372 : Holds test 10372 10376 :=
  @tile test 10372 4 (by kernel_check_true)

private theorem tile10376 : Holds test 10376 10380 :=
  @tile test 10376 4 (by kernel_check_true)

private theorem tile10380 : Holds test 10380 10384 :=
  @tile test 10380 4 (by kernel_check_true)

private theorem tile10384 : Holds test 10384 10388 :=
  @tile test 10384 4 (by kernel_check_true)

private theorem tile10388 : Holds test 10388 10392 :=
  @tile test 10388 4 (by kernel_check_true)

private theorem tile10392 : Holds test 10392 10396 :=
  @tile test 10392 4 (by kernel_check_true)

private theorem tile10396 : Holds test 10396 10400 :=
  @tile test 10396 4 (by kernel_check_true)

private theorem tile10400 : Holds test 10400 10404 :=
  @tile test 10400 4 (by kernel_check_true)

private theorem tile10404 : Holds test 10404 10408 :=
  @tile test 10404 4 (by kernel_check_true)

private theorem tile10408 : Holds test 10408 10412 :=
  @tile test 10408 4 (by kernel_check_true)

private theorem tile10412 : Holds test 10412 10416 :=
  @tile test 10412 4 (by kernel_check_true)

private theorem tile10416 : Holds test 10416 10420 :=
  @tile test 10416 4 (by kernel_check_true)

private theorem tile10420 : Holds test 10420 10424 :=
  @tile test 10420 4 (by kernel_check_true)

private theorem tile10424 : Holds test 10424 10428 :=
  @tile test 10424 4 (by kernel_check_true)

private theorem tile10428 : Holds test 10428 10432 :=
  @tile test 10428 4 (by kernel_check_true)

private theorem tile10432 : Holds test 10432 10436 :=
  @tile test 10432 4 (by kernel_check_true)

private theorem tile10436 : Holds test 10436 10440 :=
  @tile test 10436 4 (by kernel_check_true)

private theorem tile10440 : Holds test 10440 10444 :=
  @tile test 10440 4 (by kernel_check_true)

private theorem tile10444 : Holds test 10444 10448 :=
  @tile test 10444 4 (by kernel_check_true)

private theorem tile10448 : Holds test 10448 10452 :=
  @tile test 10448 4 (by kernel_check_true)

private theorem tile10452 : Holds test 10452 10456 :=
  @tile test 10452 4 (by kernel_check_true)

private theorem tile10456 : Holds test 10456 10460 :=
  @tile test 10456 4 (by kernel_check_true)

private theorem tile10460 : Holds test 10460 10464 :=
  @tile test 10460 4 (by kernel_check_true)

private theorem tile10464 : Holds test 10464 10468 :=
  @tile test 10464 4 (by kernel_check_true)

private theorem tile10468 : Holds test 10468 10472 :=
  @tile test 10468 4 (by kernel_check_true)

private theorem tile10472 : Holds test 10472 10476 :=
  @tile test 10472 4 (by kernel_check_true)

private theorem tile10476 : Holds test 10476 10480 :=
  @tile test 10476 4 (by kernel_check_true)

private theorem tile10480 : Holds test 10480 10484 :=
  @tile test 10480 4 (by kernel_check_true)

private theorem tile10484 : Holds test 10484 10488 :=
  @tile test 10484 4 (by kernel_check_true)

private theorem tile10488 : Holds test 10488 10492 :=
  @tile test 10488 4 (by kernel_check_true)

private theorem tile10492 : Holds test 10492 10496 :=
  @tile test 10492 4 (by kernel_check_true)

theorem rows10240 : Holds test 10240 10496 :=
  (join (join (join (join (join (join tile10240 tile10244) (join tile10248 tile10252)) (join (join tile10256 tile10260) (join tile10264 tile10268))) (join (join (join tile10272 tile10276) (join tile10280 tile10284)) (join (join tile10288 tile10292) (join tile10296 tile10300)))) (join (join (join (join tile10304 tile10308) (join tile10312 tile10316)) (join (join tile10320 tile10324) (join tile10328 tile10332))) (join (join (join tile10336 tile10340) (join tile10344 tile10348)) (join (join tile10352 tile10356) (join tile10360 tile10364))))) (join (join (join (join (join tile10368 tile10372) (join tile10376 tile10380)) (join (join tile10384 tile10388) (join tile10392 tile10396))) (join (join (join tile10400 tile10404) (join tile10408 tile10412)) (join (join tile10416 tile10420) (join tile10424 tile10428)))) (join (join (join (join tile10432 tile10436) (join tile10440 tile10444)) (join (join tile10448 tile10452) (join tile10456 tile10460))) (join (join (join tile10464 tile10468) (join tile10472 tile10476)) (join (join tile10480 tile10484) (join tile10488 tile10492))))))

end Levine.RankThreeLowModel
