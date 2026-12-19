import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile10496 : Holds test 10496 10500 :=
  @tile test 10496 4 (by kernel_check_true)

private theorem tile10500 : Holds test 10500 10504 :=
  @tile test 10500 4 (by kernel_check_true)

private theorem tile10504 : Holds test 10504 10508 :=
  @tile test 10504 4 (by kernel_check_true)

private theorem tile10508 : Holds test 10508 10512 :=
  @tile test 10508 4 (by kernel_check_true)

private theorem tile10512 : Holds test 10512 10516 :=
  @tile test 10512 4 (by kernel_check_true)

private theorem tile10516 : Holds test 10516 10520 :=
  @tile test 10516 4 (by kernel_check_true)

private theorem tile10520 : Holds test 10520 10524 :=
  @tile test 10520 4 (by kernel_check_true)

private theorem tile10524 : Holds test 10524 10528 :=
  @tile test 10524 4 (by kernel_check_true)

private theorem tile10528 : Holds test 10528 10532 :=
  @tile test 10528 4 (by kernel_check_true)

private theorem tile10532 : Holds test 10532 10536 :=
  @tile test 10532 4 (by kernel_check_true)

private theorem tile10536 : Holds test 10536 10540 :=
  @tile test 10536 4 (by kernel_check_true)

private theorem tile10540 : Holds test 10540 10544 :=
  @tile test 10540 4 (by kernel_check_true)

private theorem tile10544 : Holds test 10544 10548 :=
  @tile test 10544 4 (by kernel_check_true)

private theorem tile10548 : Holds test 10548 10552 :=
  @tile test 10548 4 (by kernel_check_true)

private theorem tile10552 : Holds test 10552 10556 :=
  @tile test 10552 4 (by kernel_check_true)

private theorem tile10556 : Holds test 10556 10560 :=
  @tile test 10556 4 (by kernel_check_true)

private theorem tile10560 : Holds test 10560 10564 :=
  @tile test 10560 4 (by kernel_check_true)

private theorem tile10564 : Holds test 10564 10568 :=
  @tile test 10564 4 (by kernel_check_true)

private theorem tile10568 : Holds test 10568 10572 :=
  @tile test 10568 4 (by kernel_check_true)

private theorem tile10572 : Holds test 10572 10576 :=
  @tile test 10572 4 (by kernel_check_true)

private theorem tile10576 : Holds test 10576 10580 :=
  @tile test 10576 4 (by kernel_check_true)

private theorem tile10580 : Holds test 10580 10584 :=
  @tile test 10580 4 (by kernel_check_true)

private theorem tile10584 : Holds test 10584 10588 :=
  @tile test 10584 4 (by kernel_check_true)

private theorem tile10588 : Holds test 10588 10592 :=
  @tile test 10588 4 (by kernel_check_true)

private theorem tile10592 : Holds test 10592 10596 :=
  @tile test 10592 4 (by kernel_check_true)

private theorem tile10596 : Holds test 10596 10600 :=
  @tile test 10596 4 (by kernel_check_true)

private theorem tile10600 : Holds test 10600 10604 :=
  @tile test 10600 4 (by kernel_check_true)

private theorem tile10604 : Holds test 10604 10608 :=
  @tile test 10604 4 (by kernel_check_true)

private theorem tile10608 : Holds test 10608 10612 :=
  @tile test 10608 4 (by kernel_check_true)

private theorem tile10612 : Holds test 10612 10616 :=
  @tile test 10612 4 (by kernel_check_true)

private theorem tile10616 : Holds test 10616 10620 :=
  @tile test 10616 4 (by kernel_check_true)

private theorem tile10620 : Holds test 10620 10624 :=
  @tile test 10620 4 (by kernel_check_true)

private theorem tile10624 : Holds test 10624 10628 :=
  @tile test 10624 4 (by kernel_check_true)

private theorem tile10628 : Holds test 10628 10632 :=
  @tile test 10628 4 (by kernel_check_true)

private theorem tile10632 : Holds test 10632 10636 :=
  @tile test 10632 4 (by kernel_check_true)

private theorem tile10636 : Holds test 10636 10640 :=
  @tile test 10636 4 (by kernel_check_true)

private theorem tile10640 : Holds test 10640 10644 :=
  @tile test 10640 4 (by kernel_check_true)

private theorem tile10644 : Holds test 10644 10648 :=
  @tile test 10644 4 (by kernel_check_true)

private theorem tile10648 : Holds test 10648 10652 :=
  @tile test 10648 4 (by kernel_check_true)

