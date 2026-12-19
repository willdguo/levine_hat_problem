import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile40448 : Holds test 40448 40452 :=
  @tile test 40448 4 (by kernel_check_true)

private theorem tile40452 : Holds test 40452 40456 :=
  @tile test 40452 4 (by kernel_check_true)

private theorem tile40456 : Holds test 40456 40460 :=
  @tile test 40456 4 (by kernel_check_true)

private theorem tile40460 : Holds test 40460 40464 :=
  @tile test 40460 4 (by kernel_check_true)

private theorem tile40464 : Holds test 40464 40468 :=
  @tile test 40464 4 (by kernel_check_true)

private theorem tile40468 : Holds test 40468 40472 :=
  @tile test 40468 4 (by kernel_check_true)

private theorem tile40472 : Holds test 40472 40476 :=
  @tile test 40472 4 (by kernel_check_true)

private theorem tile40476 : Holds test 40476 40480 :=
  @tile test 40476 4 (by kernel_check_true)

private theorem tile40480 : Holds test 40480 40484 :=
  @tile test 40480 4 (by kernel_check_true)

private theorem tile40484 : Holds test 40484 40488 :=
  @tile test 40484 4 (by kernel_check_true)

private theorem tile40488 : Holds test 40488 40492 :=
  @tile test 40488 4 (by kernel_check_true)

private theorem tile40492 : Holds test 40492 40496 :=
  @tile test 40492 4 (by kernel_check_true)

private theorem tile40496 : Holds test 40496 40500 :=
  @tile test 40496 4 (by kernel_check_true)

private theorem tile40500 : Holds test 40500 40504 :=
  @tile test 40500 4 (by kernel_check_true)

private theorem tile40504 : Holds test 40504 40508 :=
  @tile test 40504 4 (by kernel_check_true)

private theorem tile40508 : Holds test 40508 40512 :=
  @tile test 40508 4 (by kernel_check_true)

private theorem tile40512 : Holds test 40512 40516 :=
  @tile test 40512 4 (by kernel_check_true)

private theorem tile40516 : Holds test 40516 40520 :=
  @tile test 40516 4 (by kernel_check_true)

private theorem tile40520 : Holds test 40520 40524 :=
  @tile test 40520 4 (by kernel_check_true)

private theorem tile40524 : Holds test 40524 40528 :=
  @tile test 40524 4 (by kernel_check_true)

private theorem tile40528 : Holds test 40528 40532 :=
  @tile test 40528 4 (by kernel_check_true)

private theorem tile40532 : Holds test 40532 40536 :=
  @tile test 40532 4 (by kernel_check_true)

private theorem tile40536 : Holds test 40536 40540 :=
  @tile test 40536 4 (by kernel_check_true)

private theorem tile40540 : Holds test 40540 40544 :=
  @tile test 40540 4 (by kernel_check_true)

private theorem tile40544 : Holds test 40544 40548 :=
  @tile test 40544 4 (by kernel_check_true)

private theorem tile40548 : Holds test 40548 40552 :=
  @tile test 40548 4 (by kernel_check_true)

private theorem tile40552 : Holds test 40552 40556 :=
  @tile test 40552 4 (by kernel_check_true)

private theorem tile40556 : Holds test 40556 40560 :=
  @tile test 40556 4 (by kernel_check_true)

private theorem tile40560 : Holds test 40560 40564 :=
  @tile test 40560 4 (by kernel_check_true)

private theorem tile40564 : Holds test 40564 40568 :=
  @tile test 40564 4 (by kernel_check_true)

private theorem tile40568 : Holds test 40568 40572 :=
  @tile test 40568 4 (by kernel_check_true)

private theorem tile40572 : Holds test 40572 40576 :=
  @tile test 40572 4 (by kernel_check_true)

private theorem tile40576 : Holds test 40576 40580 :=
  @tile test 40576 4 (by kernel_check_true)

private theorem tile40580 : Holds test 40580 40584 :=
  @tile test 40580 4 (by kernel_check_true)

private theorem tile40584 : Holds test 40584 40588 :=
  @tile test 40584 4 (by kernel_check_true)

private theorem tile40588 : Holds test 40588 40592 :=
  @tile test 40588 4 (by kernel_check_true)

private theorem tile40592 : Holds test 40592 40596 :=
  @tile test 40592 4 (by kernel_check_true)

