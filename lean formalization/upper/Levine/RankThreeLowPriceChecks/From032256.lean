import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile32256 : Holds test 32256 32260 :=
  @tile test 32256 4 (by kernel_check_true)

private theorem tile32260 : Holds test 32260 32264 :=
  @tile test 32260 4 (by kernel_check_true)

private theorem tile32264 : Holds test 32264 32268 :=
  @tile test 32264 4 (by kernel_check_true)

private theorem tile32268 : Holds test 32268 32272 :=
  @tile test 32268 4 (by kernel_check_true)

private theorem tile32272 : Holds test 32272 32276 :=
  @tile test 32272 4 (by kernel_check_true)

private theorem tile32276 : Holds test 32276 32280 :=
  @tile test 32276 4 (by kernel_check_true)

private theorem tile32280 : Holds test 32280 32284 :=
  @tile test 32280 4 (by kernel_check_true)

private theorem tile32284 : Holds test 32284 32288 :=
  @tile test 32284 4 (by kernel_check_true)

private theorem tile32288 : Holds test 32288 32292 :=
  @tile test 32288 4 (by kernel_check_true)

private theorem tile32292 : Holds test 32292 32296 :=
  @tile test 32292 4 (by kernel_check_true)

private theorem tile32296 : Holds test 32296 32300 :=
  @tile test 32296 4 (by kernel_check_true)

private theorem tile32300 : Holds test 32300 32304 :=
  @tile test 32300 4 (by kernel_check_true)

private theorem tile32304 : Holds test 32304 32308 :=
  @tile test 32304 4 (by kernel_check_true)

private theorem tile32308 : Holds test 32308 32312 :=
  @tile test 32308 4 (by kernel_check_true)

private theorem tile32312 : Holds test 32312 32316 :=
  @tile test 32312 4 (by kernel_check_true)

private theorem tile32316 : Holds test 32316 32320 :=
  @tile test 32316 4 (by kernel_check_true)

private theorem tile32320 : Holds test 32320 32324 :=
  @tile test 32320 4 (by kernel_check_true)

private theorem tile32324 : Holds test 32324 32328 :=
  @tile test 32324 4 (by kernel_check_true)

private theorem tile32328 : Holds test 32328 32332 :=
  @tile test 32328 4 (by kernel_check_true)

private theorem tile32332 : Holds test 32332 32336 :=
  @tile test 32332 4 (by kernel_check_true)

private theorem tile32336 : Holds test 32336 32340 :=
  @tile test 32336 4 (by kernel_check_true)

private theorem tile32340 : Holds test 32340 32344 :=
  @tile test 32340 4 (by kernel_check_true)

private theorem tile32344 : Holds test 32344 32348 :=
  @tile test 32344 4 (by kernel_check_true)

private theorem tile32348 : Holds test 32348 32352 :=
  @tile test 32348 4 (by kernel_check_true)

private theorem tile32352 : Holds test 32352 32356 :=
  @tile test 32352 4 (by kernel_check_true)

private theorem tile32356 : Holds test 32356 32360 :=
  @tile test 32356 4 (by kernel_check_true)

private theorem tile32360 : Holds test 32360 32364 :=
  @tile test 32360 4 (by kernel_check_true)

private theorem tile32364 : Holds test 32364 32368 :=
  @tile test 32364 4 (by kernel_check_true)

private theorem tile32368 : Holds test 32368 32372 :=
  @tile test 32368 4 (by kernel_check_true)

private theorem tile32372 : Holds test 32372 32376 :=
  @tile test 32372 4 (by kernel_check_true)

private theorem tile32376 : Holds test 32376 32380 :=
  @tile test 32376 4 (by kernel_check_true)

private theorem tile32380 : Holds test 32380 32384 :=
  @tile test 32380 4 (by kernel_check_true)

private theorem tile32384 : Holds test 32384 32388 :=
  @tile test 32384 4 (by kernel_check_true)

private theorem tile32388 : Holds test 32388 32392 :=
  @tile test 32388 4 (by kernel_check_true)

private theorem tile32392 : Holds test 32392 32396 :=
  @tile test 32392 4 (by kernel_check_true)

private theorem tile32396 : Holds test 32396 32400 :=
  @tile test 32396 4 (by kernel_check_true)

private theorem tile32400 : Holds test 32400 32404 :=
  @tile test 32400 4 (by kernel_check_true)

