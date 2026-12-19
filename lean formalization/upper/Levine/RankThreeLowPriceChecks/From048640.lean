import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile48640 : Holds test 48640 48644 :=
  @tile test 48640 4 (by kernel_check_true)

private theorem tile48644 : Holds test 48644 48648 :=
  @tile test 48644 4 (by kernel_check_true)

private theorem tile48648 : Holds test 48648 48652 :=
  @tile test 48648 4 (by kernel_check_true)

private theorem tile48652 : Holds test 48652 48656 :=
  @tile test 48652 4 (by kernel_check_true)

private theorem tile48656 : Holds test 48656 48660 :=
  @tile test 48656 4 (by kernel_check_true)

private theorem tile48660 : Holds test 48660 48664 :=
  @tile test 48660 4 (by kernel_check_true)

private theorem tile48664 : Holds test 48664 48668 :=
  @tile test 48664 4 (by kernel_check_true)

private theorem tile48668 : Holds test 48668 48672 :=
  @tile test 48668 4 (by kernel_check_true)

private theorem tile48672 : Holds test 48672 48676 :=
  @tile test 48672 4 (by kernel_check_true)

private theorem tile48676 : Holds test 48676 48680 :=
  @tile test 48676 4 (by kernel_check_true)

private theorem tile48680 : Holds test 48680 48684 :=
  @tile test 48680 4 (by kernel_check_true)

private theorem tile48684 : Holds test 48684 48688 :=
  @tile test 48684 4 (by kernel_check_true)

private theorem tile48688 : Holds test 48688 48692 :=
  @tile test 48688 4 (by kernel_check_true)

private theorem tile48692 : Holds test 48692 48696 :=
  @tile test 48692 4 (by kernel_check_true)

private theorem tile48696 : Holds test 48696 48700 :=
  @tile test 48696 4 (by kernel_check_true)

private theorem tile48700 : Holds test 48700 48704 :=
  @tile test 48700 4 (by kernel_check_true)

private theorem tile48704 : Holds test 48704 48708 :=
  @tile test 48704 4 (by kernel_check_true)

private theorem tile48708 : Holds test 48708 48712 :=
  @tile test 48708 4 (by kernel_check_true)

private theorem tile48712 : Holds test 48712 48716 :=
  @tile test 48712 4 (by kernel_check_true)

private theorem tile48716 : Holds test 48716 48720 :=
  @tile test 48716 4 (by kernel_check_true)

private theorem tile48720 : Holds test 48720 48724 :=
  @tile test 48720 4 (by kernel_check_true)

private theorem tile48724 : Holds test 48724 48728 :=
  @tile test 48724 4 (by kernel_check_true)

private theorem tile48728 : Holds test 48728 48732 :=
  @tile test 48728 4 (by kernel_check_true)

private theorem tile48732 : Holds test 48732 48736 :=
  @tile test 48732 4 (by kernel_check_true)

private theorem tile48736 : Holds test 48736 48740 :=
  @tile test 48736 4 (by kernel_check_true)

private theorem tile48740 : Holds test 48740 48744 :=
  @tile test 48740 4 (by kernel_check_true)

private theorem tile48744 : Holds test 48744 48748 :=
  @tile test 48744 4 (by kernel_check_true)

private theorem tile48748 : Holds test 48748 48752 :=
  @tile test 48748 4 (by kernel_check_true)

private theorem tile48752 : Holds test 48752 48756 :=
  @tile test 48752 4 (by kernel_check_true)

private theorem tile48756 : Holds test 48756 48760 :=
  @tile test 48756 4 (by kernel_check_true)

private theorem tile48760 : Holds test 48760 48764 :=
  @tile test 48760 4 (by kernel_check_true)

private theorem tile48764 : Holds test 48764 48768 :=
  @tile test 48764 4 (by kernel_check_true)

private theorem tile48768 : Holds test 48768 48772 :=
  @tile test 48768 4 (by kernel_check_true)

private theorem tile48772 : Holds test 48772 48776 :=
  @tile test 48772 4 (by kernel_check_true)

private theorem tile48776 : Holds test 48776 48780 :=
  @tile test 48776 4 (by kernel_check_true)

private theorem tile48780 : Holds test 48780 48784 :=
  @tile test 48780 4 (by kernel_check_true)

private theorem tile48784 : Holds test 48784 48788 :=
  @tile test 48784 4 (by kernel_check_true)

