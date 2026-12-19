import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile24576 : Holds test 24576 24580 :=
  @tile test 24576 4 (by kernel_check_true)

private theorem tile24580 : Holds test 24580 24584 :=
  @tile test 24580 4 (by kernel_check_true)

private theorem tile24584 : Holds test 24584 24588 :=
  @tile test 24584 4 (by kernel_check_true)

private theorem tile24588 : Holds test 24588 24592 :=
  @tile test 24588 4 (by kernel_check_true)

private theorem tile24592 : Holds test 24592 24596 :=
  @tile test 24592 4 (by kernel_check_true)

private theorem tile24596 : Holds test 24596 24600 :=
  @tile test 24596 4 (by kernel_check_true)

private theorem tile24600 : Holds test 24600 24604 :=
  @tile test 24600 4 (by kernel_check_true)

private theorem tile24604 : Holds test 24604 24608 :=
  @tile test 24604 4 (by kernel_check_true)

private theorem tile24608 : Holds test 24608 24612 :=
  @tile test 24608 4 (by kernel_check_true)

private theorem tile24612 : Holds test 24612 24616 :=
  @tile test 24612 4 (by kernel_check_true)

private theorem tile24616 : Holds test 24616 24620 :=
  @tile test 24616 4 (by kernel_check_true)

private theorem tile24620 : Holds test 24620 24624 :=
  @tile test 24620 4 (by kernel_check_true)

private theorem tile24624 : Holds test 24624 24628 :=
  @tile test 24624 4 (by kernel_check_true)

private theorem tile24628 : Holds test 24628 24632 :=
  @tile test 24628 4 (by kernel_check_true)

private theorem tile24632 : Holds test 24632 24636 :=
  @tile test 24632 4 (by kernel_check_true)

private theorem tile24636 : Holds test 24636 24640 :=
  @tile test 24636 4 (by kernel_check_true)

private theorem tile24640 : Holds test 24640 24644 :=
  @tile test 24640 4 (by kernel_check_true)

private theorem tile24644 : Holds test 24644 24648 :=
  @tile test 24644 4 (by kernel_check_true)

private theorem tile24648 : Holds test 24648 24652 :=
  @tile test 24648 4 (by kernel_check_true)

private theorem tile24652 : Holds test 24652 24656 :=
  @tile test 24652 4 (by kernel_check_true)

private theorem tile24656 : Holds test 24656 24660 :=
  @tile test 24656 4 (by kernel_check_true)

private theorem tile24660 : Holds test 24660 24664 :=
  @tile test 24660 4 (by kernel_check_true)

private theorem tile24664 : Holds test 24664 24668 :=
  @tile test 24664 4 (by kernel_check_true)

private theorem tile24668 : Holds test 24668 24672 :=
  @tile test 24668 4 (by kernel_check_true)

private theorem tile24672 : Holds test 24672 24676 :=
  @tile test 24672 4 (by kernel_check_true)

private theorem tile24676 : Holds test 24676 24680 :=
  @tile test 24676 4 (by kernel_check_true)

private theorem tile24680 : Holds test 24680 24684 :=
  @tile test 24680 4 (by kernel_check_true)

private theorem tile24684 : Holds test 24684 24688 :=
  @tile test 24684 4 (by kernel_check_true)

private theorem tile24688 : Holds test 24688 24692 :=
  @tile test 24688 4 (by kernel_check_true)

private theorem tile24692 : Holds test 24692 24696 :=
  @tile test 24692 4 (by kernel_check_true)

private theorem tile24696 : Holds test 24696 24700 :=
  @tile test 24696 4 (by kernel_check_true)

private theorem tile24700 : Holds test 24700 24704 :=
  @tile test 24700 4 (by kernel_check_true)

private theorem tile24704 : Holds test 24704 24708 :=
  @tile test 24704 4 (by kernel_check_true)

private theorem tile24708 : Holds test 24708 24712 :=
  @tile test 24708 4 (by kernel_check_true)

private theorem tile24712 : Holds test 24712 24716 :=
  @tile test 24712 4 (by kernel_check_true)

private theorem tile24716 : Holds test 24716 24720 :=
  @tile test 24716 4 (by kernel_check_true)

private theorem tile24720 : Holds test 24720 24724 :=
  @tile test 24720 4 (by kernel_check_true)