private theorem tile10652 : Holds test 10652 10656 :=
  @tile test 10652 4 (by kernel_check_true)

private theorem tile10656 : Holds test 10656 10660 :=
  @tile test 10656 4 (by kernel_check_true)

private theorem tile10660 : Holds test 10660 10664 :=
  @tile test 10660 4 (by kernel_check_true)

private theorem tile10664 : Holds test 10664 10668 :=
  @tile test 10664 4 (by kernel_check_true)

private theorem tile10668 : Holds test 10668 10672 :=
  @tile test 10668 4 (by kernel_check_true)

private theorem tile10672 : Holds test 10672 10676 :=
  @tile test 10672 4 (by kernel_check_true)

private theorem tile10676 : Holds test 10676 10680 :=
  @tile test 10676 4 (by kernel_check_true)

private theorem tile10680 : Holds test 10680 10684 :=
  @tile test 10680 4 (by kernel_check_true)

private theorem tile10684 : Holds test 10684 10685 :=
  @tile test 10684 1 (by kernel_check_true)

private theorem tile10685 : Holds test 10685 10686 :=
  @tile test 10685 1 (by kernel_check_true)

private theorem tile10686 : Holds test 10686 10687 :=
  @tile test 10686 1 (by kernel_check_true)

private theorem tile10687 : Holds test 10687 10688 :=
  @tile test 10687 1 (by kernel_check_true)

private theorem tile10688 : Holds test 10688 10692 :=
  @tile test 10688 4 (by kernel_check_true)

private theorem tile10692 : Holds test 10692 10696 :=
  @tile test 10692 4 (by kernel_check_true)

private theorem tile10696 : Holds test 10696 10700 :=
  @tile test 10696 4 (by kernel_check_true)

private theorem tile10700 : Holds test 10700 10704 :=
  @tile test 10700 4 (by kernel_check_true)

private theorem tile10704 : Holds test 10704 10708 :=
  @tile test 10704 4 (by kernel_check_true)

private theorem tile10708 : Holds test 10708 10712 :=
  @tile test 10708 4 (by kernel_check_true)

private theorem tile10712 : Holds test 10712 10716 :=
  @tile test 10712 4 (by kernel_check_true)

private theorem tile10716 : Holds test 10716 10720 :=
  @tile test 10716 4 (by kernel_check_true)

private theorem tile10720 : Holds test 10720 10724 :=
  @tile test 10720 4 (by kernel_check_true)

private theorem tile10724 : Holds test 10724 10728 :=
  @tile test 10724 4 (by kernel_check_true)

private theorem tile10728 : Holds test 10728 10732 :=
  @tile test 10728 4 (by kernel_check_true)

private theorem tile10732 : Holds test 10732 10736 :=
  @tile test 10732 4 (by kernel_check_true)

private theorem tile10736 : Holds test 10736 10740 :=
  @tile test 10736 4 (by kernel_check_true)

private theorem tile10740 : Holds test 10740 10744 :=
  @tile test 10740 4 (by kernel_check_true)

private theorem tile10744 : Holds test 10744 10748 :=
  @tile test 10744 4 (by kernel_check_true)

private theorem tile10748 : Holds test 10748 10752 :=
  @tile test 10748 4 (by kernel_check_true)

theorem rows10496 : Holds test 10496 10752 :=
  (join (join (join (join (join (join tile10496 tile10500) (join tile10504 tile10508)) (join (join tile10512 tile10516) (join tile10520 tile10524))) (join (join (join tile10528 tile10532) (join tile10536 tile10540)) (join (join tile10544 tile10548) (join tile10552 tile10556)))) (join (join (join (join tile10560 tile10564) (join tile10568 tile10572)) (join (join tile10576 tile10580) (join tile10584 tile10588))) (join (join (join tile10592 tile10596) (join tile10600 tile10604)) (join (join tile10608 tile10612) (join tile10616 (join tile10620 tile10624)))))) (join (join (join (join (join tile10628 tile10632) (join tile10636 tile10640)) (join (join tile10644 tile10648) (join tile10652 tile10656))) (join (join (join tile10660 tile10664) (join tile10668 tile10672)) (join (join tile10676 tile10680) (join tile10684 (join tile10685 tile10686))))) (join (join (join (join tile10687 tile10688) (join tile10692 tile10696)) (join (join tile10700 tile10704) (join tile10708 tile10712))) (join (join (join tile10716 tile10720) (join tile10724 tile10728)) (join (join tile10732 tile10736) (join tile10740 (join tile10744 tile10748)))))))

end Levine.RankThreeLowModel
