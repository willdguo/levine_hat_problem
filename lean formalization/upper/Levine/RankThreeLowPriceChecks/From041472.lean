import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile41472 : Holds test 41472 41476 :=
  @tile test 41472 4 (by kernel_check_true)

private theorem tile41476 : Holds test 41476 41480 :=
  @tile test 41476 4 (by kernel_check_true)

private theorem tile41480 : Holds test 41480 41484 :=
  @tile test 41480 4 (by kernel_check_true)

private theorem tile41484 : Holds test 41484 41488 :=
  @tile test 41484 4 (by kernel_check_true)

private theorem tile41488 : Holds test 41488 41492 :=
  @tile test 41488 4 (by kernel_check_true)

private theorem tile41492 : Holds test 41492 41496 :=
  @tile test 41492 4 (by kernel_check_true)

private theorem tile41496 : Holds test 41496 41500 :=
  @tile test 41496 4 (by kernel_check_true)

private theorem tile41500 : Holds test 41500 41504 :=
  @tile test 41500 4 (by kernel_check_true)

private theorem tile41504 : Holds test 41504 41508 :=
  @tile test 41504 4 (by kernel_check_true)

private theorem tile41508 : Holds test 41508 41512 :=
  @tile test 41508 4 (by kernel_check_true)

private theorem tile41512 : Holds test 41512 41516 :=
  @tile test 41512 4 (by kernel_check_true)

private theorem tile41516 : Holds test 41516 41520 :=
  @tile test 41516 4 (by kernel_check_true)

private theorem tile41520 : Holds test 41520 41524 :=
  @tile test 41520 4 (by kernel_check_true)

private theorem tile41524 : Holds test 41524 41528 :=
  @tile test 41524 4 (by kernel_check_true)

private theorem tile41528 : Holds test 41528 41532 :=
  @tile test 41528 4 (by kernel_check_true)

private theorem tile41532 : Holds test 41532 41536 :=
  @tile test 41532 4 (by kernel_check_true)

private theorem tile41536 : Holds test 41536 41540 :=
  @tile test 41536 4 (by kernel_check_true)

private theorem tile41540 : Holds test 41540 41544 :=
  @tile test 41540 4 (by kernel_check_true)

private theorem tile41544 : Holds test 41544 41548 :=
  @tile test 41544 4 (by kernel_check_true)

private theorem tile41548 : Holds test 41548 41552 :=
  @tile test 41548 4 (by kernel_check_true)

private theorem tile41552 : Holds test 41552 41556 :=
  @tile test 41552 4 (by kernel_check_true)

private theorem tile41556 : Holds test 41556 41560 :=
  @tile test 41556 4 (by kernel_check_true)

private theorem tile41560 : Holds test 41560 41564 :=
  @tile test 41560 4 (by kernel_check_true)

private theorem tile41564 : Holds test 41564 41568 :=
  @tile test 41564 4 (by kernel_check_true)

private theorem tile41568 : Holds test 41568 41572 :=
  @tile test 41568 4 (by kernel_check_true)

private theorem tile41572 : Holds test 41572 41576 :=
  @tile test 41572 4 (by kernel_check_true)

private theorem tile41576 : Holds test 41576 41580 :=
  @tile test 41576 4 (by kernel_check_true)

private theorem tile41580 : Holds test 41580 41584 :=
  @tile test 41580 4 (by kernel_check_true)

private theorem tile41584 : Holds test 41584 41588 :=
  @tile test 41584 4 (by kernel_check_true)

private theorem tile41588 : Holds test 41588 41592 :=
  @tile test 41588 4 (by kernel_check_true)

private theorem tile41592 : Holds test 41592 41596 :=
  @tile test 41592 4 (by kernel_check_true)

private theorem tile41596 : Holds test 41596 41600 :=
  @tile test 41596 4 (by kernel_check_true)

private theorem tile41600 : Holds test 41600 41604 :=
  @tile test 41600 4 (by kernel_check_true)

private theorem tile41604 : Holds test 41604 41608 :=
  @tile test 41604 4 (by kernel_check_true)

private theorem tile41608 : Holds test 41608 41612 :=
  @tile test 41608 4 (by kernel_check_true)

private theorem tile41612 : Holds test 41612 41616 :=
  @tile test 41612 4 (by kernel_check_true)

private theorem tile41616 : Holds test 41616 41620 :=
  @tile test 41616 4 (by kernel_check_true)

