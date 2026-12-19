import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile48384 : Holds test 48384 48388 :=
  @tile test 48384 4 (by kernel_check_true)

private theorem tile48388 : Holds test 48388 48392 :=
  @tile test 48388 4 (by kernel_check_true)

private theorem tile48392 : Holds test 48392 48396 :=
  @tile test 48392 4 (by kernel_check_true)

private theorem tile48396 : Holds test 48396 48400 :=
  @tile test 48396 4 (by kernel_check_true)

private theorem tile48400 : Holds test 48400 48404 :=
  @tile test 48400 4 (by kernel_check_true)

private theorem tile48404 : Holds test 48404 48408 :=
  @tile test 48404 4 (by kernel_check_true)

private theorem tile48408 : Holds test 48408 48412 :=
  @tile test 48408 4 (by kernel_check_true)

private theorem tile48412 : Holds test 48412 48416 :=
  @tile test 48412 4 (by kernel_check_true)

private theorem tile48416 : Holds test 48416 48420 :=
  @tile test 48416 4 (by kernel_check_true)

private theorem tile48420 : Holds test 48420 48424 :=
  @tile test 48420 4 (by kernel_check_true)

private theorem tile48424 : Holds test 48424 48428 :=
  @tile test 48424 4 (by kernel_check_true)

private theorem tile48428 : Holds test 48428 48432 :=
  @tile test 48428 4 (by kernel_check_true)

private theorem tile48432 : Holds test 48432 48436 :=
  @tile test 48432 4 (by kernel_check_true)

private theorem tile48436 : Holds test 48436 48440 :=
  @tile test 48436 4 (by kernel_check_true)

private theorem tile48440 : Holds test 48440 48444 :=
  @tile test 48440 4 (by kernel_check_true)

private theorem tile48444 : Holds test 48444 48448 :=
  @tile test 48444 4 (by kernel_check_true)

private theorem tile48448 : Holds test 48448 48452 :=
  @tile test 48448 4 (by kernel_check_true)

private theorem tile48452 : Holds test 48452 48456 :=
  @tile test 48452 4 (by kernel_check_true)

private theorem tile48456 : Holds test 48456 48460 :=
  @tile test 48456 4 (by kernel_check_true)

private theorem tile48460 : Holds test 48460 48464 :=
  @tile test 48460 4 (by kernel_check_true)

private theorem tile48464 : Holds test 48464 48468 :=
  @tile test 48464 4 (by kernel_check_true)

private theorem tile48468 : Holds test 48468 48472 :=
  @tile test 48468 4 (by kernel_check_true)

private theorem tile48472 : Holds test 48472 48476 :=
  @tile test 48472 4 (by kernel_check_true)

private theorem tile48476 : Holds test 48476 48480 :=
  @tile test 48476 4 (by kernel_check_true)

private theorem tile48480 : Holds test 48480 48484 :=
  @tile test 48480 4 (by kernel_check_true)

private theorem tile48484 : Holds test 48484 48488 :=
  @tile test 48484 4 (by kernel_check_true)

private theorem tile48488 : Holds test 48488 48492 :=
  @tile test 48488 4 (by kernel_check_true)

private theorem tile48492 : Holds test 48492 48496 :=
  @tile test 48492 4 (by kernel_check_true)

private theorem tile48496 : Holds test 48496 48500 :=
  @tile test 48496 4 (by kernel_check_true)

private theorem tile48500 : Holds test 48500 48504 :=
  @tile test 48500 4 (by kernel_check_true)

private theorem tile48504 : Holds test 48504 48508 :=
  @tile test 48504 4 (by kernel_check_true)

private theorem tile48508 : Holds test 48508 48512 :=
  @tile test 48508 4 (by kernel_check_true)

private theorem tile48512 : Holds test 48512 48516 :=
  @tile test 48512 4 (by kernel_check_true)

private theorem tile48516 : Holds test 48516 48520 :=
  @tile test 48516 4 (by kernel_check_true)

private theorem tile48520 : Holds test 48520 48524 :=
  @tile test 48520 4 (by kernel_check_true)

private theorem tile48524 : Holds test 48524 48528 :=
  @tile test 48524 4 (by kernel_check_true)

private theorem tile48528 : Holds test 48528 48532 :=
  @tile test 48528 4 (by kernel_check_true)

