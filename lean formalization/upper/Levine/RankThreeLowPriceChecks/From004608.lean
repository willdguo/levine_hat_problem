import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile4608 : Holds test 4608 4612 :=
  @tile test 4608 4 (by kernel_check_true)

private theorem tile4612 : Holds test 4612 4616 :=
  @tile test 4612 4 (by kernel_check_true)

private theorem tile4616 : Holds test 4616 4620 :=
  @tile test 4616 4 (by kernel_check_true)

private theorem tile4620 : Holds test 4620 4624 :=
  @tile test 4620 4 (by kernel_check_true)

private theorem tile4624 : Holds test 4624 4628 :=
  @tile test 4624 4 (by kernel_check_true)

private theorem tile4628 : Holds test 4628 4632 :=
  @tile test 4628 4 (by kernel_check_true)

private theorem tile4632 : Holds test 4632 4636 :=
  @tile test 4632 4 (by kernel_check_true)

private theorem tile4636 : Holds test 4636 4640 :=
  @tile test 4636 4 (by kernel_check_true)

private theorem tile4640 : Holds test 4640 4644 :=
  @tile test 4640 4 (by kernel_check_true)

private theorem tile4644 : Holds test 4644 4648 :=
  @tile test 4644 4 (by kernel_check_true)

private theorem tile4648 : Holds test 4648 4652 :=
  @tile test 4648 4 (by kernel_check_true)

private theorem tile4652 : Holds test 4652 4656 :=
  @tile test 4652 4 (by kernel_check_true)

private theorem tile4656 : Holds test 4656 4660 :=
  @tile test 4656 4 (by kernel_check_true)

private theorem tile4660 : Holds test 4660 4664 :=
  @tile test 4660 4 (by kernel_check_true)

private theorem tile4664 : Holds test 4664 4668 :=
  @tile test 4664 4 (by kernel_check_true)

private theorem tile4668 : Holds test 4668 4672 :=
  @tile test 4668 4 (by kernel_check_true)

private theorem tile4672 : Holds test 4672 4676 :=
  @tile test 4672 4 (by kernel_check_true)

private theorem tile4676 : Holds test 4676 4680 :=
  @tile test 4676 4 (by kernel_check_true)

private theorem tile4680 : Holds test 4680 4684 :=
  @tile test 4680 4 (by kernel_check_true)

private theorem tile4684 : Holds test 4684 4688 :=
  @tile test 4684 4 (by kernel_check_true)

private theorem tile4688 : Holds test 4688 4692 :=
  @tile test 4688 4 (by kernel_check_true)

private theorem tile4692 : Holds test 4692 4696 :=
  @tile test 4692 4 (by kernel_check_true)

private theorem tile4696 : Holds test 4696 4700 :=
  @tile test 4696 4 (by kernel_check_true)

private theorem tile4700 : Holds test 4700 4704 :=
  @tile test 4700 4 (by kernel_check_true)

private theorem tile4704 : Holds test 4704 4708 :=
  @tile test 4704 4 (by kernel_check_true)

private theorem tile4708 : Holds test 4708 4712 :=
  @tile test 4708 4 (by kernel_check_true)

private theorem tile4712 : Holds test 4712 4716 :=
  @tile test 4712 4 (by kernel_check_true)

private theorem tile4716 : Holds test 4716 4720 :=
  @tile test 4716 4 (by kernel_check_true)

private theorem tile4720 : Holds test 4720 4724 :=
  @tile test 4720 4 (by kernel_check_true)

private theorem tile4724 : Holds test 4724 4728 :=
  @tile test 4724 4 (by kernel_check_true)

private theorem tile4728 : Holds test 4728 4732 :=
  @tile test 4728 4 (by kernel_check_true)

private theorem tile4732 : Holds test 4732 4736 :=
  @tile test 4732 4 (by kernel_check_true)

private theorem tile4736 : Holds test 4736 4740 :=
  @tile test 4736 4 (by kernel_check_true)

private theorem tile4740 : Holds test 4740 4744 :=
  @tile test 4740 4 (by kernel_check_true)

private theorem tile4744 : Holds test 4744 4748 :=
  @tile test 4744 4 (by kernel_check_true)

private theorem tile4748 : Holds test 4748 4752 :=
  @tile test 4748 4 (by kernel_check_true)

private theorem tile4752 : Holds test 4752 4756 :=
  @tile test 4752 4 (by kernel_check_true)

