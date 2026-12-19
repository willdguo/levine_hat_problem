import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile26624 : Holds test 26624 26628 :=
  @tile test 26624 4 (by kernel_check_true)

private theorem tile26628 : Holds test 26628 26632 :=
  @tile test 26628 4 (by kernel_check_true)

private theorem tile26632 : Holds test 26632 26636 :=
  @tile test 26632 4 (by kernel_check_true)

private theorem tile26636 : Holds test 26636 26640 :=
  @tile test 26636 4 (by kernel_check_true)

private theorem tile26640 : Holds test 26640 26644 :=
  @tile test 26640 4 (by kernel_check_true)

private theorem tile26644 : Holds test 26644 26648 :=
  @tile test 26644 4 (by kernel_check_true)

private theorem tile26648 : Holds test 26648 26652 :=
  @tile test 26648 4 (by kernel_check_true)

private theorem tile26652 : Holds test 26652 26656 :=
  @tile test 26652 4 (by kernel_check_true)

private theorem tile26656 : Holds test 26656 26660 :=
  @tile test 26656 4 (by kernel_check_true)

private theorem tile26660 : Holds test 26660 26664 :=
  @tile test 26660 4 (by kernel_check_true)

private theorem tile26664 : Holds test 26664 26668 :=
  @tile test 26664 4 (by kernel_check_true)

private theorem tile26668 : Holds test 26668 26672 :=
  @tile test 26668 4 (by kernel_check_true)

private theorem tile26672 : Holds test 26672 26676 :=
  @tile test 26672 4 (by kernel_check_true)

private theorem tile26676 : Holds test 26676 26680 :=
  @tile test 26676 4 (by kernel_check_true)

private theorem tile26680 : Holds test 26680 26684 :=
  @tile test 26680 4 (by kernel_check_true)

private theorem tile26684 : Holds test 26684 26688 :=
  @tile test 26684 4 (by kernel_check_true)

private theorem tile26688 : Holds test 26688 26692 :=
  @tile test 26688 4 (by kernel_check_true)

private theorem tile26692 : Holds test 26692 26696 :=
  @tile test 26692 4 (by kernel_check_true)

private theorem tile26696 : Holds test 26696 26700 :=
  @tile test 26696 4 (by kernel_check_true)

private theorem tile26700 : Holds test 26700 26704 :=
  @tile test 26700 4 (by kernel_check_true)

private theorem tile26704 : Holds test 26704 26708 :=
  @tile test 26704 4 (by kernel_check_true)

private theorem tile26708 : Holds test 26708 26712 :=
  @tile test 26708 4 (by kernel_check_true)

private theorem tile26712 : Holds test 26712 26716 :=
  @tile test 26712 4 (by kernel_check_true)

private theorem tile26716 : Holds test 26716 26720 :=
  @tile test 26716 4 (by kernel_check_true)

private theorem tile26720 : Holds test 26720 26724 :=
  @tile test 26720 4 (by kernel_check_true)

private theorem tile26724 : Holds test 26724 26728 :=
  @tile test 26724 4 (by kernel_check_true)

private theorem tile26728 : Holds test 26728 26732 :=
  @tile test 26728 4 (by kernel_check_true)

private theorem tile26732 : Holds test 26732 26736 :=
  @tile test 26732 4 (by kernel_check_true)

private theorem tile26736 : Holds test 26736 26740 :=
  @tile test 26736 4 (by kernel_check_true)

private theorem tile26740 : Holds test 26740 26744 :=
  @tile test 26740 4 (by kernel_check_true)

private theorem tile26744 : Holds test 26744 26748 :=
  @tile test 26744 4 (by kernel_check_true)

private theorem tile26748 : Holds test 26748 26752 :=
  @tile test 26748 4 (by kernel_check_true)

private theorem tile26752 : Holds test 26752 26756 :=
  @tile test 26752 4 (by kernel_check_true)

private theorem tile26756 : Holds test 26756 26760 :=
  @tile test 26756 4 (by kernel_check_true)

private theorem tile26760 : Holds test 26760 26764 :=
  @tile test 26760 4 (by kernel_check_true)

private theorem tile26764 : Holds test 26764 26768 :=
  @tile test 26764 4 (by kernel_check_true)

private theorem tile26768 : Holds test 26768 26772 :=
  @tile test 26768 4 (by kernel_check_true)

