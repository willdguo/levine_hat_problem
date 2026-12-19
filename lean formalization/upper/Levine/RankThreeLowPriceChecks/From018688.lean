import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile18688 : Holds test 18688 18692 :=
  @tile test 18688 4 (by kernel_check_true)

private theorem tile18692 : Holds test 18692 18696 :=
  @tile test 18692 4 (by kernel_check_true)

private theorem tile18696 : Holds test 18696 18700 :=
  @tile test 18696 4 (by kernel_check_true)

private theorem tile18700 : Holds test 18700 18704 :=
  @tile test 18700 4 (by kernel_check_true)

private theorem tile18704 : Holds test 18704 18708 :=
  @tile test 18704 4 (by kernel_check_true)

private theorem tile18708 : Holds test 18708 18712 :=
  @tile test 18708 4 (by kernel_check_true)

private theorem tile18712 : Holds test 18712 18716 :=
  @tile test 18712 4 (by kernel_check_true)

private theorem tile18716 : Holds test 18716 18720 :=
  @tile test 18716 4 (by kernel_check_true)

private theorem tile18720 : Holds test 18720 18724 :=
  @tile test 18720 4 (by kernel_check_true)

private theorem tile18724 : Holds test 18724 18728 :=
  @tile test 18724 4 (by kernel_check_true)

private theorem tile18728 : Holds test 18728 18732 :=
  @tile test 18728 4 (by kernel_check_true)

private theorem tile18732 : Holds test 18732 18736 :=
  @tile test 18732 4 (by kernel_check_true)

private theorem tile18736 : Holds test 18736 18740 :=
  @tile test 18736 4 (by kernel_check_true)

private theorem tile18740 : Holds test 18740 18744 :=
  @tile test 18740 4 (by kernel_check_true)

private theorem tile18744 : Holds test 18744 18748 :=
  @tile test 18744 4 (by kernel_check_true)

private theorem tile18748 : Holds test 18748 18752 :=
  @tile test 18748 4 (by kernel_check_true)

private theorem tile18752 : Holds test 18752 18756 :=
  @tile test 18752 4 (by kernel_check_true)

private theorem tile18756 : Holds test 18756 18760 :=
  @tile test 18756 4 (by kernel_check_true)

private theorem tile18760 : Holds test 18760 18764 :=
  @tile test 18760 4 (by kernel_check_true)

private theorem tile18764 : Holds test 18764 18768 :=
  @tile test 18764 4 (by kernel_check_true)

private theorem tile18768 : Holds test 18768 18772 :=
  @tile test 18768 4 (by kernel_check_true)

private theorem tile18772 : Holds test 18772 18776 :=
  @tile test 18772 4 (by kernel_check_true)

private theorem tile18776 : Holds test 18776 18780 :=
  @tile test 18776 4 (by kernel_check_true)

private theorem tile18780 : Holds test 18780 18784 :=
  @tile test 18780 4 (by kernel_check_true)

private theorem tile18784 : Holds test 18784 18788 :=
  @tile test 18784 4 (by kernel_check_true)

private theorem tile18788 : Holds test 18788 18792 :=
  @tile test 18788 4 (by kernel_check_true)

private theorem tile18792 : Holds test 18792 18796 :=
  @tile test 18792 4 (by kernel_check_true)

private theorem tile18796 : Holds test 18796 18800 :=
  @tile test 18796 4 (by kernel_check_true)

private theorem tile18800 : Holds test 18800 18804 :=
  @tile test 18800 4 (by kernel_check_true)

private theorem tile18804 : Holds test 18804 18808 :=
  @tile test 18804 4 (by kernel_check_true)

private theorem tile18808 : Holds test 18808 18812 :=
  @tile test 18808 4 (by kernel_check_true)

private theorem tile18812 : Holds test 18812 18816 :=
  @tile test 18812 4 (by kernel_check_true)

private theorem tile18816 : Holds test 18816 18820 :=
  @tile test 18816 4 (by kernel_check_true)

private theorem tile18820 : Holds test 18820 18824 :=
  @tile test 18820 4 (by kernel_check_true)

private theorem tile18824 : Holds test 18824 18828 :=
  @tile test 18824 4 (by kernel_check_true)

private theorem tile18828 : Holds test 18828 18832 :=
  @tile test 18828 4 (by kernel_check_true)

private theorem tile18832 : Holds test 18832 18836 :=
  @tile test 18832 4 (by kernel_check_true)

