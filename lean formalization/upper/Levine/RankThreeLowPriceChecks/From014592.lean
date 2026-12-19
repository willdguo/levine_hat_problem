import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile14592 : Holds test 14592 14596 :=
  @tile test 14592 4 (by kernel_check_true)

private theorem tile14596 : Holds test 14596 14600 :=
  @tile test 14596 4 (by kernel_check_true)

private theorem tile14600 : Holds test 14600 14604 :=
  @tile test 14600 4 (by kernel_check_true)

private theorem tile14604 : Holds test 14604 14608 :=
  @tile test 14604 4 (by kernel_check_true)

private theorem tile14608 : Holds test 14608 14612 :=
  @tile test 14608 4 (by kernel_check_true)

private theorem tile14612 : Holds test 14612 14616 :=
  @tile test 14612 4 (by kernel_check_true)

private theorem tile14616 : Holds test 14616 14620 :=
  @tile test 14616 4 (by kernel_check_true)

private theorem tile14620 : Holds test 14620 14624 :=
  @tile test 14620 4 (by kernel_check_true)

private theorem tile14624 : Holds test 14624 14628 :=
  @tile test 14624 4 (by kernel_check_true)

private theorem tile14628 : Holds test 14628 14632 :=
  @tile test 14628 4 (by kernel_check_true)

private theorem tile14632 : Holds test 14632 14636 :=
  @tile test 14632 4 (by kernel_check_true)

private theorem tile14636 : Holds test 14636 14640 :=
  @tile test 14636 4 (by kernel_check_true)

private theorem tile14640 : Holds test 14640 14644 :=
  @tile test 14640 4 (by kernel_check_true)

private theorem tile14644 : Holds test 14644 14648 :=
  @tile test 14644 4 (by kernel_check_true)

private theorem tile14648 : Holds test 14648 14652 :=
  @tile test 14648 4 (by kernel_check_true)

private theorem tile14652 : Holds test 14652 14656 :=
  @tile test 14652 4 (by kernel_check_true)

private theorem tile14656 : Holds test 14656 14660 :=
  @tile test 14656 4 (by kernel_check_true)

private theorem tile14660 : Holds test 14660 14664 :=
  @tile test 14660 4 (by kernel_check_true)

private theorem tile14664 : Holds test 14664 14668 :=
  @tile test 14664 4 (by kernel_check_true)

private theorem tile14668 : Holds test 14668 14672 :=
  @tile test 14668 4 (by kernel_check_true)

private theorem tile14672 : Holds test 14672 14676 :=
  @tile test 14672 4 (by kernel_check_true)

private theorem tile14676 : Holds test 14676 14680 :=
  @tile test 14676 4 (by kernel_check_true)

private theorem tile14680 : Holds test 14680 14684 :=
  @tile test 14680 4 (by kernel_check_true)

private theorem tile14684 : Holds test 14684 14688 :=
  @tile test 14684 4 (by kernel_check_true)

private theorem tile14688 : Holds test 14688 14692 :=
  @tile test 14688 4 (by kernel_check_true)

private theorem tile14692 : Holds test 14692 14696 :=
  @tile test 14692 4 (by kernel_check_true)

private theorem tile14696 : Holds test 14696 14700 :=
  @tile test 14696 4 (by kernel_check_true)

private theorem tile14700 : Holds test 14700 14704 :=
  @tile test 14700 4 (by kernel_check_true)

private theorem tile14704 : Holds test 14704 14708 :=
  @tile test 14704 4 (by kernel_check_true)

private theorem tile14708 : Holds test 14708 14712 :=
  @tile test 14708 4 (by kernel_check_true)

private theorem tile14712 : Holds test 14712 14716 :=
  @tile test 14712 4 (by kernel_check_true)

private theorem tile14716 : Holds test 14716 14720 :=
  @tile test 14716 4 (by kernel_check_true)

private theorem tile14720 : Holds test 14720 14724 :=
  @tile test 14720 4 (by kernel_check_true)

private theorem tile14724 : Holds test 14724 14728 :=
  @tile test 14724 4 (by kernel_check_true)

private theorem tile14728 : Holds test 14728 14732 :=
  @tile test 14728 4 (by kernel_check_true)

private theorem tile14732 : Holds test 14732 14736 :=
  @tile test 14732 4 (by kernel_check_true)

private theorem tile14736 : Holds test 14736 14740 :=
  @tile test 14736 4 (by kernel_check_true)

