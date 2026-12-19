import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile42240 : Holds test 42240 42244 :=
  @tile test 42240 4 (by kernel_check_true)

private theorem tile42244 : Holds test 42244 42248 :=
  @tile test 42244 4 (by kernel_check_true)

private theorem tile42248 : Holds test 42248 42252 :=
  @tile test 42248 4 (by kernel_check_true)

private theorem tile42252 : Holds test 42252 42256 :=
  @tile test 42252 4 (by kernel_check_true)

private theorem tile42256 : Holds test 42256 42260 :=
  @tile test 42256 4 (by kernel_check_true)

private theorem tile42260 : Holds test 42260 42264 :=
  @tile test 42260 4 (by kernel_check_true)

private theorem tile42264 : Holds test 42264 42268 :=
  @tile test 42264 4 (by kernel_check_true)

private theorem tile42268 : Holds test 42268 42272 :=
  @tile test 42268 4 (by kernel_check_true)

private theorem tile42272 : Holds test 42272 42276 :=
  @tile test 42272 4 (by kernel_check_true)

private theorem tile42276 : Holds test 42276 42280 :=
  @tile test 42276 4 (by kernel_check_true)

private theorem tile42280 : Holds test 42280 42284 :=
  @tile test 42280 4 (by kernel_check_true)

private theorem tile42284 : Holds test 42284 42288 :=
  @tile test 42284 4 (by kernel_check_true)

private theorem tile42288 : Holds test 42288 42292 :=
  @tile test 42288 4 (by kernel_check_true)

private theorem tile42292 : Holds test 42292 42296 :=
  @tile test 42292 4 (by kernel_check_true)

private theorem tile42296 : Holds test 42296 42300 :=
  @tile test 42296 4 (by kernel_check_true)

private theorem tile42300 : Holds test 42300 42304 :=
  @tile test 42300 4 (by kernel_check_true)

private theorem tile42304 : Holds test 42304 42308 :=
  @tile test 42304 4 (by kernel_check_true)

private theorem tile42308 : Holds test 42308 42312 :=
  @tile test 42308 4 (by kernel_check_true)

private theorem tile42312 : Holds test 42312 42316 :=
  @tile test 42312 4 (by kernel_check_true)

private theorem tile42316 : Holds test 42316 42320 :=
  @tile test 42316 4 (by kernel_check_true)

private theorem tile42320 : Holds test 42320 42324 :=
  @tile test 42320 4 (by kernel_check_true)

private theorem tile42324 : Holds test 42324 42328 :=
  @tile test 42324 4 (by kernel_check_true)

private theorem tile42328 : Holds test 42328 42332 :=
  @tile test 42328 4 (by kernel_check_true)

private theorem tile42332 : Holds test 42332 42336 :=
  @tile test 42332 4 (by kernel_check_true)

private theorem tile42336 : Holds test 42336 42340 :=
  @tile test 42336 4 (by kernel_check_true)

private theorem tile42340 : Holds test 42340 42344 :=
  @tile test 42340 4 (by kernel_check_true)

private theorem tile42344 : Holds test 42344 42348 :=
  @tile test 42344 4 (by kernel_check_true)

private theorem tile42348 : Holds test 42348 42352 :=
  @tile test 42348 4 (by kernel_check_true)

private theorem tile42352 : Holds test 42352 42356 :=
  @tile test 42352 4 (by kernel_check_true)

private theorem tile42356 : Holds test 42356 42360 :=
  @tile test 42356 4 (by kernel_check_true)

private theorem tile42360 : Holds test 42360 42364 :=
  @tile test 42360 4 (by kernel_check_true)

private theorem tile42364 : Holds test 42364 42368 :=
  @tile test 42364 4 (by kernel_check_true)

private theorem tile42368 : Holds test 42368 42372 :=
  @tile test 42368 4 (by kernel_check_true)

private theorem tile42372 : Holds test 42372 42376 :=
  @tile test 42372 4 (by kernel_check_true)

private theorem tile42376 : Holds test 42376 42380 :=
  @tile test 42376 4 (by kernel_check_true)

private theorem tile42380 : Holds test 42380 42384 :=
  @tile test 42380 4 (by kernel_check_true)

private theorem tile42384 : Holds test 42384 42388 :=
  @tile test 42384 4 (by kernel_check_true)

