import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile38400 : Holds test 38400 38404 :=
  @tile test 38400 4 (by kernel_check_true)

private theorem tile38404 : Holds test 38404 38408 :=
  @tile test 38404 4 (by kernel_check_true)

private theorem tile38408 : Holds test 38408 38412 :=
  @tile test 38408 4 (by kernel_check_true)

private theorem tile38412 : Holds test 38412 38416 :=
  @tile test 38412 4 (by kernel_check_true)

private theorem tile38416 : Holds test 38416 38420 :=
  @tile test 38416 4 (by kernel_check_true)

private theorem tile38420 : Holds test 38420 38424 :=
  @tile test 38420 4 (by kernel_check_true)

private theorem tile38424 : Holds test 38424 38428 :=
  @tile test 38424 4 (by kernel_check_true)

private theorem tile38428 : Holds test 38428 38432 :=
  @tile test 38428 4 (by kernel_check_true)

private theorem tile38432 : Holds test 38432 38436 :=
  @tile test 38432 4 (by kernel_check_true)

private theorem tile38436 : Holds test 38436 38440 :=
  @tile test 38436 4 (by kernel_check_true)

private theorem tile38440 : Holds test 38440 38444 :=
  @tile test 38440 4 (by kernel_check_true)

private theorem tile38444 : Holds test 38444 38448 :=
  @tile test 38444 4 (by kernel_check_true)

private theorem tile38448 : Holds test 38448 38452 :=
  @tile test 38448 4 (by kernel_check_true)

private theorem tile38452 : Holds test 38452 38456 :=
  @tile test 38452 4 (by kernel_check_true)

private theorem tile38456 : Holds test 38456 38460 :=
  @tile test 38456 4 (by kernel_check_true)

private theorem tile38460 : Holds test 38460 38464 :=
  @tile test 38460 4 (by kernel_check_true)

private theorem tile38464 : Holds test 38464 38468 :=
  @tile test 38464 4 (by kernel_check_true)

private theorem tile38468 : Holds test 38468 38472 :=
  @tile test 38468 4 (by kernel_check_true)

private theorem tile38472 : Holds test 38472 38476 :=
  @tile test 38472 4 (by kernel_check_true)

private theorem tile38476 : Holds test 38476 38480 :=
  @tile test 38476 4 (by kernel_check_true)

private theorem tile38480 : Holds test 38480 38484 :=
  @tile test 38480 4 (by kernel_check_true)

private theorem tile38484 : Holds test 38484 38488 :=
  @tile test 38484 4 (by kernel_check_true)

private theorem tile38488 : Holds test 38488 38492 :=
  @tile test 38488 4 (by kernel_check_true)

private theorem tile38492 : Holds test 38492 38496 :=
  @tile test 38492 4 (by kernel_check_true)

private theorem tile38496 : Holds test 38496 38500 :=
  @tile test 38496 4 (by kernel_check_true)

private theorem tile38500 : Holds test 38500 38504 :=
  @tile test 38500 4 (by kernel_check_true)

private theorem tile38504 : Holds test 38504 38508 :=
  @tile test 38504 4 (by kernel_check_true)

private theorem tile38508 : Holds test 38508 38512 :=
  @tile test 38508 4 (by kernel_check_true)

private theorem tile38512 : Holds test 38512 38516 :=
  @tile test 38512 4 (by kernel_check_true)

private theorem tile38516 : Holds test 38516 38520 :=
  @tile test 38516 4 (by kernel_check_true)

private theorem tile38520 : Holds test 38520 38524 :=
  @tile test 38520 4 (by kernel_check_true)

private theorem tile38524 : Holds test 38524 38528 :=
  @tile test 38524 4 (by kernel_check_true)

private theorem tile38528 : Holds test 38528 38532 :=
  @tile test 38528 4 (by kernel_check_true)

private theorem tile38532 : Holds test 38532 38536 :=
  @tile test 38532 4 (by kernel_check_true)

private theorem tile38536 : Holds test 38536 38540 :=
  @tile test 38536 4 (by kernel_check_true)

private theorem tile38540 : Holds test 38540 38544 :=
  @tile test 38540 4 (by kernel_check_true)

private theorem tile38544 : Holds test 38544 38548 :=
  @tile test 38544 4 (by kernel_check_true)

private theorem tile38548 : Holds test 38548 38552 :=
  @tile test 38548 4 (by kernel_check_true)

