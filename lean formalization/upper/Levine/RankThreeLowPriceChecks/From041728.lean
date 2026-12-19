import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile41728 : Holds test 41728 41732 :=
  @tile test 41728 4 (by kernel_check_true)

private theorem tile41732 : Holds test 41732 41736 :=
  @tile test 41732 4 (by kernel_check_true)

private theorem tile41736 : Holds test 41736 41740 :=
  @tile test 41736 4 (by kernel_check_true)

private theorem tile41740 : Holds test 41740 41744 :=
  @tile test 41740 4 (by kernel_check_true)

private theorem tile41744 : Holds test 41744 41748 :=
  @tile test 41744 4 (by kernel_check_true)

private theorem tile41748 : Holds test 41748 41752 :=
  @tile test 41748 4 (by kernel_check_true)

private theorem tile41752 : Holds test 41752 41756 :=
  @tile test 41752 4 (by kernel_check_true)

private theorem tile41756 : Holds test 41756 41760 :=
  @tile test 41756 4 (by kernel_check_true)

private theorem tile41760 : Holds test 41760 41764 :=
  @tile test 41760 4 (by kernel_check_true)

private theorem tile41764 : Holds test 41764 41768 :=
  @tile test 41764 4 (by kernel_check_true)

private theorem tile41768 : Holds test 41768 41772 :=
  @tile test 41768 4 (by kernel_check_true)

private theorem tile41772 : Holds test 41772 41776 :=
  @tile test 41772 4 (by kernel_check_true)

private theorem tile41776 : Holds test 41776 41780 :=
  @tile test 41776 4 (by kernel_check_true)

private theorem tile41780 : Holds test 41780 41784 :=
  @tile test 41780 4 (by kernel_check_true)

private theorem tile41784 : Holds test 41784 41788 :=
  @tile test 41784 4 (by kernel_check_true)

private theorem tile41788 : Holds test 41788 41792 :=
  @tile test 41788 4 (by kernel_check_true)

private theorem tile41792 : Holds test 41792 41796 :=
  @tile test 41792 4 (by kernel_check_true)

private theorem tile41796 : Holds test 41796 41800 :=
  @tile test 41796 4 (by kernel_check_true)

private theorem tile41800 : Holds test 41800 41804 :=
  @tile test 41800 4 (by kernel_check_true)

private theorem tile41804 : Holds test 41804 41808 :=
  @tile test 41804 4 (by kernel_check_true)

private theorem tile41808 : Holds test 41808 41812 :=
  @tile test 41808 4 (by kernel_check_true)

private theorem tile41812 : Holds test 41812 41816 :=
  @tile test 41812 4 (by kernel_check_true)

private theorem tile41816 : Holds test 41816 41820 :=
  @tile test 41816 4 (by kernel_check_true)

private theorem tile41820 : Holds test 41820 41824 :=
  @tile test 41820 4 (by kernel_check_true)

private theorem tile41824 : Holds test 41824 41828 :=
  @tile test 41824 4 (by kernel_check_true)

private theorem tile41828 : Holds test 41828 41832 :=
  @tile test 41828 4 (by kernel_check_true)

private theorem tile41832 : Holds test 41832 41836 :=
  @tile test 41832 4 (by kernel_check_true)

private theorem tile41836 : Holds test 41836 41840 :=
  @tile test 41836 4 (by kernel_check_true)

private theorem tile41840 : Holds test 41840 41844 :=
  @tile test 41840 4 (by kernel_check_true)

private theorem tile41844 : Holds test 41844 41848 :=
  @tile test 41844 4 (by kernel_check_true)

private theorem tile41848 : Holds test 41848 41852 :=
  @tile test 41848 4 (by kernel_check_true)

private theorem tile41852 : Holds test 41852 41856 :=
  @tile test 41852 4 (by kernel_check_true)

private theorem tile41856 : Holds test 41856 41860 :=
  @tile test 41856 4 (by kernel_check_true)

private theorem tile41860 : Holds test 41860 41864 :=
  @tile test 41860 4 (by kernel_check_true)

private theorem tile41864 : Holds test 41864 41868 :=
  @tile test 41864 4 (by kernel_check_true)

private theorem tile41868 : Holds test 41868 41872 :=
  @tile test 41868 4 (by kernel_check_true)

private theorem tile41872 : Holds test 41872 41876 :=
  @tile test 41872 4 (by kernel_check_true)

