import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile27648 : Holds test 27648 27652 :=
  @tile test 27648 4 (by kernel_check_true)

private theorem tile27652 : Holds test 27652 27656 :=
  @tile test 27652 4 (by kernel_check_true)

private theorem tile27656 : Holds test 27656 27660 :=
  @tile test 27656 4 (by kernel_check_true)

private theorem tile27660 : Holds test 27660 27664 :=
  @tile test 27660 4 (by kernel_check_true)

private theorem tile27664 : Holds test 27664 27668 :=
  @tile test 27664 4 (by kernel_check_true)

private theorem tile27668 : Holds test 27668 27672 :=
  @tile test 27668 4 (by kernel_check_true)

private theorem tile27672 : Holds test 27672 27676 :=
  @tile test 27672 4 (by kernel_check_true)

private theorem tile27676 : Holds test 27676 27680 :=
  @tile test 27676 4 (by kernel_check_true)

private theorem tile27680 : Holds test 27680 27684 :=
  @tile test 27680 4 (by kernel_check_true)

private theorem tile27684 : Holds test 27684 27688 :=
  @tile test 27684 4 (by kernel_check_true)

private theorem tile27688 : Holds test 27688 27692 :=
  @tile test 27688 4 (by kernel_check_true)

private theorem tile27692 : Holds test 27692 27696 :=
  @tile test 27692 4 (by kernel_check_true)

private theorem tile27696 : Holds test 27696 27700 :=
  @tile test 27696 4 (by kernel_check_true)

private theorem tile27700 : Holds test 27700 27704 :=
  @tile test 27700 4 (by kernel_check_true)

private theorem tile27704 : Holds test 27704 27708 :=
  @tile test 27704 4 (by kernel_check_true)

private theorem tile27708 : Holds test 27708 27712 :=
  @tile test 27708 4 (by kernel_check_true)

private theorem tile27712 : Holds test 27712 27716 :=
  @tile test 27712 4 (by kernel_check_true)

private theorem tile27716 : Holds test 27716 27720 :=
  @tile test 27716 4 (by kernel_check_true)

private theorem tile27720 : Holds test 27720 27724 :=
  @tile test 27720 4 (by kernel_check_true)

private theorem tile27724 : Holds test 27724 27728 :=
  @tile test 27724 4 (by kernel_check_true)

private theorem tile27728 : Holds test 27728 27732 :=
  @tile test 27728 4 (by kernel_check_true)

private theorem tile27732 : Holds test 27732 27736 :=
  @tile test 27732 4 (by kernel_check_true)

private theorem tile27736 : Holds test 27736 27740 :=
  @tile test 27736 4 (by kernel_check_true)

private theorem tile27740 : Holds test 27740 27744 :=
  @tile test 27740 4 (by kernel_check_true)

private theorem tile27744 : Holds test 27744 27748 :=
  @tile test 27744 4 (by kernel_check_true)

private theorem tile27748 : Holds test 27748 27752 :=
  @tile test 27748 4 (by kernel_check_true)

private theorem tile27752 : Holds test 27752 27756 :=
  @tile test 27752 4 (by kernel_check_true)

private theorem tile27756 : Holds test 27756 27760 :=
  @tile test 27756 4 (by kernel_check_true)

private theorem tile27760 : Holds test 27760 27764 :=
  @tile test 27760 4 (by kernel_check_true)

private theorem tile27764 : Holds test 27764 27768 :=
  @tile test 27764 4 (by kernel_check_true)

private theorem tile27768 : Holds test 27768 27772 :=
  @tile test 27768 4 (by kernel_check_true)

private theorem tile27772 : Holds test 27772 27776 :=
  @tile test 27772 4 (by kernel_check_true)

private theorem tile27776 : Holds test 27776 27780 :=
  @tile test 27776 4 (by kernel_check_true)

private theorem tile27780 : Holds test 27780 27784 :=
  @tile test 27780 4 (by kernel_check_true)

private theorem tile27784 : Holds test 27784 27788 :=
  @tile test 27784 4 (by kernel_check_true)

private theorem tile27788 : Holds test 27788 27792 :=
  @tile test 27788 4 (by kernel_check_true)

private theorem tile27792 : Holds test 27792 27796 :=
  @tile test 27792 4 (by kernel_check_true)

private theorem tile27796 : Holds test 27796 27800 :=
  @tile test 27796 4 (by kernel_check_true)

