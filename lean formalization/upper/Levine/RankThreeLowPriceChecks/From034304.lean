import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile34304 : Holds test 34304 34308 :=
  @tile test 34304 4 (by kernel_check_true)

private theorem tile34308 : Holds test 34308 34312 :=
  @tile test 34308 4 (by kernel_check_true)

private theorem tile34312 : Holds test 34312 34316 :=
  @tile test 34312 4 (by kernel_check_true)

private theorem tile34316 : Holds test 34316 34320 :=
  @tile test 34316 4 (by kernel_check_true)

private theorem tile34320 : Holds test 34320 34324 :=
  @tile test 34320 4 (by kernel_check_true)

private theorem tile34324 : Holds test 34324 34328 :=
  @tile test 34324 4 (by kernel_check_true)

private theorem tile34328 : Holds test 34328 34332 :=
  @tile test 34328 4 (by kernel_check_true)

private theorem tile34332 : Holds test 34332 34336 :=
  @tile test 34332 4 (by kernel_check_true)

private theorem tile34336 : Holds test 34336 34340 :=
  @tile test 34336 4 (by kernel_check_true)

private theorem tile34340 : Holds test 34340 34344 :=
  @tile test 34340 4 (by kernel_check_true)

private theorem tile34344 : Holds test 34344 34348 :=
  @tile test 34344 4 (by kernel_check_true)

private theorem tile34348 : Holds test 34348 34352 :=
  @tile test 34348 4 (by kernel_check_true)

private theorem tile34352 : Holds test 34352 34356 :=
  @tile test 34352 4 (by kernel_check_true)

private theorem tile34356 : Holds test 34356 34360 :=
  @tile test 34356 4 (by kernel_check_true)

private theorem tile34360 : Holds test 34360 34364 :=
  @tile test 34360 4 (by kernel_check_true)

private theorem tile34364 : Holds test 34364 34368 :=
  @tile test 34364 4 (by kernel_check_true)

private theorem tile34368 : Holds test 34368 34372 :=
  @tile test 34368 4 (by kernel_check_true)

private theorem tile34372 : Holds test 34372 34376 :=
  @tile test 34372 4 (by kernel_check_true)

private theorem tile34376 : Holds test 34376 34380 :=
  @tile test 34376 4 (by kernel_check_true)

private theorem tile34380 : Holds test 34380 34384 :=
  @tile test 34380 4 (by kernel_check_true)

private theorem tile34384 : Holds test 34384 34388 :=
  @tile test 34384 4 (by kernel_check_true)

private theorem tile34388 : Holds test 34388 34392 :=
  @tile test 34388 4 (by kernel_check_true)

private theorem tile34392 : Holds test 34392 34396 :=
  @tile test 34392 4 (by kernel_check_true)

private theorem tile34396 : Holds test 34396 34400 :=
  @tile test 34396 4 (by kernel_check_true)

private theorem tile34400 : Holds test 34400 34404 :=
  @tile test 34400 4 (by kernel_check_true)

private theorem tile34404 : Holds test 34404 34408 :=
  @tile test 34404 4 (by kernel_check_true)

private theorem tile34408 : Holds test 34408 34412 :=
  @tile test 34408 4 (by kernel_check_true)

private theorem tile34412 : Holds test 34412 34416 :=
  @tile test 34412 4 (by kernel_check_true)

private theorem tile34416 : Holds test 34416 34420 :=
  @tile test 34416 4 (by kernel_check_true)

private theorem tile34420 : Holds test 34420 34424 :=
  @tile test 34420 4 (by kernel_check_true)

private theorem tile34424 : Holds test 34424 34428 :=
  @tile test 34424 4 (by kernel_check_true)

private theorem tile34428 : Holds test 34428 34432 :=
  @tile test 34428 4 (by kernel_check_true)

private theorem tile34432 : Holds test 34432 34436 :=
  @tile test 34432 4 (by kernel_check_true)

private theorem tile34436 : Holds test 34436 34440 :=
  @tile test 34436 4 (by kernel_check_true)

private theorem tile34440 : Holds test 34440 34444 :=
  @tile test 34440 4 (by kernel_check_true)

private theorem tile34444 : Holds test 34444 34448 :=
  @tile test 34444 4 (by kernel_check_true)

private theorem tile34448 : Holds test 34448 34452 :=
  @tile test 34448 4 (by kernel_check_true)

