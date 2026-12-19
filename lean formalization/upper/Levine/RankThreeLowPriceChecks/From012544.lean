import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile12544 : Holds test 12544 12548 :=
  @tile test 12544 4 (by kernel_check_true)

private theorem tile12548 : Holds test 12548 12552 :=
  @tile test 12548 4 (by kernel_check_true)

private theorem tile12552 : Holds test 12552 12556 :=
  @tile test 12552 4 (by kernel_check_true)

private theorem tile12556 : Holds test 12556 12560 :=
  @tile test 12556 4 (by kernel_check_true)

private theorem tile12560 : Holds test 12560 12564 :=
  @tile test 12560 4 (by kernel_check_true)

private theorem tile12564 : Holds test 12564 12568 :=
  @tile test 12564 4 (by kernel_check_true)

private theorem tile12568 : Holds test 12568 12572 :=
  @tile test 12568 4 (by kernel_check_true)

private theorem tile12572 : Holds test 12572 12576 :=
  @tile test 12572 4 (by kernel_check_true)

private theorem tile12576 : Holds test 12576 12580 :=
  @tile test 12576 4 (by kernel_check_true)

private theorem tile12580 : Holds test 12580 12584 :=
  @tile test 12580 4 (by kernel_check_true)

private theorem tile12584 : Holds test 12584 12588 :=
  @tile test 12584 4 (by kernel_check_true)

private theorem tile12588 : Holds test 12588 12592 :=
  @tile test 12588 4 (by kernel_check_true)

private theorem tile12592 : Holds test 12592 12596 :=
  @tile test 12592 4 (by kernel_check_true)

private theorem tile12596 : Holds test 12596 12600 :=
  @tile test 12596 4 (by kernel_check_true)

private theorem tile12600 : Holds test 12600 12604 :=
  @tile test 12600 4 (by kernel_check_true)

private theorem tile12604 : Holds test 12604 12608 :=
  @tile test 12604 4 (by kernel_check_true)

private theorem tile12608 : Holds test 12608 12612 :=
  @tile test 12608 4 (by kernel_check_true)

private theorem tile12612 : Holds test 12612 12616 :=
  @tile test 12612 4 (by kernel_check_true)

private theorem tile12616 : Holds test 12616 12620 :=
  @tile test 12616 4 (by kernel_check_true)

private theorem tile12620 : Holds test 12620 12624 :=
  @tile test 12620 4 (by kernel_check_true)

private theorem tile12624 : Holds test 12624 12628 :=
  @tile test 12624 4 (by kernel_check_true)

private theorem tile12628 : Holds test 12628 12632 :=
  @tile test 12628 4 (by kernel_check_true)

private theorem tile12632 : Holds test 12632 12636 :=
  @tile test 12632 4 (by kernel_check_true)

private theorem tile12636 : Holds test 12636 12640 :=
  @tile test 12636 4 (by kernel_check_true)

private theorem tile12640 : Holds test 12640 12644 :=
  @tile test 12640 4 (by kernel_check_true)

private theorem tile12644 : Holds test 12644 12648 :=
  @tile test 12644 4 (by kernel_check_true)

private theorem tile12648 : Holds test 12648 12652 :=
  @tile test 12648 4 (by kernel_check_true)

private theorem tile12652 : Holds test 12652 12656 :=
  @tile test 12652 4 (by kernel_check_true)

private theorem tile12656 : Holds test 12656 12660 :=
  @tile test 12656 4 (by kernel_check_true)

private theorem tile12660 : Holds test 12660 12664 :=
  @tile test 12660 4 (by kernel_check_true)

private theorem tile12664 : Holds test 12664 12668 :=
  @tile test 12664 4 (by kernel_check_true)

private theorem tile12668 : Holds test 12668 12672 :=
  @tile test 12668 4 (by kernel_check_true)

private theorem tile12672 : Holds test 12672 12676 :=
  @tile test 12672 4 (by kernel_check_true)

private theorem tile12676 : Holds test 12676 12680 :=
  @tile test 12676 4 (by kernel_check_true)

private theorem tile12680 : Holds test 12680 12684 :=
  @tile test 12680 4 (by kernel_check_true)

private theorem tile12684 : Holds test 12684 12688 :=
  @tile test 12684 4 (by kernel_check_true)

private theorem tile12688 : Holds test 12688 12692 :=
  @tile test 12688 4 (by kernel_check_true)