private theorem tile4756 : Holds test 4756 4760 :=
  @tile test 4756 4 (by kernel_check_true)

private theorem tile4760 : Holds test 4760 4764 :=
  @tile test 4760 4 (by kernel_check_true)

private theorem tile4764 : Holds test 4764 4768 :=
  @tile test 4764 4 (by kernel_check_true)

private theorem tile4768 : Holds test 4768 4772 :=
  @tile test 4768 4 (by kernel_check_true)

private theorem tile4772 : Holds test 4772 4776 :=
  @tile test 4772 4 (by kernel_check_true)

private theorem tile4776 : Holds test 4776 4780 :=
  @tile test 4776 4 (by kernel_check_true)

private theorem tile4780 : Holds test 4780 4784 :=
  @tile test 4780 4 (by kernel_check_true)

private theorem tile4784 : Holds test 4784 4788 :=
  @tile test 4784 4 (by kernel_check_true)

private theorem tile4788 : Holds test 4788 4792 :=
  @tile test 4788 4 (by kernel_check_true)

private theorem tile4792 : Holds test 4792 4796 :=
  @tile test 4792 4 (by kernel_check_true)

private theorem tile4796 : Holds test 4796 4800 :=
  @tile test 4796 4 (by kernel_check_true)

private theorem tile4800 : Holds test 4800 4804 :=
  @tile test 4800 4 (by kernel_check_true)

private theorem tile4804 : Holds test 4804 4808 :=
  @tile test 4804 4 (by kernel_check_true)

private theorem tile4808 : Holds test 4808 4812 :=
  @tile test 4808 4 (by kernel_check_true)

private theorem tile4812 : Holds test 4812 4816 :=
  @tile test 4812 4 (by kernel_check_true)

private theorem tile4816 : Holds test 4816 4820 :=
  @tile test 4816 4 (by kernel_check_true)

private theorem tile4820 : Holds test 4820 4824 :=
  @tile test 4820 4 (by kernel_check_true)

private theorem tile4824 : Holds test 4824 4828 :=
  @tile test 4824 4 (by kernel_check_true)

private theorem tile4828 : Holds test 4828 4832 :=
  @tile test 4828 4 (by kernel_check_true)

private theorem tile4832 : Holds test 4832 4836 :=
  @tile test 4832 4 (by kernel_check_true)

private theorem tile4836 : Holds test 4836 4840 :=
  @tile test 4836 4 (by kernel_check_true)

private theorem tile4840 : Holds test 4840 4844 :=
  @tile test 4840 4 (by kernel_check_true)

private theorem tile4844 : Holds test 4844 4848 :=
  @tile test 4844 4 (by kernel_check_true)

private theorem tile4848 : Holds test 4848 4852 :=
  @tile test 4848 4 (by kernel_check_true)

private theorem tile4852 : Holds test 4852 4856 :=
  @tile test 4852 4 (by kernel_check_true)

private theorem tile4856 : Holds test 4856 4860 :=
  @tile test 4856 4 (by kernel_check_true)

private theorem tile4860 : Holds test 4860 4864 :=
  @tile test 4860 4 (by kernel_check_true)

theorem rows4608 : Holds test 4608 4864 :=
  (join (join (join (join (join (join tile4608 tile4612) (join tile4616 tile4620)) (join (join tile4624 tile4628) (join tile4632 tile4636))) (join (join (join tile4640 tile4644) (join tile4648 tile4652)) (join (join tile4656 tile4660) (join tile4664 tile4668)))) (join (join (join (join tile4672 tile4676) (join tile4680 tile4684)) (join (join tile4688 tile4692) (join tile4696 tile4700))) (join (join (join tile4704 tile4708) (join tile4712 tile4716)) (join (join tile4720 tile4724) (join tile4728 tile4732))))) (join (join (join (join (join tile4736 tile4740) (join tile4744 tile4748)) (join (join tile4752 tile4756) (join tile4760 tile4764))) (join (join (join tile4768 tile4772) (join tile4776 tile4780)) (join (join tile4784 tile4788) (join tile4792 tile4796)))) (join (join (join (join tile4800 tile4804) (join tile4808 tile4812)) (join (join tile4816 tile4820) (join tile4824 tile4828))) (join (join (join tile4832 tile4836) (join tile4840 tile4844)) (join (join tile4848 tile4852) (join tile4856 tile4860))))))

end Levine.RankThreeLowModel
