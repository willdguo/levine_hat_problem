import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile19456 : Holds test 19456 19460 :=
  @tile test 19456 4 (by kernel_check_true)

private theorem tile19460 : Holds test 19460 19464 :=
  @tile test 19460 4 (by kernel_check_true)

private theorem tile19464 : Holds test 19464 19468 :=
  @tile test 19464 4 (by kernel_check_true)

private theorem tile19468 : Holds test 19468 19472 :=
  @tile test 19468 4 (by kernel_check_true)

private theorem tile19472 : Holds test 19472 19476 :=
  @tile test 19472 4 (by kernel_check_true)

private theorem tile19476 : Holds test 19476 19480 :=
  @tile test 19476 4 (by kernel_check_true)

private theorem tile19480 : Holds test 19480 19484 :=
  @tile test 19480 4 (by kernel_check_true)

private theorem tile19484 : Holds test 19484 19488 :=
  @tile test 19484 4 (by kernel_check_true)

private theorem tile19488 : Holds test 19488 19492 :=
  @tile test 19488 4 (by kernel_check_true)

private theorem tile19492 : Holds test 19492 19496 :=
  @tile test 19492 4 (by kernel_check_true)

private theorem tile19496 : Holds test 19496 19500 :=
  @tile test 19496 4 (by kernel_check_true)

private theorem tile19500 : Holds test 19500 19504 :=
  @tile test 19500 4 (by kernel_check_true)

private theorem tile19504 : Holds test 19504 19508 :=
  @tile test 19504 4 (by kernel_check_true)

private theorem tile19508 : Holds test 19508 19512 :=
  @tile test 19508 4 (by kernel_check_true)

private theorem tile19512 : Holds test 19512 19516 :=
  @tile test 19512 4 (by kernel_check_true)

private theorem tile19516 : Holds test 19516 19520 :=
  @tile test 19516 4 (by kernel_check_true)

private theorem tile19520 : Holds test 19520 19524 :=
  @tile test 19520 4 (by kernel_check_true)

private theorem tile19524 : Holds test 19524 19528 :=
  @tile test 19524 4 (by kernel_check_true)

private theorem tile19528 : Holds test 19528 19532 :=
  @tile test 19528 4 (by kernel_check_true)

private theorem tile19532 : Holds test 19532 19536 :=
  @tile test 19532 4 (by kernel_check_true)

private theorem tile19536 : Holds test 19536 19540 :=
  @tile test 19536 4 (by kernel_check_true)

private theorem tile19540 : Holds test 19540 19544 :=
  @tile test 19540 4 (by kernel_check_true)

private theorem tile19544 : Holds test 19544 19548 :=
  @tile test 19544 4 (by kernel_check_true)

private theorem tile19548 : Holds test 19548 19552 :=
  @tile test 19548 4 (by kernel_check_true)

private theorem tile19552 : Holds test 19552 19556 :=
  @tile test 19552 4 (by kernel_check_true)

private theorem tile19556 : Holds test 19556 19560 :=
  @tile test 19556 4 (by kernel_check_true)

private theorem tile19560 : Holds test 19560 19564 :=
  @tile test 19560 4 (by kernel_check_true)

private theorem tile19564 : Holds test 19564 19568 :=
  @tile test 19564 4 (by kernel_check_true)

private theorem tile19568 : Holds test 19568 19572 :=
  @tile test 19568 4 (by kernel_check_true)

private theorem tile19572 : Holds test 19572 19576 :=
  @tile test 19572 4 (by kernel_check_true)

private theorem tile19576 : Holds test 19576 19580 :=
  @tile test 19576 4 (by kernel_check_true)

private theorem tile19580 : Holds test 19580 19584 :=
  @tile test 19580 4 (by kernel_check_true)

private theorem tile19584 : Holds test 19584 19588 :=
  @tile test 19584 4 (by kernel_check_true)

private theorem tile19588 : Holds test 19588 19592 :=
  @tile test 19588 4 (by kernel_check_true)

private theorem tile19592 : Holds test 19592 19596 :=
  @tile test 19592 4 (by kernel_check_true)

private theorem tile19596 : Holds test 19596 19600 :=
  @tile test 19596 4 (by kernel_check_true)

private theorem tile19600 : Holds test 19600 19604 :=
  @tile test 19600 4 (by kernel_check_true)