private theorem tile12692 : Holds test 12692 12696 :=
  @tile test 12692 4 (by kernel_check_true)

private theorem tile12696 : Holds test 12696 12700 :=
  @tile test 12696 4 (by kernel_check_true)

private theorem tile12700 : Holds test 12700 12704 :=
  @tile test 12700 4 (by kernel_check_true)

private theorem tile12704 : Holds test 12704 12708 :=
  @tile test 12704 4 (by kernel_check_true)

private theorem tile12708 : Holds test 12708 12712 :=
  @tile test 12708 4 (by kernel_check_true)

private theorem tile12712 : Holds test 12712 12716 :=
  @tile test 12712 4 (by kernel_check_true)

private theorem tile12716 : Holds test 12716 12720 :=
  @tile test 12716 4 (by kernel_check_true)

private theorem tile12720 : Holds test 12720 12724 :=
  @tile test 12720 4 (by kernel_check_true)

private theorem tile12724 : Holds test 12724 12728 :=
  @tile test 12724 4 (by kernel_check_true)

private theorem tile12728 : Holds test 12728 12732 :=
  @tile test 12728 4 (by kernel_check_true)

private theorem tile12732 : Holds test 12732 12736 :=
  @tile test 12732 4 (by kernel_check_true)

private theorem tile12736 : Holds test 12736 12740 :=
  @tile test 12736 4 (by kernel_check_true)

private theorem tile12740 : Holds test 12740 12744 :=
  @tile test 12740 4 (by kernel_check_true)

private theorem tile12744 : Holds test 12744 12748 :=
  @tile test 12744 4 (by kernel_check_true)

private theorem tile12748 : Holds test 12748 12752 :=
  @tile test 12748 4 (by kernel_check_true)

private theorem tile12752 : Holds test 12752 12756 :=
  @tile test 12752 4 (by kernel_check_true)

private theorem tile12756 : Holds test 12756 12760 :=
  @tile test 12756 4 (by kernel_check_true)

private theorem tile12760 : Holds test 12760 12764 :=
  @tile test 12760 4 (by kernel_check_true)

private theorem tile12764 : Holds test 12764 12768 :=
  @tile test 12764 4 (by kernel_check_true)

private theorem tile12768 : Holds test 12768 12772 :=
  @tile test 12768 4 (by kernel_check_true)

private theorem tile12772 : Holds test 12772 12776 :=
  @tile test 12772 4 (by kernel_check_true)

private theorem tile12776 : Holds test 12776 12780 :=
  @tile test 12776 4 (by kernel_check_true)

private theorem tile12780 : Holds test 12780 12784 :=
  @tile test 12780 4 (by kernel_check_true)

private theorem tile12784 : Holds test 12784 12788 :=
  @tile test 12784 4 (by kernel_check_true)

private theorem tile12788 : Holds test 12788 12792 :=
  @tile test 12788 4 (by kernel_check_true)

private theorem tile12792 : Holds test 12792 12796 :=
  @tile test 12792 4 (by kernel_check_true)

private theorem tile12796 : Holds test 12796 12800 :=
  @tile test 12796 4 (by kernel_check_true)

theorem rows12544 : Holds test 12544 12800 :=
  (join (join (join (join (join (join tile12544 tile12548) (join tile12552 tile12556)) (join (join tile12560 tile12564) (join tile12568 tile12572))) (join (join (join tile12576 tile12580) (join tile12584 tile12588)) (join (join tile12592 tile12596) (join tile12600 tile12604)))) (join (join (join (join tile12608 tile12612) (join tile12616 tile12620)) (join (join tile12624 tile12628) (join tile12632 tile12636))) (join (join (join tile12640 tile12644) (join tile12648 tile12652)) (join (join tile12656 tile12660) (join tile12664 tile12668))))) (join (join (join (join (join tile12672 tile12676) (join tile12680 tile12684)) (join (join tile12688 tile12692) (join tile12696 tile12700))) (join (join (join tile12704 tile12708) (join tile12712 tile12716)) (join (join tile12720 tile12724) (join tile12728 tile12732)))) (join (join (join (join tile12736 tile12740) (join tile12744 tile12748)) (join (join tile12752 tile12756) (join tile12760 tile12764))) (join (join (join tile12768 tile12772) (join tile12776 tile12780)) (join (join tile12784 tile12788) (join tile12792 tile12796))))))

end Levine.RankThreeLowModel
