import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile28672 : Holds test 28672 28676 :=
  @tile test 28672 4 (by kernel_check_true)

private theorem tile28676 : Holds test 28676 28680 :=
  @tile test 28676 4 (by kernel_check_true)

private theorem tile28680 : Holds test 28680 28684 :=
  @tile test 28680 4 (by kernel_check_true)

private theorem tile28684 : Holds test 28684 28688 :=
  @tile test 28684 4 (by kernel_check_true)

private theorem tile28688 : Holds test 28688 28692 :=
  @tile test 28688 4 (by kernel_check_true)

private theorem tile28692 : Holds test 28692 28696 :=
  @tile test 28692 4 (by kernel_check_true)

private theorem tile28696 : Holds test 28696 28700 :=
  @tile test 28696 4 (by kernel_check_true)

private theorem tile28700 : Holds test 28700 28704 :=
  @tile test 28700 4 (by kernel_check_true)

private theorem tile28704 : Holds test 28704 28708 :=
  @tile test 28704 4 (by kernel_check_true)

private theorem tile28708 : Holds test 28708 28712 :=
  @tile test 28708 4 (by kernel_check_true)

private theorem tile28712 : Holds test 28712 28716 :=
  @tile test 28712 4 (by kernel_check_true)

private theorem tile28716 : Holds test 28716 28720 :=
  @tile test 28716 4 (by kernel_check_true)

private theorem tile28720 : Holds test 28720 28724 :=
  @tile test 28720 4 (by kernel_check_true)

private theorem tile28724 : Holds test 28724 28728 :=
  @tile test 28724 4 (by kernel_check_true)

private theorem tile28728 : Holds test 28728 28732 :=
  @tile test 28728 4 (by kernel_check_true)

private theorem tile28732 : Holds test 28732 28736 :=
  @tile test 28732 4 (by kernel_check_true)

private theorem tile28736 : Holds test 28736 28740 :=
  @tile test 28736 4 (by kernel_check_true)

private theorem tile28740 : Holds test 28740 28744 :=
  @tile test 28740 4 (by kernel_check_true)

private theorem tile28744 : Holds test 28744 28748 :=
  @tile test 28744 4 (by kernel_check_true)

private theorem tile28748 : Holds test 28748 28752 :=
  @tile test 28748 4 (by kernel_check_true)

private theorem tile28752 : Holds test 28752 28756 :=
  @tile test 28752 4 (by kernel_check_true)

private theorem tile28756 : Holds test 28756 28760 :=
  @tile test 28756 4 (by kernel_check_true)

private theorem tile28760 : Holds test 28760 28764 :=
  @tile test 28760 4 (by kernel_check_true)

private theorem tile28764 : Holds test 28764 28768 :=
  @tile test 28764 4 (by kernel_check_true)

private theorem tile28768 : Holds test 28768 28772 :=
  @tile test 28768 4 (by kernel_check_true)

private theorem tile28772 : Holds test 28772 28776 :=
  @tile test 28772 4 (by kernel_check_true)

private theorem tile28776 : Holds test 28776 28780 :=
  @tile test 28776 4 (by kernel_check_true)

private theorem tile28780 : Holds test 28780 28784 :=
  @tile test 28780 4 (by kernel_check_true)

private theorem tile28784 : Holds test 28784 28788 :=
  @tile test 28784 4 (by kernel_check_true)

private theorem tile28788 : Holds test 28788 28792 :=
  @tile test 28788 4 (by kernel_check_true)

private theorem tile28792 : Holds test 28792 28796 :=
  @tile test 28792 4 (by kernel_check_true)

private theorem tile28796 : Holds test 28796 28800 :=
  @tile test 28796 4 (by kernel_check_true)

private theorem tile28800 : Holds test 28800 28804 :=
  @tile test 28800 4 (by kernel_check_true)

private theorem tile28804 : Holds test 28804 28808 :=
  @tile test 28804 4 (by kernel_check_true)

private theorem tile28808 : Holds test 28808 28812 :=
  @tile test 28808 4 (by kernel_check_true)

private theorem tile28812 : Holds test 28812 28816 :=
  @tile test 28812 4 (by kernel_check_true)

private theorem tile28816 : Holds test 28816 28820 :=
  @tile test 28816 4 (by kernel_check_true)

private theorem tile28820 : Holds test 28820 28824 :=
  @tile test 28820 4 (by kernel_check_true)