private theorem tile48788 : Holds test 48788 48792 :=
  @tile test 48788 4 (by kernel_check_true)

private theorem tile48792 : Holds test 48792 48796 :=
  @tile test 48792 4 (by kernel_check_true)

private theorem tile48796 : Holds test 48796 48800 :=
  @tile test 48796 4 (by kernel_check_true)

private theorem tile48800 : Holds test 48800 48804 :=
  @tile test 48800 4 (by kernel_check_true)

private theorem tile48804 : Holds test 48804 48808 :=
  @tile test 48804 4 (by kernel_check_true)

private theorem tile48808 : Holds test 48808 48812 :=
  @tile test 48808 4 (by kernel_check_true)

private theorem tile48812 : Holds test 48812 48816 :=
  @tile test 48812 4 (by kernel_check_true)

private theorem tile48816 : Holds test 48816 48820 :=
  @tile test 48816 4 (by kernel_check_true)

private theorem tile48820 : Holds test 48820 48824 :=
  @tile test 48820 4 (by kernel_check_true)

private theorem tile48824 : Holds test 48824 48828 :=
  @tile test 48824 4 (by kernel_check_true)

private theorem tile48828 : Holds test 48828 48832 :=
  @tile test 48828 4 (by kernel_check_true)

private theorem tile48832 : Holds test 48832 48836 :=
  @tile test 48832 4 (by kernel_check_true)

private theorem tile48836 : Holds test 48836 48840 :=
  @tile test 48836 4 (by kernel_check_true)

private theorem tile48840 : Holds test 48840 48844 :=
  @tile test 48840 4 (by kernel_check_true)

private theorem tile48844 : Holds test 48844 48848 :=
  @tile test 48844 4 (by kernel_check_true)

private theorem tile48848 : Holds test 48848 48852 :=
  @tile test 48848 4 (by kernel_check_true)

private theorem tile48852 : Holds test 48852 48856 :=
  @tile test 48852 4 (by kernel_check_true)

private theorem tile48856 : Holds test 48856 48860 :=
  @tile test 48856 4 (by kernel_check_true)

private theorem tile48860 : Holds test 48860 48864 :=
  @tile test 48860 4 (by kernel_check_true)

private theorem tile48864 : Holds test 48864 48868 :=
  @tile test 48864 4 (by kernel_check_true)

private theorem tile48868 : Holds test 48868 48872 :=
  @tile test 48868 4 (by kernel_check_true)

private theorem tile48872 : Holds test 48872 48876 :=
  @tile test 48872 4 (by kernel_check_true)

private theorem tile48876 : Holds test 48876 48880 :=
  @tile test 48876 4 (by kernel_check_true)

private theorem tile48880 : Holds test 48880 48884 :=
  @tile test 48880 4 (by kernel_check_true)

private theorem tile48884 : Holds test 48884 48888 :=
  @tile test 48884 4 (by kernel_check_true)

private theorem tile48888 : Holds test 48888 48892 :=
  @tile test 48888 4 (by kernel_check_true)

private theorem tile48892 : Holds test 48892 48896 :=
  @tile test 48892 4 (by kernel_check_true)

theorem rows48640 : Holds test 48640 48896 :=
  (join (join (join (join (join (join tile48640 tile48644) (join tile48648 tile48652)) (join (join tile48656 tile48660) (join tile48664 tile48668))) (join (join (join tile48672 tile48676) (join tile48680 tile48684)) (join (join tile48688 tile48692) (join tile48696 tile48700)))) (join (join (join (join tile48704 tile48708) (join tile48712 tile48716)) (join (join tile48720 tile48724) (join tile48728 tile48732))) (join (join (join tile48736 tile48740) (join tile48744 tile48748)) (join (join tile48752 tile48756) (join tile48760 tile48764))))) (join (join (join (join (join tile48768 tile48772) (join tile48776 tile48780)) (join (join tile48784 tile48788) (join tile48792 tile48796))) (join (join (join tile48800 tile48804) (join tile48808 tile48812)) (join (join tile48816 tile48820) (join tile48824 tile48828)))) (join (join (join (join tile48832 tile48836) (join tile48840 tile48844)) (join (join tile48848 tile48852) (join tile48856 tile48860))) (join (join (join tile48864 tile48868) (join tile48872 tile48876)) (join (join tile48880 tile48884) (join tile48888 tile48892))))))

end Levine.RankThreeLowModel
