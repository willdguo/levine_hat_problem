import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile21504 : Holds test 21504 21508 :=
  @tile test 21504 4 (by kernel_check_true)

private theorem tile21508 : Holds test 21508 21512 :=
  @tile test 21508 4 (by kernel_check_true)

private theorem tile21512 : Holds test 21512 21516 :=
  @tile test 21512 4 (by kernel_check_true)

private theorem tile21516 : Holds test 21516 21520 :=
  @tile test 21516 4 (by kernel_check_true)

private theorem tile21520 : Holds test 21520 21524 :=
  @tile test 21520 4 (by kernel_check_true)

private theorem tile21524 : Holds test 21524 21528 :=
  @tile test 21524 4 (by kernel_check_true)

private theorem tile21528 : Holds test 21528 21532 :=
  @tile test 21528 4 (by kernel_check_true)

private theorem tile21532 : Holds test 21532 21536 :=
  @tile test 21532 4 (by kernel_check_true)

private theorem tile21536 : Holds test 21536 21540 :=
  @tile test 21536 4 (by kernel_check_true)

private theorem tile21540 : Holds test 21540 21544 :=
  @tile test 21540 4 (by kernel_check_true)

private theorem tile21544 : Holds test 21544 21548 :=
  @tile test 21544 4 (by kernel_check_true)

private theorem tile21548 : Holds test 21548 21552 :=
  @tile test 21548 4 (by kernel_check_true)

private theorem tile21552 : Holds test 21552 21556 :=
  @tile test 21552 4 (by kernel_check_true)

private theorem tile21556 : Holds test 21556 21560 :=
  @tile test 21556 4 (by kernel_check_true)

private theorem tile21560 : Holds test 21560 21564 :=
  @tile test 21560 4 (by kernel_check_true)

private theorem tile21564 : Holds test 21564 21568 :=
  @tile test 21564 4 (by kernel_check_true)

private theorem tile21568 : Holds test 21568 21572 :=
  @tile test 21568 4 (by kernel_check_true)

private theorem tile21572 : Holds test 21572 21576 :=
  @tile test 21572 4 (by kernel_check_true)

private theorem tile21576 : Holds test 21576 21580 :=
  @tile test 21576 4 (by kernel_check_true)

private theorem tile21580 : Holds test 21580 21584 :=
  @tile test 21580 4 (by kernel_check_true)

private theorem tile21584 : Holds test 21584 21588 :=
  @tile test 21584 4 (by kernel_check_true)

private theorem tile21588 : Holds test 21588 21592 :=
  @tile test 21588 4 (by kernel_check_true)

private theorem tile21592 : Holds test 21592 21596 :=
  @tile test 21592 4 (by kernel_check_true)

private theorem tile21596 : Holds test 21596 21600 :=
  @tile test 21596 4 (by kernel_check_true)

private theorem tile21600 : Holds test 21600 21604 :=
  @tile test 21600 4 (by kernel_check_true)

private theorem tile21604 : Holds test 21604 21608 :=
  @tile test 21604 4 (by kernel_check_true)

private theorem tile21608 : Holds test 21608 21612 :=
  @tile test 21608 4 (by kernel_check_true)

private theorem tile21612 : Holds test 21612 21616 :=
  @tile test 21612 4 (by kernel_check_true)

private theorem tile21616 : Holds test 21616 21620 :=
  @tile test 21616 4 (by kernel_check_true)

private theorem tile21620 : Holds test 21620 21624 :=
  @tile test 21620 4 (by kernel_check_true)

private theorem tile21624 : Holds test 21624 21628 :=
  @tile test 21624 4 (by kernel_check_true)

private theorem tile21628 : Holds test 21628 21632 :=
  @tile test 21628 4 (by kernel_check_true)

private theorem tile21632 : Holds test 21632 21636 :=
  @tile test 21632 4 (by kernel_check_true)

private theorem tile21636 : Holds test 21636 21640 :=
  @tile test 21636 4 (by kernel_check_true)

private theorem tile21640 : Holds test 21640 21644 :=
  @tile test 21640 4 (by kernel_check_true)

private theorem tile21644 : Holds test 21644 21648 :=
  @tile test 21644 4 (by kernel_check_true)

private theorem tile21648 : Holds test 21648 21652 :=
  @tile test 21648 4 (by kernel_check_true)