private theorem tile24724 : Holds test 24724 24728 :=
  @tile test 24724 4 (by kernel_check_true)

private theorem tile24728 : Holds test 24728 24732 :=
  @tile test 24728 4 (by kernel_check_true)

private theorem tile24732 : Holds test 24732 24736 :=
  @tile test 24732 4 (by kernel_check_true)

private theorem tile24736 : Holds test 24736 24740 :=
  @tile test 24736 4 (by kernel_check_true)

private theorem tile24740 : Holds test 24740 24744 :=
  @tile test 24740 4 (by kernel_check_true)

private theorem tile24744 : Holds test 24744 24748 :=
  @tile test 24744 4 (by kernel_check_true)

private theorem tile24748 : Holds test 24748 24752 :=
  @tile test 24748 4 (by kernel_check_true)

private theorem tile24752 : Holds test 24752 24756 :=
  @tile test 24752 4 (by kernel_check_true)

private theorem tile24756 : Holds test 24756 24760 :=
  @tile test 24756 4 (by kernel_check_true)

private theorem tile24760 : Holds test 24760 24764 :=
  @tile test 24760 4 (by kernel_check_true)

private theorem tile24764 : Holds test 24764 24768 :=
  @tile test 24764 4 (by kernel_check_true)

private theorem tile24768 : Holds test 24768 24772 :=
  @tile test 24768 4 (by kernel_check_true)

private theorem tile24772 : Holds test 24772 24776 :=
  @tile test 24772 4 (by kernel_check_true)

private theorem tile24776 : Holds test 24776 24780 :=
  @tile test 24776 4 (by kernel_check_true)

private theorem tile24780 : Holds test 24780 24784 :=
  @tile test 24780 4 (by kernel_check_true)

private theorem tile24784 : Holds test 24784 24788 :=
  @tile test 24784 4 (by kernel_check_true)

private theorem tile24788 : Holds test 24788 24792 :=
  @tile test 24788 4 (by kernel_check_true)

private theorem tile24792 : Holds test 24792 24796 :=
  @tile test 24792 4 (by kernel_check_true)

private theorem tile24796 : Holds test 24796 24800 :=
  @tile test 24796 4 (by kernel_check_true)

private theorem tile24800 : Holds test 24800 24804 :=
  @tile test 24800 4 (by kernel_check_true)

private theorem tile24804 : Holds test 24804 24808 :=
  @tile test 24804 4 (by kernel_check_true)

private theorem tile24808 : Holds test 24808 24812 :=
  @tile test 24808 4 (by kernel_check_true)

private theorem tile24812 : Holds test 24812 24816 :=
  @tile test 24812 4 (by kernel_check_true)

private theorem tile24816 : Holds test 24816 24820 :=
  @tile test 24816 4 (by kernel_check_true)

private theorem tile24820 : Holds test 24820 24824 :=
  @tile test 24820 4 (by kernel_check_true)

private theorem tile24824 : Holds test 24824 24828 :=
  @tile test 24824 4 (by kernel_check_true)

private theorem tile24828 : Holds test 24828 24832 :=
  @tile test 24828 4 (by kernel_check_true)

theorem rows24576 : Holds test 24576 24832 :=
  (join (join (join (join (join (join tile24576 tile24580) (join tile24584 tile24588)) (join (join tile24592 tile24596) (join tile24600 tile24604))) (join (join (join tile24608 tile24612) (join tile24616 tile24620)) (join (join tile24624 tile24628) (join tile24632 tile24636)))) (join (join (join (join tile24640 tile24644) (join tile24648 tile24652)) (join (join tile24656 tile24660) (join tile24664 tile24668))) (join (join (join tile24672 tile24676) (join tile24680 tile24684)) (join (join tile24688 tile24692) (join tile24696 tile24700))))) (join (join (join (join (join tile24704 tile24708) (join tile24712 tile24716)) (join (join tile24720 tile24724) (join tile24728 tile24732))) (join (join (join tile24736 tile24740) (join tile24744 tile24748)) (join (join tile24752 tile24756) (join tile24760 tile24764)))) (join (join (join (join tile24768 tile24772) (join tile24776 tile24780)) (join (join tile24784 tile24788) (join tile24792 tile24796))) (join (join (join tile24800 tile24804) (join tile24808 tile24812)) (join (join tile24816 tile24820) (join tile24824 tile24828))))))

end Levine.RankThreeLowModel
