import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile36352 : Holds test 36352 36356 :=
  @tile test 36352 4 (by kernel_check_true)

private theorem tile36356 : Holds test 36356 36360 :=
  @tile test 36356 4 (by kernel_check_true)

private theorem tile36360 : Holds test 36360 36364 :=
  @tile test 36360 4 (by kernel_check_true)

private theorem tile36364 : Holds test 36364 36368 :=
  @tile test 36364 4 (by kernel_check_true)

private theorem tile36368 : Holds test 36368 36372 :=
  @tile test 36368 4 (by kernel_check_true)

private theorem tile36372 : Holds test 36372 36376 :=
  @tile test 36372 4 (by kernel_check_true)

private theorem tile36376 : Holds test 36376 36380 :=
  @tile test 36376 4 (by kernel_check_true)

private theorem tile36380 : Holds test 36380 36384 :=
  @tile test 36380 4 (by kernel_check_true)

private theorem tile36384 : Holds test 36384 36388 :=
  @tile test 36384 4 (by kernel_check_true)

private theorem tile36388 : Holds test 36388 36392 :=
  @tile test 36388 4 (by kernel_check_true)

private theorem tile36392 : Holds test 36392 36396 :=
  @tile test 36392 4 (by kernel_check_true)

private theorem tile36396 : Holds test 36396 36400 :=
  @tile test 36396 4 (by kernel_check_true)

private theorem tile36400 : Holds test 36400 36404 :=
  @tile test 36400 4 (by kernel_check_true)

private theorem tile36404 : Holds test 36404 36408 :=
  @tile test 36404 4 (by kernel_check_true)

private theorem tile36408 : Holds test 36408 36412 :=
  @tile test 36408 4 (by kernel_check_true)

private theorem tile36412 : Holds test 36412 36416 :=
  @tile test 36412 4 (by kernel_check_true)

private theorem tile36416 : Holds test 36416 36420 :=
  @tile test 36416 4 (by kernel_check_true)

private theorem tile36420 : Holds test 36420 36424 :=
  @tile test 36420 4 (by kernel_check_true)

private theorem tile36424 : Holds test 36424 36428 :=
  @tile test 36424 4 (by kernel_check_true)

private theorem tile36428 : Holds test 36428 36432 :=
  @tile test 36428 4 (by kernel_check_true)

private theorem tile36432 : Holds test 36432 36436 :=
  @tile test 36432 4 (by kernel_check_true)

private theorem tile36436 : Holds test 36436 36440 :=
  @tile test 36436 4 (by kernel_check_true)

private theorem tile36440 : Holds test 36440 36444 :=
  @tile test 36440 4 (by kernel_check_true)

private theorem tile36444 : Holds test 36444 36448 :=
  @tile test 36444 4 (by kernel_check_true)

private theorem tile36448 : Holds test 36448 36452 :=
  @tile test 36448 4 (by kernel_check_true)

private theorem tile36452 : Holds test 36452 36456 :=
  @tile test 36452 4 (by kernel_check_true)

private theorem tile36456 : Holds test 36456 36460 :=
  @tile test 36456 4 (by kernel_check_true)

private theorem tile36460 : Holds test 36460 36464 :=
  @tile test 36460 4 (by kernel_check_true)

private theorem tile36464 : Holds test 36464 36468 :=
  @tile test 36464 4 (by kernel_check_true)

private theorem tile36468 : Holds test 36468 36472 :=
  @tile test 36468 4 (by kernel_check_true)

private theorem tile36472 : Holds test 36472 36476 :=
  @tile test 36472 4 (by kernel_check_true)

private theorem tile36476 : Holds test 36476 36480 :=
  @tile test 36476 4 (by kernel_check_true)

private theorem tile36480 : Holds test 36480 36484 :=
  @tile test 36480 4 (by kernel_check_true)

private theorem tile36484 : Holds test 36484 36488 :=
  @tile test 36484 4 (by kernel_check_true)

private theorem tile36488 : Holds test 36488 36492 :=
  @tile test 36488 4 (by kernel_check_true)

private theorem tile36492 : Holds test 36492 36496 :=
  @tile test 36492 4 (by kernel_check_true)

private theorem tile36496 : Holds test 36496 36500 :=
  @tile test 36496 4 (by kernel_check_true)

private theorem tile36500 : Holds test 36500 36504 :=
  @tile test 36500 4 (by kernel_check_true)