private theorem tile27800 : Holds test 27800 27804 :=
  @tile test 27800 4 (by kernel_check_true)

private theorem tile27804 : Holds test 27804 27808 :=
  @tile test 27804 4 (by kernel_check_true)

private theorem tile27808 : Holds test 27808 27812 :=
  @tile test 27808 4 (by kernel_check_true)

private theorem tile27812 : Holds test 27812 27816 :=
  @tile test 27812 4 (by kernel_check_true)

private theorem tile27816 : Holds test 27816 27820 :=
  @tile test 27816 4 (by kernel_check_true)

private theorem tile27820 : Holds test 27820 27824 :=
  @tile test 27820 4 (by kernel_check_true)

private theorem tile27824 : Holds test 27824 27828 :=
  @tile test 27824 4 (by kernel_check_true)

private theorem tile27828 : Holds test 27828 27832 :=
  @tile test 27828 4 (by kernel_check_true)

private theorem tile27832 : Holds test 27832 27836 :=
  @tile test 27832 4 (by kernel_check_true)

private theorem tile27836 : Holds test 27836 27840 :=
  @tile test 27836 4 (by kernel_check_true)

private theorem tile27840 : Holds test 27840 27844 :=
  @tile test 27840 4 (by kernel_check_true)

private theorem tile27844 : Holds test 27844 27848 :=
  @tile test 27844 4 (by kernel_check_true)

private theorem tile27848 : Holds test 27848 27852 :=
  @tile test 27848 4 (by kernel_check_true)

private theorem tile27852 : Holds test 27852 27856 :=
  @tile test 27852 4 (by kernel_check_true)

private theorem tile27856 : Holds test 27856 27860 :=
  @tile test 27856 4 (by kernel_check_true)

private theorem tile27860 : Holds test 27860 27864 :=
  @tile test 27860 4 (by kernel_check_true)

private theorem tile27864 : Holds test 27864 27868 :=
  @tile test 27864 4 (by kernel_check_true)

private theorem tile27868 : Holds test 27868 27872 :=
  @tile test 27868 4 (by kernel_check_true)

private theorem tile27872 : Holds test 27872 27876 :=
  @tile test 27872 4 (by kernel_check_true)

private theorem tile27876 : Holds test 27876 27880 :=
  @tile test 27876 4 (by kernel_check_true)

private theorem tile27880 : Holds test 27880 27884 :=
  @tile test 27880 4 (by kernel_check_true)

private theorem tile27884 : Holds test 27884 27888 :=
  @tile test 27884 4 (by kernel_check_true)

private theorem tile27888 : Holds test 27888 27892 :=
  @tile test 27888 4 (by kernel_check_true)

private theorem tile27892 : Holds test 27892 27896 :=
  @tile test 27892 4 (by kernel_check_true)

private theorem tile27896 : Holds test 27896 27900 :=
  @tile test 27896 4 (by kernel_check_true)

private theorem tile27900 : Holds test 27900 27904 :=
  @tile test 27900 4 (by kernel_check_true)

theorem rows27648 : Holds test 27648 27904 :=
  (join (join (join (join (join (join tile27648 tile27652) (join tile27656 tile27660)) (join (join tile27664 tile27668) (join tile27672 tile27676))) (join (join (join tile27680 tile27684) (join tile27688 tile27692)) (join (join tile27696 tile27700) (join tile27704 tile27708)))) (join (join (join (join tile27712 tile27716) (join tile27720 tile27724)) (join (join tile27728 tile27732) (join tile27736 tile27740))) (join (join (join tile27744 tile27748) (join tile27752 tile27756)) (join (join tile27760 tile27764) (join tile27768 tile27772))))) (join (join (join (join (join tile27776 tile27780) (join tile27784 tile27788)) (join (join tile27792 tile27796) (join tile27800 tile27804))) (join (join (join tile27808 tile27812) (join tile27816 tile27820)) (join (join tile27824 tile27828) (join tile27832 tile27836)))) (join (join (join (join tile27840 tile27844) (join tile27848 tile27852)) (join (join tile27856 tile27860) (join tile27864 tile27868))) (join (join (join tile27872 tile27876) (join tile27880 tile27884)) (join (join tile27888 tile27892) (join tile27896 tile27900))))))

end Levine.RankThreeLowModel