private theorem tile21652 : Holds test 21652 21656 :=
  @tile test 21652 4 (by kernel_check_true)

private theorem tile21656 : Holds test 21656 21660 :=
  @tile test 21656 4 (by kernel_check_true)

private theorem tile21660 : Holds test 21660 21664 :=
  @tile test 21660 4 (by kernel_check_true)

private theorem tile21664 : Holds test 21664 21668 :=
  @tile test 21664 4 (by kernel_check_true)

private theorem tile21668 : Holds test 21668 21672 :=
  @tile test 21668 4 (by kernel_check_true)

private theorem tile21672 : Holds test 21672 21676 :=
  @tile test 21672 4 (by kernel_check_true)

private theorem tile21676 : Holds test 21676 21680 :=
  @tile test 21676 4 (by kernel_check_true)

private theorem tile21680 : Holds test 21680 21684 :=
  @tile test 21680 4 (by kernel_check_true)

private theorem tile21684 : Holds test 21684 21688 :=
  @tile test 21684 4 (by kernel_check_true)

private theorem tile21688 : Holds test 21688 21692 :=
  @tile test 21688 4 (by kernel_check_true)

private theorem tile21692 : Holds test 21692 21696 :=
  @tile test 21692 4 (by kernel_check_true)

private theorem tile21696 : Holds test 21696 21700 :=
  @tile test 21696 4 (by kernel_check_true)

private theorem tile21700 : Holds test 21700 21704 :=
  @tile test 21700 4 (by kernel_check_true)

private theorem tile21704 : Holds test 21704 21708 :=
  @tile test 21704 4 (by kernel_check_true)

private theorem tile21708 : Holds test 21708 21712 :=
  @tile test 21708 4 (by kernel_check_true)

private theorem tile21712 : Holds test 21712 21716 :=
  @tile test 21712 4 (by kernel_check_true)

private theorem tile21716 : Holds test 21716 21720 :=
  @tile test 21716 4 (by kernel_check_true)

private theorem tile21720 : Holds test 21720 21724 :=
  @tile test 21720 4 (by kernel_check_true)

private theorem tile21724 : Holds test 21724 21728 :=
  @tile test 21724 4 (by kernel_check_true)

private theorem tile21728 : Holds test 21728 21732 :=
  @tile test 21728 4 (by kernel_check_true)

private theorem tile21732 : Holds test 21732 21736 :=
  @tile test 21732 4 (by kernel_check_true)

private theorem tile21736 : Holds test 21736 21740 :=
  @tile test 21736 4 (by kernel_check_true)

private theorem tile21740 : Holds test 21740 21744 :=
  @tile test 21740 4 (by kernel_check_true)

private theorem tile21744 : Holds test 21744 21748 :=
  @tile test 21744 4 (by kernel_check_true)

private theorem tile21748 : Holds test 21748 21752 :=
  @tile test 21748 4 (by kernel_check_true)

private theorem tile21752 : Holds test 21752 21756 :=
  @tile test 21752 4 (by kernel_check_true)

private theorem tile21756 : Holds test 21756 21760 :=
  @tile test 21756 4 (by kernel_check_true)

theorem rows21504 : Holds test 21504 21760 :=
  (join (join (join (join (join (join tile21504 tile21508) (join tile21512 tile21516)) (join (join tile21520 tile21524) (join tile21528 tile21532))) (join (join (join tile21536 tile21540) (join tile21544 tile21548)) (join (join tile21552 tile21556) (join tile21560 tile21564)))) (join (join (join (join tile21568 tile21572) (join tile21576 tile21580)) (join (join tile21584 tile21588) (join tile21592 tile21596))) (join (join (join tile21600 tile21604) (join tile21608 tile21612)) (join (join tile21616 tile21620) (join tile21624 tile21628))))) (join (join (join (join (join tile21632 tile21636) (join tile21640 tile21644)) (join (join tile21648 tile21652) (join tile21656 tile21660))) (join (join (join tile21664 tile21668) (join tile21672 tile21676)) (join (join tile21680 tile21684) (join tile21688 tile21692)))) (join (join (join (join tile21696 tile21700) (join tile21704 tile21708)) (join (join tile21712 tile21716) (join tile21720 tile21724))) (join (join (join tile21728 tile21732) (join tile21736 tile21740)) (join (join tile21744 tile21748) (join tile21752 tile21756))))))

end Levine.RankThreeLowModel
