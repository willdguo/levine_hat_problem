import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile17664 : Holds test 17664 17668 :=
  @tile test 17664 4 (by kernel_check_true)

private theorem tile17668 : Holds test 17668 17672 :=
  @tile test 17668 4 (by kernel_check_true)

private theorem tile17672 : Holds test 17672 17676 :=
  @tile test 17672 4 (by kernel_check_true)

private theorem tile17676 : Holds test 17676 17680 :=
  @tile test 17676 4 (by kernel_check_true)

private theorem tile17680 : Holds test 17680 17684 :=
  @tile test 17680 4 (by kernel_check_true)

private theorem tile17684 : Holds test 17684 17688 :=
  @tile test 17684 4 (by kernel_check_true)

private theorem tile17688 : Holds test 17688 17692 :=
  @tile test 17688 4 (by kernel_check_true)

private theorem tile17692 : Holds test 17692 17696 :=
  @tile test 17692 4 (by kernel_check_true)

private theorem tile17696 : Holds test 17696 17700 :=
  @tile test 17696 4 (by kernel_check_true)

private theorem tile17700 : Holds test 17700 17704 :=
  @tile test 17700 4 (by kernel_check_true)

private theorem tile17704 : Holds test 17704 17708 :=
  @tile test 17704 4 (by kernel_check_true)

private theorem tile17708 : Holds test 17708 17712 :=
  @tile test 17708 4 (by kernel_check_true)

private theorem tile17712 : Holds test 17712 17716 :=
  @tile test 17712 4 (by kernel_check_true)

private theorem tile17716 : Holds test 17716 17720 :=
  @tile test 17716 4 (by kernel_check_true)

private theorem tile17720 : Holds test 17720 17724 :=
  @tile test 17720 4 (by kernel_check_true)

private theorem tile17724 : Holds test 17724 17728 :=
  @tile test 17724 4 (by kernel_check_true)

private theorem tile17728 : Holds test 17728 17732 :=
  @tile test 17728 4 (by kernel_check_true)

private theorem tile17732 : Holds test 17732 17736 :=
  @tile test 17732 4 (by kernel_check_true)

private theorem tile17736 : Holds test 17736 17740 :=
  @tile test 17736 4 (by kernel_check_true)

private theorem tile17740 : Holds test 17740 17744 :=
  @tile test 17740 4 (by kernel_check_true)

private theorem tile17744 : Holds test 17744 17748 :=
  @tile test 17744 4 (by kernel_check_true)

private theorem tile17748 : Holds test 17748 17752 :=
  @tile test 17748 4 (by kernel_check_true)

private theorem tile17752 : Holds test 17752 17756 :=
  @tile test 17752 4 (by kernel_check_true)

private theorem tile17756 : Holds test 17756 17760 :=
  @tile test 17756 4 (by kernel_check_true)

private theorem tile17760 : Holds test 17760 17764 :=
  @tile test 17760 4 (by kernel_check_true)

private theorem tile17764 : Holds test 17764 17768 :=
  @tile test 17764 4 (by kernel_check_true)

private theorem tile17768 : Holds test 17768 17772 :=
  @tile test 17768 4 (by kernel_check_true)

private theorem tile17772 : Holds test 17772 17776 :=
  @tile test 17772 4 (by kernel_check_true)

private theorem tile17776 : Holds test 17776 17780 :=
  @tile test 17776 4 (by kernel_check_true)

private theorem tile17780 : Holds test 17780 17784 :=
  @tile test 17780 4 (by kernel_check_true)

private theorem tile17784 : Holds test 17784 17788 :=
  @tile test 17784 4 (by kernel_check_true)

private theorem tile17788 : Holds test 17788 17792 :=
  @tile test 17788 4 (by kernel_check_true)

private theorem tile17792 : Holds test 17792 17796 :=
  @tile test 17792 4 (by kernel_check_true)

private theorem tile17796 : Holds test 17796 17800 :=
  @tile test 17796 4 (by kernel_check_true)

private theorem tile17800 : Holds test 17800 17804 :=
  @tile test 17800 4 (by kernel_check_true)

private theorem tile17804 : Holds test 17804 17808 :=
  @tile test 17804 4 (by kernel_check_true)

private theorem tile17808 : Holds test 17808 17812 :=
  @tile test 17808 4 (by kernel_check_true)