private theorem tile28824 : Holds test 28824 28828 :=
  @tile test 28824 4 (by kernel_check_true)

private theorem tile28828 : Holds test 28828 28832 :=
  @tile test 28828 4 (by kernel_check_true)

private theorem tile28832 : Holds test 28832 28836 :=
  @tile test 28832 4 (by kernel_check_true)

private theorem tile28836 : Holds test 28836 28840 :=
  @tile test 28836 4 (by kernel_check_true)

private theorem tile28840 : Holds test 28840 28844 :=
  @tile test 28840 4 (by kernel_check_true)

private theorem tile28844 : Holds test 28844 28848 :=
  @tile test 28844 4 (by kernel_check_true)

private theorem tile28848 : Holds test 28848 28852 :=
  @tile test 28848 4 (by kernel_check_true)

private theorem tile28852 : Holds test 28852 28856 :=
  @tile test 28852 4 (by kernel_check_true)

private theorem tile28856 : Holds test 28856 28860 :=
  @tile test 28856 4 (by kernel_check_true)

private theorem tile28860 : Holds test 28860 28864 :=
  @tile test 28860 4 (by kernel_check_true)

private theorem tile28864 : Holds test 28864 28868 :=
  @tile test 28864 4 (by kernel_check_true)

private theorem tile28868 : Holds test 28868 28872 :=
  @tile test 28868 4 (by kernel_check_true)

private theorem tile28872 : Holds test 28872 28876 :=
  @tile test 28872 4 (by kernel_check_true)

private theorem tile28876 : Holds test 28876 28880 :=
  @tile test 28876 4 (by kernel_check_true)

private theorem tile28880 : Holds test 28880 28884 :=
  @tile test 28880 4 (by kernel_check_true)

private theorem tile28884 : Holds test 28884 28888 :=
  @tile test 28884 4 (by kernel_check_true)

private theorem tile28888 : Holds test 28888 28892 :=
  @tile test 28888 4 (by kernel_check_true)

private theorem tile28892 : Holds test 28892 28896 :=
  @tile test 28892 4 (by kernel_check_true)

private theorem tile28896 : Holds test 28896 28900 :=
  @tile test 28896 4 (by kernel_check_true)

private theorem tile28900 : Holds test 28900 28904 :=
  @tile test 28900 4 (by kernel_check_true)

private theorem tile28904 : Holds test 28904 28908 :=
  @tile test 28904 4 (by kernel_check_true)

private theorem tile28908 : Holds test 28908 28912 :=
  @tile test 28908 4 (by kernel_check_true)

private theorem tile28912 : Holds test 28912 28916 :=
  @tile test 28912 4 (by kernel_check_true)

private theorem tile28916 : Holds test 28916 28920 :=
  @tile test 28916 4 (by kernel_check_true)

private theorem tile28920 : Holds test 28920 28924 :=
  @tile test 28920 4 (by kernel_check_true)

private theorem tile28924 : Holds test 28924 28928 :=
  @tile test 28924 4 (by kernel_check_true)

theorem rows28672 : Holds test 28672 28928 :=
  (join (join (join (join (join (join tile28672 tile28676) (join tile28680 tile28684)) (join (join tile28688 tile28692) (join tile28696 tile28700))) (join (join (join tile28704 tile28708) (join tile28712 tile28716)) (join (join tile28720 tile28724) (join tile28728 tile28732)))) (join (join (join (join tile28736 tile28740) (join tile28744 tile28748)) (join (join tile28752 tile28756) (join tile28760 tile28764))) (join (join (join tile28768 tile28772) (join tile28776 tile28780)) (join (join tile28784 tile28788) (join tile28792 tile28796))))) (join (join (join (join (join tile28800 tile28804) (join tile28808 tile28812)) (join (join tile28816 tile28820) (join tile28824 tile28828))) (join (join (join tile28832 tile28836) (join tile28840 tile28844)) (join (join tile28848 tile28852) (join tile28856 tile28860)))) (join (join (join (join tile28864 tile28868) (join tile28872 tile28876)) (join (join tile28880 tile28884) (join tile28888 tile28892))) (join (join (join tile28896 tile28900) (join tile28904 tile28908)) (join (join tile28912 tile28916) (join tile28920 tile28924))))))

end Levine.RankThreeLowModel