private theorem tile18836 : Holds test 18836 18840 :=
  @tile test 18836 4 (by kernel_check_true)

private theorem tile18840 : Holds test 18840 18844 :=
  @tile test 18840 4 (by kernel_check_true)

private theorem tile18844 : Holds test 18844 18848 :=
  @tile test 18844 4 (by kernel_check_true)

private theorem tile18848 : Holds test 18848 18852 :=
  @tile test 18848 4 (by kernel_check_true)

private theorem tile18852 : Holds test 18852 18856 :=
  @tile test 18852 4 (by kernel_check_true)

private theorem tile18856 : Holds test 18856 18860 :=
  @tile test 18856 4 (by kernel_check_true)

private theorem tile18860 : Holds test 18860 18864 :=
  @tile test 18860 4 (by kernel_check_true)

private theorem tile18864 : Holds test 18864 18868 :=
  @tile test 18864 4 (by kernel_check_true)

private theorem tile18868 : Holds test 18868 18872 :=
  @tile test 18868 4 (by kernel_check_true)

private theorem tile18872 : Holds test 18872 18876 :=
  @tile test 18872 4 (by kernel_check_true)

private theorem tile18876 : Holds test 18876 18880 :=
  @tile test 18876 4 (by kernel_check_true)

private theorem tile18880 : Holds test 18880 18884 :=
  @tile test 18880 4 (by kernel_check_true)

private theorem tile18884 : Holds test 18884 18888 :=
  @tile test 18884 4 (by kernel_check_true)

private theorem tile18888 : Holds test 18888 18892 :=
  @tile test 18888 4 (by kernel_check_true)

private theorem tile18892 : Holds test 18892 18896 :=
  @tile test 18892 4 (by kernel_check_true)

private theorem tile18896 : Holds test 18896 18900 :=
  @tile test 18896 4 (by kernel_check_true)

private theorem tile18900 : Holds test 18900 18904 :=
  @tile test 18900 4 (by kernel_check_true)

private theorem tile18904 : Holds test 18904 18908 :=
  @tile test 18904 4 (by kernel_check_true)

private theorem tile18908 : Holds test 18908 18912 :=
  @tile test 18908 4 (by kernel_check_true)

private theorem tile18912 : Holds test 18912 18916 :=
  @tile test 18912 4 (by kernel_check_true)

private theorem tile18916 : Holds test 18916 18920 :=
  @tile test 18916 4 (by kernel_check_true)

private theorem tile18920 : Holds test 18920 18924 :=
  @tile test 18920 4 (by kernel_check_true)

private theorem tile18924 : Holds test 18924 18928 :=
  @tile test 18924 4 (by kernel_check_true)

private theorem tile18928 : Holds test 18928 18932 :=
  @tile test 18928 4 (by kernel_check_true)

private theorem tile18932 : Holds test 18932 18936 :=
  @tile test 18932 4 (by kernel_check_true)

private theorem tile18936 : Holds test 18936 18940 :=
  @tile test 18936 4 (by kernel_check_true)

private theorem tile18940 : Holds test 18940 18944 :=
  @tile test 18940 4 (by kernel_check_true)

theorem rows18688 : Holds test 18688 18944 :=
  (join (join (join (join (join (join tile18688 tile18692) (join tile18696 tile18700)) (join (join tile18704 tile18708) (join tile18712 tile18716))) (join (join (join tile18720 tile18724) (join tile18728 tile18732)) (join (join tile18736 tile18740) (join tile18744 tile18748)))) (join (join (join (join tile18752 tile18756) (join tile18760 tile18764)) (join (join tile18768 tile18772) (join tile18776 tile18780))) (join (join (join tile18784 tile18788) (join tile18792 tile18796)) (join (join tile18800 tile18804) (join tile18808 tile18812))))) (join (join (join (join (join tile18816 tile18820) (join tile18824 tile18828)) (join (join tile18832 tile18836) (join tile18840 tile18844))) (join (join (join tile18848 tile18852) (join tile18856 tile18860)) (join (join tile18864 tile18868) (join tile18872 tile18876)))) (join (join (join (join tile18880 tile18884) (join tile18888 tile18892)) (join (join tile18896 tile18900) (join tile18904 tile18908))) (join (join (join tile18912 tile18916) (join tile18920 tile18924)) (join (join tile18928 tile18932) (join tile18936 tile18940))))))

end Levine.RankThreeLowModel