private theorem tile26772 : Holds test 26772 26776 :=
  @tile test 26772 4 (by kernel_check_true)

private theorem tile26776 : Holds test 26776 26780 :=
  @tile test 26776 4 (by kernel_check_true)

private theorem tile26780 : Holds test 26780 26784 :=
  @tile test 26780 4 (by kernel_check_true)

private theorem tile26784 : Holds test 26784 26788 :=
  @tile test 26784 4 (by kernel_check_true)

private theorem tile26788 : Holds test 26788 26792 :=
  @tile test 26788 4 (by kernel_check_true)

private theorem tile26792 : Holds test 26792 26796 :=
  @tile test 26792 4 (by kernel_check_true)

private theorem tile26796 : Holds test 26796 26800 :=
  @tile test 26796 4 (by kernel_check_true)

private theorem tile26800 : Holds test 26800 26804 :=
  @tile test 26800 4 (by kernel_check_true)

private theorem tile26804 : Holds test 26804 26808 :=
  @tile test 26804 4 (by kernel_check_true)

private theorem tile26808 : Holds test 26808 26812 :=
  @tile test 26808 4 (by kernel_check_true)

private theorem tile26812 : Holds test 26812 26816 :=
  @tile test 26812 4 (by kernel_check_true)

private theorem tile26816 : Holds test 26816 26820 :=
  @tile test 26816 4 (by kernel_check_true)

private theorem tile26820 : Holds test 26820 26824 :=
  @tile test 26820 4 (by kernel_check_true)

private theorem tile26824 : Holds test 26824 26828 :=
  @tile test 26824 4 (by kernel_check_true)

private theorem tile26828 : Holds test 26828 26832 :=
  @tile test 26828 4 (by kernel_check_true)

private theorem tile26832 : Holds test 26832 26836 :=
  @tile test 26832 4 (by kernel_check_true)

private theorem tile26836 : Holds test 26836 26840 :=
  @tile test 26836 4 (by kernel_check_true)

private theorem tile26840 : Holds test 26840 26844 :=
  @tile test 26840 4 (by kernel_check_true)

private theorem tile26844 : Holds test 26844 26848 :=
  @tile test 26844 4 (by kernel_check_true)

private theorem tile26848 : Holds test 26848 26852 :=
  @tile test 26848 4 (by kernel_check_true)

private theorem tile26852 : Holds test 26852 26856 :=
  @tile test 26852 4 (by kernel_check_true)

private theorem tile26856 : Holds test 26856 26860 :=
  @tile test 26856 4 (by kernel_check_true)

private theorem tile26860 : Holds test 26860 26864 :=
  @tile test 26860 4 (by kernel_check_true)

private theorem tile26864 : Holds test 26864 26868 :=
  @tile test 26864 4 (by kernel_check_true)

private theorem tile26868 : Holds test 26868 26872 :=
  @tile test 26868 4 (by kernel_check_true)

private theorem tile26872 : Holds test 26872 26876 :=
  @tile test 26872 4 (by kernel_check_true)

private theorem tile26876 : Holds test 26876 26880 :=
  @tile test 26876 4 (by kernel_check_true)

theorem rows26624 : Holds test 26624 26880 :=
  (join (join (join (join (join (join tile26624 tile26628) (join tile26632 tile26636)) (join (join tile26640 tile26644) (join tile26648 tile26652))) (join (join (join tile26656 tile26660) (join tile26664 tile26668)) (join (join tile26672 tile26676) (join tile26680 tile26684)))) (join (join (join (join tile26688 tile26692) (join tile26696 tile26700)) (join (join tile26704 tile26708) (join tile26712 tile26716))) (join (join (join tile26720 tile26724) (join tile26728 tile26732)) (join (join tile26736 tile26740) (join tile26744 tile26748))))) (join (join (join (join (join tile26752 tile26756) (join tile26760 tile26764)) (join (join tile26768 tile26772) (join tile26776 tile26780))) (join (join (join tile26784 tile26788) (join tile26792 tile26796)) (join (join tile26800 tile26804) (join tile26808 tile26812)))) (join (join (join (join tile26816 tile26820) (join tile26824 tile26828)) (join (join tile26832 tile26836) (join tile26840 tile26844))) (join (join (join tile26848 tile26852) (join tile26856 tile26860)) (join (join tile26864 tile26868) (join tile26872 tile26876))))))

end Levine.RankThreeLowModel
