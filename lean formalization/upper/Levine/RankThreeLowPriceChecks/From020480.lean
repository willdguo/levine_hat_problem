import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile20480 : Holds test 20480 20484 :=
  @tile test 20480 4 (by kernel_check_true)

private theorem tile20484 : Holds test 20484 20488 :=
  @tile test 20484 4 (by kernel_check_true)

private theorem tile20488 : Holds test 20488 20492 :=
  @tile test 20488 4 (by kernel_check_true)

private theorem tile20492 : Holds test 20492 20496 :=
  @tile test 20492 4 (by kernel_check_true)

private theorem tile20496 : Holds test 20496 20500 :=
  @tile test 20496 4 (by kernel_check_true)

private theorem tile20500 : Holds test 20500 20504 :=
  @tile test 20500 4 (by kernel_check_true)

private theorem tile20504 : Holds test 20504 20508 :=
  @tile test 20504 4 (by kernel_check_true)

private theorem tile20508 : Holds test 20508 20512 :=
  @tile test 20508 4 (by kernel_check_true)

private theorem tile20512 : Holds test 20512 20516 :=
  @tile test 20512 4 (by kernel_check_true)

private theorem tile20516 : Holds test 20516 20520 :=
  @tile test 20516 4 (by kernel_check_true)

private theorem tile20520 : Holds test 20520 20524 :=
  @tile test 20520 4 (by kernel_check_true)

private theorem tile20524 : Holds test 20524 20528 :=
  @tile test 20524 4 (by kernel_check_true)

private theorem tile20528 : Holds test 20528 20532 :=
  @tile test 20528 4 (by kernel_check_true)

private theorem tile20532 : Holds test 20532 20536 :=
  @tile test 20532 4 (by kernel_check_true)

private theorem tile20536 : Holds test 20536 20540 :=
  @tile test 20536 4 (by kernel_check_true)

private theorem tile20540 : Holds test 20540 20544 :=
  @tile test 20540 4 (by kernel_check_true)

private theorem tile20544 : Holds test 20544 20548 :=
  @tile test 20544 4 (by kernel_check_true)

private theorem tile20548 : Holds test 20548 20552 :=
  @tile test 20548 4 (by kernel_check_true)

private theorem tile20552 : Holds test 20552 20556 :=
  @tile test 20552 4 (by kernel_check_true)

private theorem tile20556 : Holds test 20556 20560 :=
  @tile test 20556 4 (by kernel_check_true)

private theorem tile20560 : Holds test 20560 20564 :=
  @tile test 20560 4 (by kernel_check_true)

private theorem tile20564 : Holds test 20564 20568 :=
  @tile test 20564 4 (by kernel_check_true)

private theorem tile20568 : Holds test 20568 20572 :=
  @tile test 20568 4 (by kernel_check_true)

private theorem tile20572 : Holds test 20572 20576 :=
  @tile test 20572 4 (by kernel_check_true)

private theorem tile20576 : Holds test 20576 20580 :=
  @tile test 20576 4 (by kernel_check_true)

private theorem tile20580 : Holds test 20580 20584 :=
  @tile test 20580 4 (by kernel_check_true)

private theorem tile20584 : Holds test 20584 20588 :=
  @tile test 20584 4 (by kernel_check_true)

private theorem tile20588 : Holds test 20588 20592 :=
  @tile test 20588 4 (by kernel_check_true)

private theorem tile20592 : Holds test 20592 20596 :=
  @tile test 20592 4 (by kernel_check_true)

private theorem tile20596 : Holds test 20596 20600 :=
  @tile test 20596 4 (by kernel_check_true)

private theorem tile20600 : Holds test 20600 20604 :=
  @tile test 20600 4 (by kernel_check_true)

private theorem tile20604 : Holds test 20604 20608 :=
  @tile test 20604 4 (by kernel_check_true)

private theorem tile20608 : Holds test 20608 20612 :=
  @tile test 20608 4 (by kernel_check_true)

private theorem tile20612 : Holds test 20612 20616 :=
  @tile test 20612 4 (by kernel_check_true)

private theorem tile20616 : Holds test 20616 20620 :=
  @tile test 20616 4 (by kernel_check_true)

private theorem tile20620 : Holds test 20620 20624 :=
  @tile test 20620 4 (by kernel_check_true)

private theorem tile20624 : Holds test 20624 20628 :=
  @tile test 20624 4 (by kernel_check_true)