private theorem tile32404 : Holds test 32404 32408 :=
  @tile test 32404 4 (by kernel_check_true)

private theorem tile32408 : Holds test 32408 32412 :=
  @tile test 32408 4 (by kernel_check_true)

private theorem tile32412 : Holds test 32412 32416 :=
  @tile test 32412 4 (by kernel_check_true)

private theorem tile32416 : Holds test 32416 32420 :=
  @tile test 32416 4 (by kernel_check_true)

private theorem tile32420 : Holds test 32420 32424 :=
  @tile test 32420 4 (by kernel_check_true)

private theorem tile32424 : Holds test 32424 32428 :=
  @tile test 32424 4 (by kernel_check_true)

private theorem tile32428 : Holds test 32428 32432 :=
  @tile test 32428 4 (by kernel_check_true)

private theorem tile32432 : Holds test 32432 32436 :=
  @tile test 32432 4 (by kernel_check_true)

private theorem tile32436 : Holds test 32436 32440 :=
  @tile test 32436 4 (by kernel_check_true)

private theorem tile32440 : Holds test 32440 32444 :=
  @tile test 32440 4 (by kernel_check_true)

private theorem tile32444 : Holds test 32444 32448 :=
  @tile test 32444 4 (by kernel_check_true)

private theorem tile32448 : Holds test 32448 32452 :=
  @tile test 32448 4 (by kernel_check_true)

private theorem tile32452 : Holds test 32452 32456 :=
  @tile test 32452 4 (by kernel_check_true)

private theorem tile32456 : Holds test 32456 32460 :=
  @tile test 32456 4 (by kernel_check_true)

private theorem tile32460 : Holds test 32460 32464 :=
  @tile test 32460 4 (by kernel_check_true)

private theorem tile32464 : Holds test 32464 32468 :=
  @tile test 32464 4 (by kernel_check_true)

private theorem tile32468 : Holds test 32468 32472 :=
  @tile test 32468 4 (by kernel_check_true)

private theorem tile32472 : Holds test 32472 32476 :=
  @tile test 32472 4 (by kernel_check_true)

private theorem tile32476 : Holds test 32476 32480 :=
  @tile test 32476 4 (by kernel_check_true)

private theorem tile32480 : Holds test 32480 32484 :=
  @tile test 32480 4 (by kernel_check_true)

private theorem tile32484 : Holds test 32484 32488 :=
  @tile test 32484 4 (by kernel_check_true)

private theorem tile32488 : Holds test 32488 32492 :=
  @tile test 32488 4 (by kernel_check_true)

private theorem tile32492 : Holds test 32492 32496 :=
  @tile test 32492 4 (by kernel_check_true)

private theorem tile32496 : Holds test 32496 32500 :=
  @tile test 32496 4 (by kernel_check_true)

private theorem tile32500 : Holds test 32500 32504 :=
  @tile test 32500 4 (by kernel_check_true)

private theorem tile32504 : Holds test 32504 32508 :=
  @tile test 32504 4 (by kernel_check_true)

private theorem tile32508 : Holds test 32508 32512 :=
  @tile test 32508 4 (by kernel_check_true)

theorem rows32256 : Holds test 32256 32512 :=
  (join (join (join (join (join (join tile32256 tile32260) (join tile32264 tile32268)) (join (join tile32272 tile32276) (join tile32280 tile32284))) (join (join (join tile32288 tile32292) (join tile32296 tile32300)) (join (join tile32304 tile32308) (join tile32312 tile32316)))) (join (join (join (join tile32320 tile32324) (join tile32328 tile32332)) (join (join tile32336 tile32340) (join tile32344 tile32348))) (join (join (join tile32352 tile32356) (join tile32360 tile32364)) (join (join tile32368 tile32372) (join tile32376 tile32380))))) (join (join (join (join (join tile32384 tile32388) (join tile32392 tile32396)) (join (join tile32400 tile32404) (join tile32408 tile32412))) (join (join (join tile32416 tile32420) (join tile32424 tile32428)) (join (join tile32432 tile32436) (join tile32440 tile32444)))) (join (join (join (join tile32448 tile32452) (join tile32456 tile32460)) (join (join tile32464 tile32468) (join tile32472 tile32476))) (join (join (join tile32480 tile32484) (join tile32488 tile32492)) (join (join tile32496 tile32500) (join tile32504 tile32508))))))

end Levine.RankThreeLowModel
