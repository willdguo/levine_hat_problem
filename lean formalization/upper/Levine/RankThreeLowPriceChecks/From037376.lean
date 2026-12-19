import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile37376 : Holds test 37376 37380 :=
  @tile test 37376 4 (by kernel_check_true)

private theorem tile37380 : Holds test 37380 37384 :=
  @tile test 37380 4 (by kernel_check_true)

private theorem tile37384 : Holds test 37384 37388 :=
  @tile test 37384 4 (by kernel_check_true)

private theorem tile37388 : Holds test 37388 37392 :=
  @tile test 37388 4 (by kernel_check_true)

private theorem tile37392 : Holds test 37392 37396 :=
  @tile test 37392 4 (by kernel_check_true)

private theorem tile37396 : Holds test 37396 37400 :=
  @tile test 37396 4 (by kernel_check_true)

private theorem tile37400 : Holds test 37400 37404 :=
  @tile test 37400 4 (by kernel_check_true)

private theorem tile37404 : Holds test 37404 37408 :=
  @tile test 37404 4 (by kernel_check_true)

private theorem tile37408 : Holds test 37408 37412 :=
  @tile test 37408 4 (by kernel_check_true)

private theorem tile37412 : Holds test 37412 37416 :=
  @tile test 37412 4 (by kernel_check_true)

private theorem tile37416 : Holds test 37416 37420 :=
  @tile test 37416 4 (by kernel_check_true)

private theorem tile37420 : Holds test 37420 37424 :=
  @tile test 37420 4 (by kernel_check_true)

private theorem tile37424 : Holds test 37424 37428 :=
  @tile test 37424 4 (by kernel_check_true)

private theorem tile37428 : Holds test 37428 37432 :=
  @tile test 37428 4 (by kernel_check_true)

private theorem tile37432 : Holds test 37432 37436 :=
  @tile test 37432 4 (by kernel_check_true)

private theorem tile37436 : Holds test 37436 37440 :=
  @tile test 37436 4 (by kernel_check_true)

private theorem tile37440 : Holds test 37440 37444 :=
  @tile test 37440 4 (by kernel_check_true)

private theorem tile37444 : Holds test 37444 37448 :=
  @tile test 37444 4 (by kernel_check_true)

private theorem tile37448 : Holds test 37448 37452 :=
  @tile test 37448 4 (by kernel_check_true)

private theorem tile37452 : Holds test 37452 37456 :=
  @tile test 37452 4 (by kernel_check_true)

private theorem tile37456 : Holds test 37456 37460 :=
  @tile test 37456 4 (by kernel_check_true)

private theorem tile37460 : Holds test 37460 37464 :=
  @tile test 37460 4 (by kernel_check_true)

private theorem tile37464 : Holds test 37464 37468 :=
  @tile test 37464 4 (by kernel_check_true)

private theorem tile37468 : Holds test 37468 37472 :=
  @tile test 37468 4 (by kernel_check_true)

private theorem tile37472 : Holds test 37472 37476 :=
  @tile test 37472 4 (by kernel_check_true)

private theorem tile37476 : Holds test 37476 37480 :=
  @tile test 37476 4 (by kernel_check_true)

private theorem tile37480 : Holds test 37480 37484 :=
  @tile test 37480 4 (by kernel_check_true)

private theorem tile37484 : Holds test 37484 37488 :=
  @tile test 37484 4 (by kernel_check_true)

private theorem tile37488 : Holds test 37488 37492 :=
  @tile test 37488 4 (by kernel_check_true)

private theorem tile37492 : Holds test 37492 37496 :=
  @tile test 37492 4 (by kernel_check_true)

private theorem tile37496 : Holds test 37496 37500 :=
  @tile test 37496 4 (by kernel_check_true)

private theorem tile37500 : Holds test 37500 37504 :=
  @tile test 37500 4 (by kernel_check_true)

private theorem tile37504 : Holds test 37504 37508 :=
  @tile test 37504 4 (by kernel_check_true)

private theorem tile37508 : Holds test 37508 37512 :=
  @tile test 37508 4 (by kernel_check_true)

private theorem tile37512 : Holds test 37512 37516 :=
  @tile test 37512 4 (by kernel_check_true)

private theorem tile37516 : Holds test 37516 37520 :=
  @tile test 37516 4 (by kernel_check_true)

private theorem tile37520 : Holds test 37520 37524 :=
  @tile test 37520 4 (by kernel_check_true)

