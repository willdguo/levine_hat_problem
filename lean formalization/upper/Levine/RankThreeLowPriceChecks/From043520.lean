import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile43520 : Holds test 43520 43524 :=
  @tile test 43520 4 (by kernel_check_true)

private theorem tile43524 : Holds test 43524 43528 :=
  @tile test 43524 4 (by kernel_check_true)

private theorem tile43528 : Holds test 43528 43532 :=
  @tile test 43528 4 (by kernel_check_true)

private theorem tile43532 : Holds test 43532 43536 :=
  @tile test 43532 4 (by kernel_check_true)

private theorem tile43536 : Holds test 43536 43540 :=
  @tile test 43536 4 (by kernel_check_true)

private theorem tile43540 : Holds test 43540 43544 :=
  @tile test 43540 4 (by kernel_check_true)

private theorem tile43544 : Holds test 43544 43548 :=
  @tile test 43544 4 (by kernel_check_true)

private theorem tile43548 : Holds test 43548 43552 :=
  @tile test 43548 4 (by kernel_check_true)

private theorem tile43552 : Holds test 43552 43556 :=
  @tile test 43552 4 (by kernel_check_true)

private theorem tile43556 : Holds test 43556 43560 :=
  @tile test 43556 4 (by kernel_check_true)

private theorem tile43560 : Holds test 43560 43564 :=
  @tile test 43560 4 (by kernel_check_true)

private theorem tile43564 : Holds test 43564 43568 :=
  @tile test 43564 4 (by kernel_check_true)

private theorem tile43568 : Holds test 43568 43572 :=
  @tile test 43568 4 (by kernel_check_true)

private theorem tile43572 : Holds test 43572 43576 :=
  @tile test 43572 4 (by kernel_check_true)

private theorem tile43576 : Holds test 43576 43580 :=
  @tile test 43576 4 (by kernel_check_true)

private theorem tile43580 : Holds test 43580 43584 :=
  @tile test 43580 4 (by kernel_check_true)

private theorem tile43584 : Holds test 43584 43588 :=
  @tile test 43584 4 (by kernel_check_true)

private theorem tile43588 : Holds test 43588 43592 :=
  @tile test 43588 4 (by kernel_check_true)

private theorem tile43592 : Holds test 43592 43596 :=
  @tile test 43592 4 (by kernel_check_true)

private theorem tile43596 : Holds test 43596 43600 :=
  @tile test 43596 4 (by kernel_check_true)

private theorem tile43600 : Holds test 43600 43604 :=
  @tile test 43600 4 (by kernel_check_true)

private theorem tile43604 : Holds test 43604 43608 :=
  @tile test 43604 4 (by kernel_check_true)

private theorem tile43608 : Holds test 43608 43612 :=
  @tile test 43608 4 (by kernel_check_true)

private theorem tile43612 : Holds test 43612 43616 :=
  @tile test 43612 4 (by kernel_check_true)

private theorem tile43616 : Holds test 43616 43620 :=
  @tile test 43616 4 (by kernel_check_true)

private theorem tile43620 : Holds test 43620 43624 :=
  @tile test 43620 4 (by kernel_check_true)

private theorem tile43624 : Holds test 43624 43628 :=
  @tile test 43624 4 (by kernel_check_true)

private theorem tile43628 : Holds test 43628 43632 :=
  @tile test 43628 4 (by kernel_check_true)

private theorem tile43632 : Holds test 43632 43636 :=
  @tile test 43632 4 (by kernel_check_true)

private theorem tile43636 : Holds test 43636 43640 :=
  @tile test 43636 4 (by kernel_check_true)

private theorem tile43640 : Holds test 43640 43644 :=
  @tile test 43640 4 (by kernel_check_true)

private theorem tile43644 : Holds test 43644 43648 :=
  @tile test 43644 4 (by kernel_check_true)

private theorem tile43648 : Holds test 43648 43652 :=
  @tile test 43648 4 (by kernel_check_true)

private theorem tile43652 : Holds test 43652 43656 :=
  @tile test 43652 4 (by kernel_check_true)

private theorem tile43656 : Holds test 43656 43660 :=
  @tile test 43656 4 (by kernel_check_true)

private theorem tile43660 : Holds test 43660 43664 :=
  @tile test 43660 4 (by kernel_check_true)

private theorem tile43664 : Holds test 43664 43668 :=
  @tile test 43664 4 (by kernel_check_true)