private theorem tile38552 : Holds test 38552 38556 :=
  @tile test 38552 4 (by kernel_check_true)

private theorem tile38556 : Holds test 38556 38560 :=
  @tile test 38556 4 (by kernel_check_true)

private theorem tile38560 : Holds test 38560 38564 :=
  @tile test 38560 4 (by kernel_check_true)

private theorem tile38564 : Holds test 38564 38568 :=
  @tile test 38564 4 (by kernel_check_true)

private theorem tile38568 : Holds test 38568 38572 :=
  @tile test 38568 4 (by kernel_check_true)

private theorem tile38572 : Holds test 38572 38576 :=
  @tile test 38572 4 (by kernel_check_true)

private theorem tile38576 : Holds test 38576 38580 :=
  @tile test 38576 4 (by kernel_check_true)

private theorem tile38580 : Holds test 38580 38584 :=
  @tile test 38580 4 (by kernel_check_true)

private theorem tile38584 : Holds test 38584 38588 :=
  @tile test 38584 4 (by kernel_check_true)

private theorem tile38588 : Holds test 38588 38592 :=
  @tile test 38588 4 (by kernel_check_true)

private theorem tile38592 : Holds test 38592 38596 :=
  @tile test 38592 4 (by kernel_check_true)

private theorem tile38596 : Holds test 38596 38600 :=
  @tile test 38596 4 (by kernel_check_true)

private theorem tile38600 : Holds test 38600 38604 :=
  @tile test 38600 4 (by kernel_check_true)

private theorem tile38604 : Holds test 38604 38608 :=
  @tile test 38604 4 (by kernel_check_true)

private theorem tile38608 : Holds test 38608 38612 :=
  @tile test 38608 4 (by kernel_check_true)

private theorem tile38612 : Holds test 38612 38616 :=
  @tile test 38612 4 (by kernel_check_true)

private theorem tile38616 : Holds test 38616 38620 :=
  @tile test 38616 4 (by kernel_check_true)

private theorem tile38620 : Holds test 38620 38624 :=
  @tile test 38620 4 (by kernel_check_true)

private theorem tile38624 : Holds test 38624 38628 :=
  @tile test 38624 4 (by kernel_check_true)

private theorem tile38628 : Holds test 38628 38632 :=
  @tile test 38628 4 (by kernel_check_true)

private theorem tile38632 : Holds test 38632 38636 :=
  @tile test 38632 4 (by kernel_check_true)

private theorem tile38636 : Holds test 38636 38640 :=
  @tile test 38636 4 (by kernel_check_true)

private theorem tile38640 : Holds test 38640 38644 :=
  @tile test 38640 4 (by kernel_check_true)

private theorem tile38644 : Holds test 38644 38648 :=
  @tile test 38644 4 (by kernel_check_true)

private theorem tile38648 : Holds test 38648 38652 :=
  @tile test 38648 4 (by kernel_check_true)

private theorem tile38652 : Holds test 38652 38656 :=
  @tile test 38652 4 (by kernel_check_true)

theorem rows38400 : Holds test 38400 38656 :=
  (join (join (join (join (join (join tile38400 tile38404) (join tile38408 tile38412)) (join (join tile38416 tile38420) (join tile38424 tile38428))) (join (join (join tile38432 tile38436) (join tile38440 tile38444)) (join (join tile38448 tile38452) (join tile38456 tile38460)))) (join (join (join (join tile38464 tile38468) (join tile38472 tile38476)) (join (join tile38480 tile38484) (join tile38488 tile38492))) (join (join (join tile38496 tile38500) (join tile38504 tile38508)) (join (join tile38512 tile38516) (join tile38520 tile38524))))) (join (join (join (join (join tile38528 tile38532) (join tile38536 tile38540)) (join (join tile38544 tile38548) (join tile38552 tile38556))) (join (join (join tile38560 tile38564) (join tile38568 tile38572)) (join (join tile38576 tile38580) (join tile38584 tile38588)))) (join (join (join (join tile38592 tile38596) (join tile38600 tile38604)) (join (join tile38608 tile38612) (join tile38616 tile38620))) (join (join (join tile38624 tile38628) (join tile38632 tile38636)) (join (join tile38640 tile38644) (join tile38648 tile38652))))))

end Levine.RankThreeLowModel
