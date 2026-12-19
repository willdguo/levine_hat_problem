import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile33536 : Holds test 33536 33540 :=
  @tile test 33536 4 (by kernel_check_true)

private theorem tile33540 : Holds test 33540 33544 :=
  @tile test 33540 4 (by kernel_check_true)

private theorem tile33544 : Holds test 33544 33548 :=
  @tile test 33544 4 (by kernel_check_true)

private theorem tile33548 : Holds test 33548 33552 :=
  @tile test 33548 4 (by kernel_check_true)

private theorem tile33552 : Holds test 33552 33556 :=
  @tile test 33552 4 (by kernel_check_true)

private theorem tile33556 : Holds test 33556 33560 :=
  @tile test 33556 4 (by kernel_check_true)

private theorem tile33560 : Holds test 33560 33564 :=
  @tile test 33560 4 (by kernel_check_true)

private theorem tile33564 : Holds test 33564 33568 :=
  @tile test 33564 4 (by kernel_check_true)

private theorem tile33568 : Holds test 33568 33572 :=
  @tile test 33568 4 (by kernel_check_true)

private theorem tile33572 : Holds test 33572 33576 :=
  @tile test 33572 4 (by kernel_check_true)

private theorem tile33576 : Holds test 33576 33580 :=
  @tile test 33576 4 (by kernel_check_true)

private theorem tile33580 : Holds test 33580 33584 :=
  @tile test 33580 4 (by kernel_check_true)

private theorem tile33584 : Holds test 33584 33588 :=
  @tile test 33584 4 (by kernel_check_true)

private theorem tile33588 : Holds test 33588 33592 :=
  @tile test 33588 4 (by kernel_check_true)

private theorem tile33592 : Holds test 33592 33596 :=
  @tile test 33592 4 (by kernel_check_true)

private theorem tile33596 : Holds test 33596 33600 :=
  @tile test 33596 4 (by kernel_check_true)

private theorem tile33600 : Holds test 33600 33604 :=
  @tile test 33600 4 (by kernel_check_true)

private theorem tile33604 : Holds test 33604 33608 :=
  @tile test 33604 4 (by kernel_check_true)

private theorem tile33608 : Holds test 33608 33612 :=
  @tile test 33608 4 (by kernel_check_true)

private theorem tile33612 : Holds test 33612 33616 :=
  @tile test 33612 4 (by kernel_check_true)

private theorem tile33616 : Holds test 33616 33620 :=
  @tile test 33616 4 (by kernel_check_true)

private theorem tile33620 : Holds test 33620 33624 :=
  @tile test 33620 4 (by kernel_check_true)

private theorem tile33624 : Holds test 33624 33628 :=
  @tile test 33624 4 (by kernel_check_true)

private theorem tile33628 : Holds test 33628 33632 :=
  @tile test 33628 4 (by kernel_check_true)

private theorem tile33632 : Holds test 33632 33636 :=
  @tile test 33632 4 (by kernel_check_true)

private theorem tile33636 : Holds test 33636 33640 :=
  @tile test 33636 4 (by kernel_check_true)

private theorem tile33640 : Holds test 33640 33644 :=
  @tile test 33640 4 (by kernel_check_true)

private theorem tile33644 : Holds test 33644 33648 :=
  @tile test 33644 4 (by kernel_check_true)

private theorem tile33648 : Holds test 33648 33652 :=
  @tile test 33648 4 (by kernel_check_true)

private theorem tile33652 : Holds test 33652 33656 :=
  @tile test 33652 4 (by kernel_check_true)

private theorem tile33656 : Holds test 33656 33660 :=
  @tile test 33656 4 (by kernel_check_true)

private theorem tile33660 : Holds test 33660 33664 :=
  @tile test 33660 4 (by kernel_check_true)

private theorem tile33664 : Holds test 33664 33668 :=
  @tile test 33664 4 (by kernel_check_true)

private theorem tile33668 : Holds test 33668 33672 :=
  @tile test 33668 4 (by kernel_check_true)

private theorem tile33672 : Holds test 33672 33676 :=
  @tile test 33672 4 (by kernel_check_true)

private theorem tile33676 : Holds test 33676 33680 :=
  @tile test 33676 4 (by kernel_check_true)

private theorem tile33680 : Holds test 33680 33684 :=
  @tile test 33680 4 (by kernel_check_true)