private theorem tile19604 : Holds test 19604 19608 :=
  @tile test 19604 4 (by kernel_check_true)

private theorem tile19608 : Holds test 19608 19612 :=
  @tile test 19608 4 (by kernel_check_true)

private theorem tile19612 : Holds test 19612 19616 :=
  @tile test 19612 4 (by kernel_check_true)

private theorem tile19616 : Holds test 19616 19620 :=
  @tile test 19616 4 (by kernel_check_true)

private theorem tile19620 : Holds test 19620 19624 :=
  @tile test 19620 4 (by kernel_check_true)

private theorem tile19624 : Holds test 19624 19628 :=
  @tile test 19624 4 (by kernel_check_true)

private theorem tile19628 : Holds test 19628 19632 :=
  @tile test 19628 4 (by kernel_check_true)

private theorem tile19632 : Holds test 19632 19636 :=
  @tile test 19632 4 (by kernel_check_true)

private theorem tile19636 : Holds test 19636 19640 :=
  @tile test 19636 4 (by kernel_check_true)

private theorem tile19640 : Holds test 19640 19644 :=
  @tile test 19640 4 (by kernel_check_true)

private theorem tile19644 : Holds test 19644 19648 :=
  @tile test 19644 4 (by kernel_check_true)

private theorem tile19648 : Holds test 19648 19652 :=
  @tile test 19648 4 (by kernel_check_true)

private theorem tile19652 : Holds test 19652 19656 :=
  @tile test 19652 4 (by kernel_check_true)

private theorem tile19656 : Holds test 19656 19660 :=
  @tile test 19656 4 (by kernel_check_true)

private theorem tile19660 : Holds test 19660 19664 :=
  @tile test 19660 4 (by kernel_check_true)

private theorem tile19664 : Holds test 19664 19668 :=
  @tile test 19664 4 (by kernel_check_true)

private theorem tile19668 : Holds test 19668 19672 :=
  @tile test 19668 4 (by kernel_check_true)

private theorem tile19672 : Holds test 19672 19676 :=
  @tile test 19672 4 (by kernel_check_true)

private theorem tile19676 : Holds test 19676 19680 :=
  @tile test 19676 4 (by kernel_check_true)

private theorem tile19680 : Holds test 19680 19684 :=
  @tile test 19680 4 (by kernel_check_true)

private theorem tile19684 : Holds test 19684 19688 :=
  @tile test 19684 4 (by kernel_check_true)

private theorem tile19688 : Holds test 19688 19692 :=
  @tile test 19688 4 (by kernel_check_true)

private theorem tile19692 : Holds test 19692 19696 :=
  @tile test 19692 4 (by kernel_check_true)

private theorem tile19696 : Holds test 19696 19700 :=
  @tile test 19696 4 (by kernel_check_true)

private theorem tile19700 : Holds test 19700 19704 :=
  @tile test 19700 4 (by kernel_check_true)

private theorem tile19704 : Holds test 19704 19708 :=
  @tile test 19704 4 (by kernel_check_true)

private theorem tile19708 : Holds test 19708 19712 :=
  @tile test 19708 4 (by kernel_check_true)

theorem rows19456 : Holds test 19456 19712 :=
  (join (join (join (join (join (join tile19456 tile19460) (join tile19464 tile19468)) (join (join tile19472 tile19476) (join tile19480 tile19484))) (join (join (join tile19488 tile19492) (join tile19496 tile19500)) (join (join tile19504 tile19508) (join tile19512 tile19516)))) (join (join (join (join tile19520 tile19524) (join tile19528 tile19532)) (join (join tile19536 tile19540) (join tile19544 tile19548))) (join (join (join tile19552 tile19556) (join tile19560 tile19564)) (join (join tile19568 tile19572) (join tile19576 tile19580))))) (join (join (join (join (join tile19584 tile19588) (join tile19592 tile19596)) (join (join tile19600 tile19604) (join tile19608 tile19612))) (join (join (join tile19616 tile19620) (join tile19624 tile19628)) (join (join tile19632 tile19636) (join tile19640 tile19644)))) (join (join (join (join tile19648 tile19652) (join tile19656 tile19660)) (join (join tile19664 tile19668) (join tile19672 tile19676))) (join (join (join tile19680 tile19684) (join tile19688 tile19692)) (join (join tile19696 tile19700) (join tile19704 tile19708))))))

end Levine.RankThreeLowModel