private theorem tile41876 : Holds test 41876 41880 :=
  @tile test 41876 4 (by kernel_check_true)

private theorem tile41880 : Holds test 41880 41884 :=
  @tile test 41880 4 (by kernel_check_true)

private theorem tile41884 : Holds test 41884 41888 :=
  @tile test 41884 4 (by kernel_check_true)

private theorem tile41888 : Holds test 41888 41892 :=
  @tile test 41888 4 (by kernel_check_true)

private theorem tile41892 : Holds test 41892 41896 :=
  @tile test 41892 4 (by kernel_check_true)

private theorem tile41896 : Holds test 41896 41900 :=
  @tile test 41896 4 (by kernel_check_true)

private theorem tile41900 : Holds test 41900 41904 :=
  @tile test 41900 4 (by kernel_check_true)

private theorem tile41904 : Holds test 41904 41908 :=
  @tile test 41904 4 (by kernel_check_true)

private theorem tile41908 : Holds test 41908 41912 :=
  @tile test 41908 4 (by kernel_check_true)

private theorem tile41912 : Holds test 41912 41916 :=
  @tile test 41912 4 (by kernel_check_true)

private theorem tile41916 : Holds test 41916 41920 :=
  @tile test 41916 4 (by kernel_check_true)

private theorem tile41920 : Holds test 41920 41924 :=
  @tile test 41920 4 (by kernel_check_true)

private theorem tile41924 : Holds test 41924 41928 :=
  @tile test 41924 4 (by kernel_check_true)

private theorem tile41928 : Holds test 41928 41932 :=
  @tile test 41928 4 (by kernel_check_true)

private theorem tile41932 : Holds test 41932 41936 :=
  @tile test 41932 4 (by kernel_check_true)

private theorem tile41936 : Holds test 41936 41940 :=
  @tile test 41936 4 (by kernel_check_true)

private theorem tile41940 : Holds test 41940 41944 :=
  @tile test 41940 4 (by kernel_check_true)

private theorem tile41944 : Holds test 41944 41948 :=
  @tile test 41944 4 (by kernel_check_true)

private theorem tile41948 : Holds test 41948 41952 :=
  @tile test 41948 4 (by kernel_check_true)

private theorem tile41952 : Holds test 41952 41956 :=
  @tile test 41952 4 (by kernel_check_true)

private theorem tile41956 : Holds test 41956 41960 :=
  @tile test 41956 4 (by kernel_check_true)

private theorem tile41960 : Holds test 41960 41964 :=
  @tile test 41960 4 (by kernel_check_true)

private theorem tile41964 : Holds test 41964 41968 :=
  @tile test 41964 4 (by kernel_check_true)

private theorem tile41968 : Holds test 41968 41972 :=
  @tile test 41968 4 (by kernel_check_true)

private theorem tile41972 : Holds test 41972 41976 :=
  @tile test 41972 4 (by kernel_check_true)

private theorem tile41976 : Holds test 41976 41980 :=
  @tile test 41976 4 (by kernel_check_true)

private theorem tile41980 : Holds test 41980 41984 :=
  @tile test 41980 4 (by kernel_check_true)

theorem rows41728 : Holds test 41728 41984 :=
  (join (join (join (join (join (join tile41728 tile41732) (join tile41736 tile41740)) (join (join tile41744 tile41748) (join tile41752 tile41756))) (join (join (join tile41760 tile41764) (join tile41768 tile41772)) (join (join tile41776 tile41780) (join tile41784 tile41788)))) (join (join (join (join tile41792 tile41796) (join tile41800 tile41804)) (join (join tile41808 tile41812) (join tile41816 tile41820))) (join (join (join tile41824 tile41828) (join tile41832 tile41836)) (join (join tile41840 tile41844) (join tile41848 tile41852))))) (join (join (join (join (join tile41856 tile41860) (join tile41864 tile41868)) (join (join tile41872 tile41876) (join tile41880 tile41884))) (join (join (join tile41888 tile41892) (join tile41896 tile41900)) (join (join tile41904 tile41908) (join tile41912 tile41916)))) (join (join (join (join tile41920 tile41924) (join tile41928 tile41932)) (join (join tile41936 tile41940) (join tile41944 tile41948))) (join (join (join tile41952 tile41956) (join tile41960 tile41964)) (join (join tile41968 tile41972) (join tile41976 tile41980))))))

end Levine.RankThreeLowModel