private theorem tile41620 : Holds test 41620 41624 :=
  @tile test 41620 4 (by kernel_check_true)

private theorem tile41624 : Holds test 41624 41628 :=
  @tile test 41624 4 (by kernel_check_true)

private theorem tile41628 : Holds test 41628 41632 :=
  @tile test 41628 4 (by kernel_check_true)

private theorem tile41632 : Holds test 41632 41636 :=
  @tile test 41632 4 (by kernel_check_true)

private theorem tile41636 : Holds test 41636 41640 :=
  @tile test 41636 4 (by kernel_check_true)

private theorem tile41640 : Holds test 41640 41644 :=
  @tile test 41640 4 (by kernel_check_true)

private theorem tile41644 : Holds test 41644 41648 :=
  @tile test 41644 4 (by kernel_check_true)

private theorem tile41648 : Holds test 41648 41652 :=
  @tile test 41648 4 (by kernel_check_true)

private theorem tile41652 : Holds test 41652 41656 :=
  @tile test 41652 4 (by kernel_check_true)

private theorem tile41656 : Holds test 41656 41660 :=
  @tile test 41656 4 (by kernel_check_true)

private theorem tile41660 : Holds test 41660 41664 :=
  @tile test 41660 4 (by kernel_check_true)

private theorem tile41664 : Holds test 41664 41668 :=
  @tile test 41664 4 (by kernel_check_true)

private theorem tile41668 : Holds test 41668 41672 :=
  @tile test 41668 4 (by kernel_check_true)

private theorem tile41672 : Holds test 41672 41676 :=
  @tile test 41672 4 (by kernel_check_true)

private theorem tile41676 : Holds test 41676 41680 :=
  @tile test 41676 4 (by kernel_check_true)

private theorem tile41680 : Holds test 41680 41684 :=
  @tile test 41680 4 (by kernel_check_true)

private theorem tile41684 : Holds test 41684 41688 :=
  @tile test 41684 4 (by kernel_check_true)

private theorem tile41688 : Holds test 41688 41692 :=
  @tile test 41688 4 (by kernel_check_true)

private theorem tile41692 : Holds test 41692 41696 :=
  @tile test 41692 4 (by kernel_check_true)

private theorem tile41696 : Holds test 41696 41700 :=
  @tile test 41696 4 (by kernel_check_true)

private theorem tile41700 : Holds test 41700 41704 :=
  @tile test 41700 4 (by kernel_check_true)

private theorem tile41704 : Holds test 41704 41708 :=
  @tile test 41704 4 (by kernel_check_true)

private theorem tile41708 : Holds test 41708 41712 :=
  @tile test 41708 4 (by kernel_check_true)

private theorem tile41712 : Holds test 41712 41716 :=
  @tile test 41712 4 (by kernel_check_true)

private theorem tile41716 : Holds test 41716 41720 :=
  @tile test 41716 4 (by kernel_check_true)

private theorem tile41720 : Holds test 41720 41724 :=
  @tile test 41720 4 (by kernel_check_true)

private theorem tile41724 : Holds test 41724 41728 :=
  @tile test 41724 4 (by kernel_check_true)

theorem rows41472 : Holds test 41472 41728 :=
  (join (join (join (join (join (join tile41472 tile41476) (join tile41480 tile41484)) (join (join tile41488 tile41492) (join tile41496 tile41500))) (join (join (join tile41504 tile41508) (join tile41512 tile41516)) (join (join tile41520 tile41524) (join tile41528 tile41532)))) (join (join (join (join tile41536 tile41540) (join tile41544 tile41548)) (join (join tile41552 tile41556) (join tile41560 tile41564))) (join (join (join tile41568 tile41572) (join tile41576 tile41580)) (join (join tile41584 tile41588) (join tile41592 tile41596))))) (join (join (join (join (join tile41600 tile41604) (join tile41608 tile41612)) (join (join tile41616 tile41620) (join tile41624 tile41628))) (join (join (join tile41632 tile41636) (join tile41640 tile41644)) (join (join tile41648 tile41652) (join tile41656 tile41660)))) (join (join (join (join tile41664 tile41668) (join tile41672 tile41676)) (join (join tile41680 tile41684) (join tile41688 tile41692))) (join (join (join tile41696 tile41700) (join tile41704 tile41708)) (join (join tile41712 tile41716) (join tile41720 tile41724))))))

end Levine.RankThreeLowModel