private theorem tile42388 : Holds test 42388 42392 :=
  @tile test 42388 4 (by kernel_check_true)

private theorem tile42392 : Holds test 42392 42396 :=
  @tile test 42392 4 (by kernel_check_true)

private theorem tile42396 : Holds test 42396 42400 :=
  @tile test 42396 4 (by kernel_check_true)

private theorem tile42400 : Holds test 42400 42404 :=
  @tile test 42400 4 (by kernel_check_true)

private theorem tile42404 : Holds test 42404 42408 :=
  @tile test 42404 4 (by kernel_check_true)

private theorem tile42408 : Holds test 42408 42412 :=
  @tile test 42408 4 (by kernel_check_true)

private theorem tile42412 : Holds test 42412 42416 :=
  @tile test 42412 4 (by kernel_check_true)

private theorem tile42416 : Holds test 42416 42420 :=
  @tile test 42416 4 (by kernel_check_true)

private theorem tile42420 : Holds test 42420 42424 :=
  @tile test 42420 4 (by kernel_check_true)

private theorem tile42424 : Holds test 42424 42428 :=
  @tile test 42424 4 (by kernel_check_true)

private theorem tile42428 : Holds test 42428 42432 :=
  @tile test 42428 4 (by kernel_check_true)

private theorem tile42432 : Holds test 42432 42436 :=
  @tile test 42432 4 (by kernel_check_true)

private theorem tile42436 : Holds test 42436 42440 :=
  @tile test 42436 4 (by kernel_check_true)

private theorem tile42440 : Holds test 42440 42444 :=
  @tile test 42440 4 (by kernel_check_true)

private theorem tile42444 : Holds test 42444 42448 :=
  @tile test 42444 4 (by kernel_check_true)

private theorem tile42448 : Holds test 42448 42452 :=
  @tile test 42448 4 (by kernel_check_true)

private theorem tile42452 : Holds test 42452 42456 :=
  @tile test 42452 4 (by kernel_check_true)

private theorem tile42456 : Holds test 42456 42460 :=
  @tile test 42456 4 (by kernel_check_true)

private theorem tile42460 : Holds test 42460 42464 :=
  @tile test 42460 4 (by kernel_check_true)

private theorem tile42464 : Holds test 42464 42468 :=
  @tile test 42464 4 (by kernel_check_true)

private theorem tile42468 : Holds test 42468 42472 :=
  @tile test 42468 4 (by kernel_check_true)

private theorem tile42472 : Holds test 42472 42476 :=
  @tile test 42472 4 (by kernel_check_true)

private theorem tile42476 : Holds test 42476 42480 :=
  @tile test 42476 4 (by kernel_check_true)

private theorem tile42480 : Holds test 42480 42484 :=
  @tile test 42480 4 (by kernel_check_true)

private theorem tile42484 : Holds test 42484 42488 :=
  @tile test 42484 4 (by kernel_check_true)

private theorem tile42488 : Holds test 42488 42492 :=
  @tile test 42488 4 (by kernel_check_true)

private theorem tile42492 : Holds test 42492 42496 :=
  @tile test 42492 4 (by kernel_check_true)

theorem rows42240 : Holds test 42240 42496 :=
  (join (join (join (join (join (join tile42240 tile42244) (join tile42248 tile42252)) (join (join tile42256 tile42260) (join tile42264 tile42268))) (join (join (join tile42272 tile42276) (join tile42280 tile42284)) (join (join tile42288 tile42292) (join tile42296 tile42300)))) (join (join (join (join tile42304 tile42308) (join tile42312 tile42316)) (join (join tile42320 tile42324) (join tile42328 tile42332))) (join (join (join tile42336 tile42340) (join tile42344 tile42348)) (join (join tile42352 tile42356) (join tile42360 tile42364))))) (join (join (join (join (join tile42368 tile42372) (join tile42376 tile42380)) (join (join tile42384 tile42388) (join tile42392 tile42396))) (join (join (join tile42400 tile42404) (join tile42408 tile42412)) (join (join tile42416 tile42420) (join tile42424 tile42428)))) (join (join (join (join tile42432 tile42436) (join tile42440 tile42444)) (join (join tile42448 tile42452) (join tile42456 tile42460))) (join (join (join tile42464 tile42468) (join tile42472 tile42476)) (join (join tile42480 tile42484) (join tile42488 tile42492))))))

end Levine.RankThreeLowModel