private theorem tile14740 : Holds test 14740 14744 :=
  @tile test 14740 4 (by kernel_check_true)

private theorem tile14744 : Holds test 14744 14748 :=
  @tile test 14744 4 (by kernel_check_true)

private theorem tile14748 : Holds test 14748 14752 :=
  @tile test 14748 4 (by kernel_check_true)

private theorem tile14752 : Holds test 14752 14756 :=
  @tile test 14752 4 (by kernel_check_true)

private theorem tile14756 : Holds test 14756 14760 :=
  @tile test 14756 4 (by kernel_check_true)

private theorem tile14760 : Holds test 14760 14764 :=
  @tile test 14760 4 (by kernel_check_true)

private theorem tile14764 : Holds test 14764 14768 :=
  @tile test 14764 4 (by kernel_check_true)

private theorem tile14768 : Holds test 14768 14772 :=
  @tile test 14768 4 (by kernel_check_true)

private theorem tile14772 : Holds test 14772 14776 :=
  @tile test 14772 4 (by kernel_check_true)

private theorem tile14776 : Holds test 14776 14780 :=
  @tile test 14776 4 (by kernel_check_true)

private theorem tile14780 : Holds test 14780 14784 :=
  @tile test 14780 4 (by kernel_check_true)

private theorem tile14784 : Holds test 14784 14788 :=
  @tile test 14784 4 (by kernel_check_true)

private theorem tile14788 : Holds test 14788 14792 :=
  @tile test 14788 4 (by kernel_check_true)

private theorem tile14792 : Holds test 14792 14796 :=
  @tile test 14792 4 (by kernel_check_true)

private theorem tile14796 : Holds test 14796 14800 :=
  @tile test 14796 4 (by kernel_check_true)

private theorem tile14800 : Holds test 14800 14804 :=
  @tile test 14800 4 (by kernel_check_true)

private theorem tile14804 : Holds test 14804 14808 :=
  @tile test 14804 4 (by kernel_check_true)

private theorem tile14808 : Holds test 14808 14812 :=
  @tile test 14808 4 (by kernel_check_true)

private theorem tile14812 : Holds test 14812 14816 :=
  @tile test 14812 4 (by kernel_check_true)

private theorem tile14816 : Holds test 14816 14820 :=
  @tile test 14816 4 (by kernel_check_true)

private theorem tile14820 : Holds test 14820 14824 :=
  @tile test 14820 4 (by kernel_check_true)

private theorem tile14824 : Holds test 14824 14828 :=
  @tile test 14824 4 (by kernel_check_true)

private theorem tile14828 : Holds test 14828 14832 :=
  @tile test 14828 4 (by kernel_check_true)

private theorem tile14832 : Holds test 14832 14836 :=
  @tile test 14832 4 (by kernel_check_true)

private theorem tile14836 : Holds test 14836 14840 :=
  @tile test 14836 4 (by kernel_check_true)

private theorem tile14840 : Holds test 14840 14844 :=
  @tile test 14840 4 (by kernel_check_true)

private theorem tile14844 : Holds test 14844 14848 :=
  @tile test 14844 4 (by kernel_check_true)

theorem rows14592 : Holds test 14592 14848 :=
  (join (join (join (join (join (join tile14592 tile14596) (join tile14600 tile14604)) (join (join tile14608 tile14612) (join tile14616 tile14620))) (join (join (join tile14624 tile14628) (join tile14632 tile14636)) (join (join tile14640 tile14644) (join tile14648 tile14652)))) (join (join (join (join tile14656 tile14660) (join tile14664 tile14668)) (join (join tile14672 tile14676) (join tile14680 tile14684))) (join (join (join tile14688 tile14692) (join tile14696 tile14700)) (join (join tile14704 tile14708) (join tile14712 tile14716))))) (join (join (join (join (join tile14720 tile14724) (join tile14728 tile14732)) (join (join tile14736 tile14740) (join tile14744 tile14748))) (join (join (join tile14752 tile14756) (join tile14760 tile14764)) (join (join tile14768 tile14772) (join tile14776 tile14780)))) (join (join (join (join tile14784 tile14788) (join tile14792 tile14796)) (join (join tile14800 tile14804) (join tile14808 tile14812))) (join (join (join tile14816 tile14820) (join tile14824 tile14828)) (join (join tile14832 tile14836) (join tile14840 tile14844))))))

end Levine.RankThreeLowModel