private theorem tile48532 : Holds test 48532 48536 :=
  @tile test 48532 4 (by kernel_check_true)

private theorem tile48536 : Holds test 48536 48540 :=
  @tile test 48536 4 (by kernel_check_true)

private theorem tile48540 : Holds test 48540 48544 :=
  @tile test 48540 4 (by kernel_check_true)

private theorem tile48544 : Holds test 48544 48548 :=
  @tile test 48544 4 (by kernel_check_true)

private theorem tile48548 : Holds test 48548 48552 :=
  @tile test 48548 4 (by kernel_check_true)

private theorem tile48552 : Holds test 48552 48556 :=
  @tile test 48552 4 (by kernel_check_true)

private theorem tile48556 : Holds test 48556 48560 :=
  @tile test 48556 4 (by kernel_check_true)

private theorem tile48560 : Holds test 48560 48564 :=
  @tile test 48560 4 (by kernel_check_true)

private theorem tile48564 : Holds test 48564 48568 :=
  @tile test 48564 4 (by kernel_check_true)

private theorem tile48568 : Holds test 48568 48572 :=
  @tile test 48568 4 (by kernel_check_true)

private theorem tile48572 : Holds test 48572 48576 :=
  @tile test 48572 4 (by kernel_check_true)

private theorem tile48576 : Holds test 48576 48580 :=
  @tile test 48576 4 (by kernel_check_true)

private theorem tile48580 : Holds test 48580 48584 :=
  @tile test 48580 4 (by kernel_check_true)

private theorem tile48584 : Holds test 48584 48588 :=
  @tile test 48584 4 (by kernel_check_true)

private theorem tile48588 : Holds test 48588 48592 :=
  @tile test 48588 4 (by kernel_check_true)

private theorem tile48592 : Holds test 48592 48596 :=
  @tile test 48592 4 (by kernel_check_true)

private theorem tile48596 : Holds test 48596 48600 :=
  @tile test 48596 4 (by kernel_check_true)

private theorem tile48600 : Holds test 48600 48604 :=
  @tile test 48600 4 (by kernel_check_true)

private theorem tile48604 : Holds test 48604 48608 :=
  @tile test 48604 4 (by kernel_check_true)

private theorem tile48608 : Holds test 48608 48612 :=
  @tile test 48608 4 (by kernel_check_true)

private theorem tile48612 : Holds test 48612 48616 :=
  @tile test 48612 4 (by kernel_check_true)

private theorem tile48616 : Holds test 48616 48620 :=
  @tile test 48616 4 (by kernel_check_true)

private theorem tile48620 : Holds test 48620 48624 :=
  @tile test 48620 4 (by kernel_check_true)

private theorem tile48624 : Holds test 48624 48628 :=
  @tile test 48624 4 (by kernel_check_true)

private theorem tile48628 : Holds test 48628 48632 :=
  @tile test 48628 4 (by kernel_check_true)

private theorem tile48632 : Holds test 48632 48636 :=
  @tile test 48632 4 (by kernel_check_true)

private theorem tile48636 : Holds test 48636 48640 :=
  @tile test 48636 4 (by kernel_check_true)

theorem rows48384 : Holds test 48384 48640 :=
  (join (join (join (join (join (join tile48384 tile48388) (join tile48392 tile48396)) (join (join tile48400 tile48404) (join tile48408 tile48412))) (join (join (join tile48416 tile48420) (join tile48424 tile48428)) (join (join tile48432 tile48436) (join tile48440 tile48444)))) (join (join (join (join tile48448 tile48452) (join tile48456 tile48460)) (join (join tile48464 tile48468) (join tile48472 tile48476))) (join (join (join tile48480 tile48484) (join tile48488 tile48492)) (join (join tile48496 tile48500) (join tile48504 tile48508))))) (join (join (join (join (join tile48512 tile48516) (join tile48520 tile48524)) (join (join tile48528 tile48532) (join tile48536 tile48540))) (join (join (join tile48544 tile48548) (join tile48552 tile48556)) (join (join tile48560 tile48564) (join tile48568 tile48572)))) (join (join (join (join tile48576 tile48580) (join tile48584 tile48588)) (join (join tile48592 tile48596) (join tile48600 tile48604))) (join (join (join tile48608 tile48612) (join tile48616 tile48620)) (join (join tile48624 tile48628) (join tile48632 tile48636))))))

end Levine.RankThreeLowModel