private theorem tile37524 : Holds test 37524 37528 :=
  @tile test 37524 4 (by kernel_check_true)

private theorem tile37528 : Holds test 37528 37532 :=
  @tile test 37528 4 (by kernel_check_true)

private theorem tile37532 : Holds test 37532 37536 :=
  @tile test 37532 4 (by kernel_check_true)

private theorem tile37536 : Holds test 37536 37540 :=
  @tile test 37536 4 (by kernel_check_true)

private theorem tile37540 : Holds test 37540 37544 :=
  @tile test 37540 4 (by kernel_check_true)

private theorem tile37544 : Holds test 37544 37548 :=
  @tile test 37544 4 (by kernel_check_true)

private theorem tile37548 : Holds test 37548 37552 :=
  @tile test 37548 4 (by kernel_check_true)

private theorem tile37552 : Holds test 37552 37556 :=
  @tile test 37552 4 (by kernel_check_true)

private theorem tile37556 : Holds test 37556 37560 :=
  @tile test 37556 4 (by kernel_check_true)

private theorem tile37560 : Holds test 37560 37564 :=
  @tile test 37560 4 (by kernel_check_true)

private theorem tile37564 : Holds test 37564 37568 :=
  @tile test 37564 4 (by kernel_check_true)

private theorem tile37568 : Holds test 37568 37572 :=
  @tile test 37568 4 (by kernel_check_true)

private theorem tile37572 : Holds test 37572 37576 :=
  @tile test 37572 4 (by kernel_check_true)

private theorem tile37576 : Holds test 37576 37580 :=
  @tile test 37576 4 (by kernel_check_true)

private theorem tile37580 : Holds test 37580 37584 :=
  @tile test 37580 4 (by kernel_check_true)

private theorem tile37584 : Holds test 37584 37588 :=
  @tile test 37584 4 (by kernel_check_true)

private theorem tile37588 : Holds test 37588 37592 :=
  @tile test 37588 4 (by kernel_check_true)

private theorem tile37592 : Holds test 37592 37596 :=
  @tile test 37592 4 (by kernel_check_true)

private theorem tile37596 : Holds test 37596 37600 :=
  @tile test 37596 4 (by kernel_check_true)

private theorem tile37600 : Holds test 37600 37604 :=
  @tile test 37600 4 (by kernel_check_true)

private theorem tile37604 : Holds test 37604 37608 :=
  @tile test 37604 4 (by kernel_check_true)

private theorem tile37608 : Holds test 37608 37612 :=
  @tile test 37608 4 (by kernel_check_true)

private theorem tile37612 : Holds test 37612 37616 :=
  @tile test 37612 4 (by kernel_check_true)

private theorem tile37616 : Holds test 37616 37620 :=
  @tile test 37616 4 (by kernel_check_true)

private theorem tile37620 : Holds test 37620 37624 :=
  @tile test 37620 4 (by kernel_check_true)

private theorem tile37624 : Holds test 37624 37628 :=
  @tile test 37624 4 (by kernel_check_true)

private theorem tile37628 : Holds test 37628 37632 :=
  @tile test 37628 4 (by kernel_check_true)

theorem rows37376 : Holds test 37376 37632 :=
  (join (join (join (join (join (join tile37376 tile37380) (join tile37384 tile37388)) (join (join tile37392 tile37396) (join tile37400 tile37404))) (join (join (join tile37408 tile37412) (join tile37416 tile37420)) (join (join tile37424 tile37428) (join tile37432 tile37436)))) (join (join (join (join tile37440 tile37444) (join tile37448 tile37452)) (join (join tile37456 tile37460) (join tile37464 tile37468))) (join (join (join tile37472 tile37476) (join tile37480 tile37484)) (join (join tile37488 tile37492) (join tile37496 tile37500))))) (join (join (join (join (join tile37504 tile37508) (join tile37512 tile37516)) (join (join tile37520 tile37524) (join tile37528 tile37532))) (join (join (join tile37536 tile37540) (join tile37544 tile37548)) (join (join tile37552 tile37556) (join tile37560 tile37564)))) (join (join (join (join tile37568 tile37572) (join tile37576 tile37580)) (join (join tile37584 tile37588) (join tile37592 tile37596))) (join (join (join tile37600 tile37604) (join tile37608 tile37612)) (join (join tile37616 tile37620) (join tile37624 tile37628))))))

end Levine.RankThreeLowModel