private theorem tile33684 : Holds test 33684 33688 :=
  @tile test 33684 4 (by kernel_check_true)

private theorem tile33688 : Holds test 33688 33692 :=
  @tile test 33688 4 (by kernel_check_true)

private theorem tile33692 : Holds test 33692 33696 :=
  @tile test 33692 4 (by kernel_check_true)

private theorem tile33696 : Holds test 33696 33700 :=
  @tile test 33696 4 (by kernel_check_true)

private theorem tile33700 : Holds test 33700 33704 :=
  @tile test 33700 4 (by kernel_check_true)

private theorem tile33704 : Holds test 33704 33708 :=
  @tile test 33704 4 (by kernel_check_true)

private theorem tile33708 : Holds test 33708 33712 :=
  @tile test 33708 4 (by kernel_check_true)

private theorem tile33712 : Holds test 33712 33716 :=
  @tile test 33712 4 (by kernel_check_true)

private theorem tile33716 : Holds test 33716 33720 :=
  @tile test 33716 4 (by kernel_check_true)

private theorem tile33720 : Holds test 33720 33724 :=
  @tile test 33720 4 (by kernel_check_true)

private theorem tile33724 : Holds test 33724 33728 :=
  @tile test 33724 4 (by kernel_check_true)

private theorem tile33728 : Holds test 33728 33732 :=
  @tile test 33728 4 (by kernel_check_true)

private theorem tile33732 : Holds test 33732 33736 :=
  @tile test 33732 4 (by kernel_check_true)

private theorem tile33736 : Holds test 33736 33740 :=
  @tile test 33736 4 (by kernel_check_true)

private theorem tile33740 : Holds test 33740 33744 :=
  @tile test 33740 4 (by kernel_check_true)

private theorem tile33744 : Holds test 33744 33748 :=
  @tile test 33744 4 (by kernel_check_true)

private theorem tile33748 : Holds test 33748 33752 :=
  @tile test 33748 4 (by kernel_check_true)

private theorem tile33752 : Holds test 33752 33756 :=
  @tile test 33752 4 (by kernel_check_true)

private theorem tile33756 : Holds test 33756 33760 :=
  @tile test 33756 4 (by kernel_check_true)

private theorem tile33760 : Holds test 33760 33764 :=
  @tile test 33760 4 (by kernel_check_true)

private theorem tile33764 : Holds test 33764 33768 :=
  @tile test 33764 4 (by kernel_check_true)

private theorem tile33768 : Holds test 33768 33772 :=
  @tile test 33768 4 (by kernel_check_true)

private theorem tile33772 : Holds test 33772 33776 :=
  @tile test 33772 4 (by kernel_check_true)

private theorem tile33776 : Holds test 33776 33780 :=
  @tile test 33776 4 (by kernel_check_true)

private theorem tile33780 : Holds test 33780 33784 :=
  @tile test 33780 4 (by kernel_check_true)

private theorem tile33784 : Holds test 33784 33788 :=
  @tile test 33784 4 (by kernel_check_true)

private theorem tile33788 : Holds test 33788 33792 :=
  @tile test 33788 4 (by kernel_check_true)

theorem rows33536 : Holds test 33536 33792 :=
  (join (join (join (join (join (join tile33536 tile33540) (join tile33544 tile33548)) (join (join tile33552 tile33556) (join tile33560 tile33564))) (join (join (join tile33568 tile33572) (join tile33576 tile33580)) (join (join tile33584 tile33588) (join tile33592 tile33596)))) (join (join (join (join tile33600 tile33604) (join tile33608 tile33612)) (join (join tile33616 tile33620) (join tile33624 tile33628))) (join (join (join tile33632 tile33636) (join tile33640 tile33644)) (join (join tile33648 tile33652) (join tile33656 tile33660))))) (join (join (join (join (join tile33664 tile33668) (join tile33672 tile33676)) (join (join tile33680 tile33684) (join tile33688 tile33692))) (join (join (join tile33696 tile33700) (join tile33704 tile33708)) (join (join tile33712 tile33716) (join tile33720 tile33724)))) (join (join (join (join tile33728 tile33732) (join tile33736 tile33740)) (join (join tile33744 tile33748) (join tile33752 tile33756))) (join (join (join tile33760 tile33764) (join tile33768 tile33772)) (join (join tile33776 tile33780) (join tile33784 tile33788))))))

end Levine.RankThreeLowModel