private theorem tile40596 : Holds test 40596 40600 :=
  @tile test 40596 4 (by kernel_check_true)

private theorem tile40600 : Holds test 40600 40604 :=
  @tile test 40600 4 (by kernel_check_true)

private theorem tile40604 : Holds test 40604 40608 :=
  @tile test 40604 4 (by kernel_check_true)

private theorem tile40608 : Holds test 40608 40612 :=
  @tile test 40608 4 (by kernel_check_true)

private theorem tile40612 : Holds test 40612 40616 :=
  @tile test 40612 4 (by kernel_check_true)

private theorem tile40616 : Holds test 40616 40620 :=
  @tile test 40616 4 (by kernel_check_true)

private theorem tile40620 : Holds test 40620 40624 :=
  @tile test 40620 4 (by kernel_check_true)

private theorem tile40624 : Holds test 40624 40628 :=
  @tile test 40624 4 (by kernel_check_true)

private theorem tile40628 : Holds test 40628 40632 :=
  @tile test 40628 4 (by kernel_check_true)

private theorem tile40632 : Holds test 40632 40636 :=
  @tile test 40632 4 (by kernel_check_true)

private theorem tile40636 : Holds test 40636 40640 :=
  @tile test 40636 4 (by kernel_check_true)

private theorem tile40640 : Holds test 40640 40644 :=
  @tile test 40640 4 (by kernel_check_true)

private theorem tile40644 : Holds test 40644 40648 :=
  @tile test 40644 4 (by kernel_check_true)

private theorem tile40648 : Holds test 40648 40652 :=
  @tile test 40648 4 (by kernel_check_true)

private theorem tile40652 : Holds test 40652 40656 :=
  @tile test 40652 4 (by kernel_check_true)

private theorem tile40656 : Holds test 40656 40660 :=
  @tile test 40656 4 (by kernel_check_true)

private theorem tile40660 : Holds test 40660 40664 :=
  @tile test 40660 4 (by kernel_check_true)

private theorem tile40664 : Holds test 40664 40668 :=
  @tile test 40664 4 (by kernel_check_true)

private theorem tile40668 : Holds test 40668 40672 :=
  @tile test 40668 4 (by kernel_check_true)

private theorem tile40672 : Holds test 40672 40676 :=
  @tile test 40672 4 (by kernel_check_true)

private theorem tile40676 : Holds test 40676 40680 :=
  @tile test 40676 4 (by kernel_check_true)

private theorem tile40680 : Holds test 40680 40684 :=
  @tile test 40680 4 (by kernel_check_true)

private theorem tile40684 : Holds test 40684 40688 :=
  @tile test 40684 4 (by kernel_check_true)

private theorem tile40688 : Holds test 40688 40692 :=
  @tile test 40688 4 (by kernel_check_true)

private theorem tile40692 : Holds test 40692 40696 :=
  @tile test 40692 4 (by kernel_check_true)

private theorem tile40696 : Holds test 40696 40700 :=
  @tile test 40696 4 (by kernel_check_true)

private theorem tile40700 : Holds test 40700 40704 :=
  @tile test 40700 4 (by kernel_check_true)

theorem rows40448 : Holds test 40448 40704 :=
  (join (join (join (join (join (join tile40448 tile40452) (join tile40456 tile40460)) (join (join tile40464 tile40468) (join tile40472 tile40476))) (join (join (join tile40480 tile40484) (join tile40488 tile40492)) (join (join tile40496 tile40500) (join tile40504 tile40508)))) (join (join (join (join tile40512 tile40516) (join tile40520 tile40524)) (join (join tile40528 tile40532) (join tile40536 tile40540))) (join (join (join tile40544 tile40548) (join tile40552 tile40556)) (join (join tile40560 tile40564) (join tile40568 tile40572))))) (join (join (join (join (join tile40576 tile40580) (join tile40584 tile40588)) (join (join tile40592 tile40596) (join tile40600 tile40604))) (join (join (join tile40608 tile40612) (join tile40616 tile40620)) (join (join tile40624 tile40628) (join tile40632 tile40636)))) (join (join (join (join tile40640 tile40644) (join tile40648 tile40652)) (join (join tile40656 tile40660) (join tile40664 tile40668))) (join (join (join tile40672 tile40676) (join tile40680 tile40684)) (join (join tile40688 tile40692) (join tile40696 tile40700))))))

end Levine.RankThreeLowModel