private theorem tile34452 : Holds test 34452 34456 :=
  @tile test 34452 4 (by kernel_check_true)

private theorem tile34456 : Holds test 34456 34460 :=
  @tile test 34456 4 (by kernel_check_true)

private theorem tile34460 : Holds test 34460 34464 :=
  @tile test 34460 4 (by kernel_check_true)

private theorem tile34464 : Holds test 34464 34468 :=
  @tile test 34464 4 (by kernel_check_true)

private theorem tile34468 : Holds test 34468 34472 :=
  @tile test 34468 4 (by kernel_check_true)

private theorem tile34472 : Holds test 34472 34476 :=
  @tile test 34472 4 (by kernel_check_true)

private theorem tile34476 : Holds test 34476 34480 :=
  @tile test 34476 4 (by kernel_check_true)

private theorem tile34480 : Holds test 34480 34484 :=
  @tile test 34480 4 (by kernel_check_true)

private theorem tile34484 : Holds test 34484 34488 :=
  @tile test 34484 4 (by kernel_check_true)

private theorem tile34488 : Holds test 34488 34492 :=
  @tile test 34488 4 (by kernel_check_true)

private theorem tile34492 : Holds test 34492 34496 :=
  @tile test 34492 4 (by kernel_check_true)

private theorem tile34496 : Holds test 34496 34500 :=
  @tile test 34496 4 (by kernel_check_true)

private theorem tile34500 : Holds test 34500 34504 :=
  @tile test 34500 4 (by kernel_check_true)

private theorem tile34504 : Holds test 34504 34508 :=
  @tile test 34504 4 (by kernel_check_true)

private theorem tile34508 : Holds test 34508 34512 :=
  @tile test 34508 4 (by kernel_check_true)

private theorem tile34512 : Holds test 34512 34516 :=
  @tile test 34512 4 (by kernel_check_true)

private theorem tile34516 : Holds test 34516 34520 :=
  @tile test 34516 4 (by kernel_check_true)

private theorem tile34520 : Holds test 34520 34524 :=
  @tile test 34520 4 (by kernel_check_true)

private theorem tile34524 : Holds test 34524 34528 :=
  @tile test 34524 4 (by kernel_check_true)

private theorem tile34528 : Holds test 34528 34532 :=
  @tile test 34528 4 (by kernel_check_true)

private theorem tile34532 : Holds test 34532 34536 :=
  @tile test 34532 4 (by kernel_check_true)

private theorem tile34536 : Holds test 34536 34540 :=
  @tile test 34536 4 (by kernel_check_true)

private theorem tile34540 : Holds test 34540 34544 :=
  @tile test 34540 4 (by kernel_check_true)

private theorem tile34544 : Holds test 34544 34548 :=
  @tile test 34544 4 (by kernel_check_true)

private theorem tile34548 : Holds test 34548 34552 :=
  @tile test 34548 4 (by kernel_check_true)

private theorem tile34552 : Holds test 34552 34556 :=
  @tile test 34552 4 (by kernel_check_true)

private theorem tile34556 : Holds test 34556 34560 :=
  @tile test 34556 4 (by kernel_check_true)

theorem rows34304 : Holds test 34304 34560 :=
  (join (join (join (join (join (join tile34304 tile34308) (join tile34312 tile34316)) (join (join tile34320 tile34324) (join tile34328 tile34332))) (join (join (join tile34336 tile34340) (join tile34344 tile34348)) (join (join tile34352 tile34356) (join tile34360 tile34364)))) (join (join (join (join tile34368 tile34372) (join tile34376 tile34380)) (join (join tile34384 tile34388) (join tile34392 tile34396))) (join (join (join tile34400 tile34404) (join tile34408 tile34412)) (join (join tile34416 tile34420) (join tile34424 tile34428))))) (join (join (join (join (join tile34432 tile34436) (join tile34440 tile34444)) (join (join tile34448 tile34452) (join tile34456 tile34460))) (join (join (join tile34464 tile34468) (join tile34472 tile34476)) (join (join tile34480 tile34484) (join tile34488 tile34492)))) (join (join (join (join tile34496 tile34500) (join tile34504 tile34508)) (join (join tile34512 tile34516) (join tile34520 tile34524))) (join (join (join tile34528 tile34532) (join tile34536 tile34540)) (join (join tile34544 tile34548) (join tile34552 tile34556))))))

end Levine.RankThreeLowModel