private theorem tile43668 : Holds test 43668 43672 :=
  @tile test 43668 4 (by kernel_check_true)

private theorem tile43672 : Holds test 43672 43676 :=
  @tile test 43672 4 (by kernel_check_true)

private theorem tile43676 : Holds test 43676 43680 :=
  @tile test 43676 4 (by kernel_check_true)

private theorem tile43680 : Holds test 43680 43684 :=
  @tile test 43680 4 (by kernel_check_true)

private theorem tile43684 : Holds test 43684 43688 :=
  @tile test 43684 4 (by kernel_check_true)

private theorem tile43688 : Holds test 43688 43692 :=
  @tile test 43688 4 (by kernel_check_true)

private theorem tile43692 : Holds test 43692 43696 :=
  @tile test 43692 4 (by kernel_check_true)

private theorem tile43696 : Holds test 43696 43700 :=
  @tile test 43696 4 (by kernel_check_true)

private theorem tile43700 : Holds test 43700 43704 :=
  @tile test 43700 4 (by kernel_check_true)

private theorem tile43704 : Holds test 43704 43708 :=
  @tile test 43704 4 (by kernel_check_true)

private theorem tile43708 : Holds test 43708 43712 :=
  @tile test 43708 4 (by kernel_check_true)

private theorem tile43712 : Holds test 43712 43716 :=
  @tile test 43712 4 (by kernel_check_true)

private theorem tile43716 : Holds test 43716 43720 :=
  @tile test 43716 4 (by kernel_check_true)

private theorem tile43720 : Holds test 43720 43724 :=
  @tile test 43720 4 (by kernel_check_true)

private theorem tile43724 : Holds test 43724 43728 :=
  @tile test 43724 4 (by kernel_check_true)

private theorem tile43728 : Holds test 43728 43732 :=
  @tile test 43728 4 (by kernel_check_true)

private theorem tile43732 : Holds test 43732 43736 :=
  @tile test 43732 4 (by kernel_check_true)

private theorem tile43736 : Holds test 43736 43740 :=
  @tile test 43736 4 (by kernel_check_true)

private theorem tile43740 : Holds test 43740 43744 :=
  @tile test 43740 4 (by kernel_check_true)

private theorem tile43744 : Holds test 43744 43748 :=
  @tile test 43744 4 (by kernel_check_true)

private theorem tile43748 : Holds test 43748 43752 :=
  @tile test 43748 4 (by kernel_check_true)

private theorem tile43752 : Holds test 43752 43756 :=
  @tile test 43752 4 (by kernel_check_true)

private theorem tile43756 : Holds test 43756 43760 :=
  @tile test 43756 4 (by kernel_check_true)

private theorem tile43760 : Holds test 43760 43764 :=
  @tile test 43760 4 (by kernel_check_true)

private theorem tile43764 : Holds test 43764 43768 :=
  @tile test 43764 4 (by kernel_check_true)

private theorem tile43768 : Holds test 43768 43772 :=
  @tile test 43768 4 (by kernel_check_true)

private theorem tile43772 : Holds test 43772 43776 :=
  @tile test 43772 4 (by kernel_check_true)

theorem rows43520 : Holds test 43520 43776 :=
  (join (join (join (join (join (join tile43520 tile43524) (join tile43528 tile43532)) (join (join tile43536 tile43540) (join tile43544 tile43548))) (join (join (join tile43552 tile43556) (join tile43560 tile43564)) (join (join tile43568 tile43572) (join tile43576 tile43580)))) (join (join (join (join tile43584 tile43588) (join tile43592 tile43596)) (join (join tile43600 tile43604) (join tile43608 tile43612))) (join (join (join tile43616 tile43620) (join tile43624 tile43628)) (join (join tile43632 tile43636) (join tile43640 tile43644))))) (join (join (join (join (join tile43648 tile43652) (join tile43656 tile43660)) (join (join tile43664 tile43668) (join tile43672 tile43676))) (join (join (join tile43680 tile43684) (join tile43688 tile43692)) (join (join tile43696 tile43700) (join tile43704 tile43708)))) (join (join (join (join tile43712 tile43716) (join tile43720 tile43724)) (join (join tile43728 tile43732) (join tile43736 tile43740))) (join (join (join tile43744 tile43748) (join tile43752 tile43756)) (join (join tile43760 tile43764) (join tile43768 tile43772))))))

end Levine.RankThreeLowModel