private theorem tile36504 : Holds test 36504 36508 :=
  @tile test 36504 4 (by kernel_check_true)

private theorem tile36508 : Holds test 36508 36512 :=
  @tile test 36508 4 (by kernel_check_true)

private theorem tile36512 : Holds test 36512 36516 :=
  @tile test 36512 4 (by kernel_check_true)

private theorem tile36516 : Holds test 36516 36520 :=
  @tile test 36516 4 (by kernel_check_true)

private theorem tile36520 : Holds test 36520 36524 :=
  @tile test 36520 4 (by kernel_check_true)

private theorem tile36524 : Holds test 36524 36528 :=
  @tile test 36524 4 (by kernel_check_true)

private theorem tile36528 : Holds test 36528 36532 :=
  @tile test 36528 4 (by kernel_check_true)

private theorem tile36532 : Holds test 36532 36536 :=
  @tile test 36532 4 (by kernel_check_true)

private theorem tile36536 : Holds test 36536 36540 :=
  @tile test 36536 4 (by kernel_check_true)

private theorem tile36540 : Holds test 36540 36544 :=
  @tile test 36540 4 (by kernel_check_true)

private theorem tile36544 : Holds test 36544 36548 :=
  @tile test 36544 4 (by kernel_check_true)

private theorem tile36548 : Holds test 36548 36552 :=
  @tile test 36548 4 (by kernel_check_true)

private theorem tile36552 : Holds test 36552 36556 :=
  @tile test 36552 4 (by kernel_check_true)

private theorem tile36556 : Holds test 36556 36560 :=
  @tile test 36556 4 (by kernel_check_true)

private theorem tile36560 : Holds test 36560 36564 :=
  @tile test 36560 4 (by kernel_check_true)

private theorem tile36564 : Holds test 36564 36568 :=
  @tile test 36564 4 (by kernel_check_true)

private theorem tile36568 : Holds test 36568 36572 :=
  @tile test 36568 4 (by kernel_check_true)

private theorem tile36572 : Holds test 36572 36576 :=
  @tile test 36572 4 (by kernel_check_true)

private theorem tile36576 : Holds test 36576 36580 :=
  @tile test 36576 4 (by kernel_check_true)

private theorem tile36580 : Holds test 36580 36584 :=
  @tile test 36580 4 (by kernel_check_true)

private theorem tile36584 : Holds test 36584 36588 :=
  @tile test 36584 4 (by kernel_check_true)

private theorem tile36588 : Holds test 36588 36592 :=
  @tile test 36588 4 (by kernel_check_true)

private theorem tile36592 : Holds test 36592 36596 :=
  @tile test 36592 4 (by kernel_check_true)

private theorem tile36596 : Holds test 36596 36600 :=
  @tile test 36596 4 (by kernel_check_true)

private theorem tile36600 : Holds test 36600 36604 :=
  @tile test 36600 4 (by kernel_check_true)

private theorem tile36604 : Holds test 36604 36608 :=
  @tile test 36604 4 (by kernel_check_true)

theorem rows36352 : Holds test 36352 36608 :=
  (join (join (join (join (join (join tile36352 tile36356) (join tile36360 tile36364)) (join (join tile36368 tile36372) (join tile36376 tile36380))) (join (join (join tile36384 tile36388) (join tile36392 tile36396)) (join (join tile36400 tile36404) (join tile36408 tile36412)))) (join (join (join (join tile36416 tile36420) (join tile36424 tile36428)) (join (join tile36432 tile36436) (join tile36440 tile36444))) (join (join (join tile36448 tile36452) (join tile36456 tile36460)) (join (join tile36464 tile36468) (join tile36472 tile36476))))) (join (join (join (join (join tile36480 tile36484) (join tile36488 tile36492)) (join (join tile36496 tile36500) (join tile36504 tile36508))) (join (join (join tile36512 tile36516) (join tile36520 tile36524)) (join (join tile36528 tile36532) (join tile36536 tile36540)))) (join (join (join (join tile36544 tile36548) (join tile36552 tile36556)) (join (join tile36560 tile36564) (join tile36568 tile36572))) (join (join (join tile36576 tile36580) (join tile36584 tile36588)) (join (join tile36592 tile36596) (join tile36600 tile36604))))))

end Levine.RankThreeLowModel