private theorem tile17812 : Holds test 17812 17816 :=
  @tile test 17812 4 (by kernel_check_true)

private theorem tile17816 : Holds test 17816 17820 :=
  @tile test 17816 4 (by kernel_check_true)

private theorem tile17820 : Holds test 17820 17824 :=
  @tile test 17820 4 (by kernel_check_true)

private theorem tile17824 : Holds test 17824 17828 :=
  @tile test 17824 4 (by kernel_check_true)

private theorem tile17828 : Holds test 17828 17832 :=
  @tile test 17828 4 (by kernel_check_true)

private theorem tile17832 : Holds test 17832 17836 :=
  @tile test 17832 4 (by kernel_check_true)

private theorem tile17836 : Holds test 17836 17840 :=
  @tile test 17836 4 (by kernel_check_true)

private theorem tile17840 : Holds test 17840 17844 :=
  @tile test 17840 4 (by kernel_check_true)

private theorem tile17844 : Holds test 17844 17848 :=
  @tile test 17844 4 (by kernel_check_true)

private theorem tile17848 : Holds test 17848 17852 :=
  @tile test 17848 4 (by kernel_check_true)

private theorem tile17852 : Holds test 17852 17856 :=
  @tile test 17852 4 (by kernel_check_true)

private theorem tile17856 : Holds test 17856 17860 :=
  @tile test 17856 4 (by kernel_check_true)

private theorem tile17860 : Holds test 17860 17864 :=
  @tile test 17860 4 (by kernel_check_true)

private theorem tile17864 : Holds test 17864 17868 :=
  @tile test 17864 4 (by kernel_check_true)

private theorem tile17868 : Holds test 17868 17872 :=
  @tile test 17868 4 (by kernel_check_true)

private theorem tile17872 : Holds test 17872 17876 :=
  @tile test 17872 4 (by kernel_check_true)

private theorem tile17876 : Holds test 17876 17880 :=
  @tile test 17876 4 (by kernel_check_true)

private theorem tile17880 : Holds test 17880 17884 :=
  @tile test 17880 4 (by kernel_check_true)

private theorem tile17884 : Holds test 17884 17888 :=
  @tile test 17884 4 (by kernel_check_true)

private theorem tile17888 : Holds test 17888 17892 :=
  @tile test 17888 4 (by kernel_check_true)

private theorem tile17892 : Holds test 17892 17896 :=
  @tile test 17892 4 (by kernel_check_true)

private theorem tile17896 : Holds test 17896 17900 :=
  @tile test 17896 4 (by kernel_check_true)

private theorem tile17900 : Holds test 17900 17904 :=
  @tile test 17900 4 (by kernel_check_true)

private theorem tile17904 : Holds test 17904 17908 :=
  @tile test 17904 4 (by kernel_check_true)

private theorem tile17908 : Holds test 17908 17912 :=
  @tile test 17908 4 (by kernel_check_true)

private theorem tile17912 : Holds test 17912 17916 :=
  @tile test 17912 4 (by kernel_check_true)

private theorem tile17916 : Holds test 17916 17920 :=
  @tile test 17916 4 (by kernel_check_true)

theorem rows17664 : Holds test 17664 17920 :=
  (join (join (join (join (join (join tile17664 tile17668) (join tile17672 tile17676)) (join (join tile17680 tile17684) (join tile17688 tile17692))) (join (join (join tile17696 tile17700) (join tile17704 tile17708)) (join (join tile17712 tile17716) (join tile17720 tile17724)))) (join (join (join (join tile17728 tile17732) (join tile17736 tile17740)) (join (join tile17744 tile17748) (join tile17752 tile17756))) (join (join (join tile17760 tile17764) (join tile17768 tile17772)) (join (join tile17776 tile17780) (join tile17784 tile17788))))) (join (join (join (join (join tile17792 tile17796) (join tile17800 tile17804)) (join (join tile17808 tile17812) (join tile17816 tile17820))) (join (join (join tile17824 tile17828) (join tile17832 tile17836)) (join (join tile17840 tile17844) (join tile17848 tile17852)))) (join (join (join (join tile17856 tile17860) (join tile17864 tile17868)) (join (join tile17872 tile17876) (join tile17880 tile17884))) (join (join (join tile17888 tile17892) (join tile17896 tile17900)) (join (join tile17904 tile17908) (join tile17912 tile17916))))))

end Levine.RankThreeLowModel