private theorem tile20628 : Holds test 20628 20632 :=
  @tile test 20628 4 (by kernel_check_true)

private theorem tile20632 : Holds test 20632 20636 :=
  @tile test 20632 4 (by kernel_check_true)

private theorem tile20636 : Holds test 20636 20640 :=
  @tile test 20636 4 (by kernel_check_true)

private theorem tile20640 : Holds test 20640 20644 :=
  @tile test 20640 4 (by kernel_check_true)

private theorem tile20644 : Holds test 20644 20648 :=
  @tile test 20644 4 (by kernel_check_true)

private theorem tile20648 : Holds test 20648 20652 :=
  @tile test 20648 4 (by kernel_check_true)

private theorem tile20652 : Holds test 20652 20656 :=
  @tile test 20652 4 (by kernel_check_true)

private theorem tile20656 : Holds test 20656 20660 :=
  @tile test 20656 4 (by kernel_check_true)

private theorem tile20660 : Holds test 20660 20664 :=
  @tile test 20660 4 (by kernel_check_true)

private theorem tile20664 : Holds test 20664 20668 :=
  @tile test 20664 4 (by kernel_check_true)

private theorem tile20668 : Holds test 20668 20672 :=
  @tile test 20668 4 (by kernel_check_true)

private theorem tile20672 : Holds test 20672 20676 :=
  @tile test 20672 4 (by kernel_check_true)

private theorem tile20676 : Holds test 20676 20680 :=
  @tile test 20676 4 (by kernel_check_true)

private theorem tile20680 : Holds test 20680 20684 :=
  @tile test 20680 4 (by kernel_check_true)

private theorem tile20684 : Holds test 20684 20688 :=
  @tile test 20684 4 (by kernel_check_true)

private theorem tile20688 : Holds test 20688 20692 :=
  @tile test 20688 4 (by kernel_check_true)

private theorem tile20692 : Holds test 20692 20696 :=
  @tile test 20692 4 (by kernel_check_true)

private theorem tile20696 : Holds test 20696 20700 :=
  @tile test 20696 4 (by kernel_check_true)

private theorem tile20700 : Holds test 20700 20704 :=
  @tile test 20700 4 (by kernel_check_true)

private theorem tile20704 : Holds test 20704 20708 :=
  @tile test 20704 4 (by kernel_check_true)

private theorem tile20708 : Holds test 20708 20712 :=
  @tile test 20708 4 (by kernel_check_true)

private theorem tile20712 : Holds test 20712 20716 :=
  @tile test 20712 4 (by kernel_check_true)

private theorem tile20716 : Holds test 20716 20720 :=
  @tile test 20716 4 (by kernel_check_true)

private theorem tile20720 : Holds test 20720 20724 :=
  @tile test 20720 4 (by kernel_check_true)

private theorem tile20724 : Holds test 20724 20728 :=
  @tile test 20724 4 (by kernel_check_true)

private theorem tile20728 : Holds test 20728 20732 :=
  @tile test 20728 4 (by kernel_check_true)

private theorem tile20732 : Holds test 20732 20736 :=
  @tile test 20732 4 (by kernel_check_true)

theorem rows20480 : Holds test 20480 20736 :=
  (join (join (join (join (join (join tile20480 tile20484) (join tile20488 tile20492)) (join (join tile20496 tile20500) (join tile20504 tile20508))) (join (join (join tile20512 tile20516) (join tile20520 tile20524)) (join (join tile20528 tile20532) (join tile20536 tile20540)))) (join (join (join (join tile20544 tile20548) (join tile20552 tile20556)) (join (join tile20560 tile20564) (join tile20568 tile20572))) (join (join (join tile20576 tile20580) (join tile20584 tile20588)) (join (join tile20592 tile20596) (join tile20600 tile20604))))) (join (join (join (join (join tile20608 tile20612) (join tile20616 tile20620)) (join (join tile20624 tile20628) (join tile20632 tile20636))) (join (join (join tile20640 tile20644) (join tile20648 tile20652)) (join (join tile20656 tile20660) (join tile20664 tile20668)))) (join (join (join (join tile20672 tile20676) (join tile20680 tile20684)) (join (join tile20688 tile20692) (join tile20696 tile20700))) (join (join (join tile20704 tile20708) (join tile20712 tile20716)) (join (join tile20720 tile20724) (join tile20728 tile20732))))))

end Levine.RankThreeLowModel
