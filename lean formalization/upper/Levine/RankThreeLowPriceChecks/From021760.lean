import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile21760 : Holds test 21760 21764 :=
  @tile test 21760 4 (by kernel_check_true)

private theorem tile21764 : Holds test 21764 21768 :=
  @tile test 21764 4 (by kernel_check_true)

private theorem tile21768 : Holds test 21768 21772 :=
  @tile test 21768 4 (by kernel_check_true)

private theorem tile21772 : Holds test 21772 21776 :=
  @tile test 21772 4 (by kernel_check_true)

private theorem tile21776 : Holds test 21776 21780 :=
  @tile test 21776 4 (by kernel_check_true)

private theorem tile21780 : Holds test 21780 21784 :=
  @tile test 21780 4 (by kernel_check_true)

private theorem tile21784 : Holds test 21784 21788 :=
  @tile test 21784 4 (by kernel_check_true)

private theorem tile21788 : Holds test 21788 21792 :=
  @tile test 21788 4 (by kernel_check_true)

private theorem tile21792 : Holds test 21792 21796 :=
  @tile test 21792 4 (by kernel_check_true)

private theorem tile21796 : Holds test 21796 21800 :=
  @tile test 21796 4 (by kernel_check_true)

private theorem tile21800 : Holds test 21800 21804 :=
  @tile test 21800 4 (by kernel_check_true)

private theorem tile21804 : Holds test 21804 21808 :=
  @tile test 21804 4 (by kernel_check_true)

private theorem tile21808 : Holds test 21808 21812 :=
  @tile test 21808 4 (by kernel_check_true)

private theorem tile21812 : Holds test 21812 21816 :=
  @tile test 21812 4 (by kernel_check_true)

private theorem tile21816 : Holds test 21816 21820 :=
  @tile test 21816 4 (by kernel_check_true)

private theorem tile21820 : Holds test 21820 21824 :=
  @tile test 21820 4 (by kernel_check_true)

private theorem tile21824 : Holds test 21824 21828 :=
  @tile test 21824 4 (by kernel_check_true)

private theorem tile21828 : Holds test 21828 21832 :=
  @tile test 21828 4 (by kernel_check_true)

private theorem tile21832 : Holds test 21832 21836 :=
  @tile test 21832 4 (by kernel_check_true)

private theorem tile21836 : Holds test 21836 21840 :=
  @tile test 21836 4 (by kernel_check_true)

private theorem tile21840 : Holds test 21840 21844 :=
  @tile test 21840 4 (by kernel_check_true)

private theorem tile21844 : Holds test 21844 21848 :=
  @tile test 21844 4 (by kernel_check_true)

private theorem tile21848 : Holds test 21848 21852 :=
  @tile test 21848 4 (by kernel_check_true)

private theorem tile21852 : Holds test 21852 21856 :=
  @tile test 21852 4 (by kernel_check_true)

private theorem tile21856 : Holds test 21856 21860 :=
  @tile test 21856 4 (by kernel_check_true)

private theorem tile21860 : Holds test 21860 21864 :=
  @tile test 21860 4 (by kernel_check_true)

private theorem tile21864 : Holds test 21864 21868 :=
  @tile test 21864 4 (by kernel_check_true)

private theorem tile21868 : Holds test 21868 21872 :=
  @tile test 21868 4 (by kernel_check_true)

private theorem tile21872 : Holds test 21872 21876 :=
  @tile test 21872 4 (by kernel_check_true)

private theorem tile21876 : Holds test 21876 21880 :=
  @tile test 21876 4 (by kernel_check_true)

private theorem tile21880 : Holds test 21880 21884 :=
  @tile test 21880 4 (by kernel_check_true)

private theorem tile21884 : Holds test 21884 21888 :=
  @tile test 21884 4 (by kernel_check_true)

private theorem tile21888 : Holds test 21888 21892 :=
  @tile test 21888 4 (by kernel_check_true)

private theorem tile21892 : Holds test 21892 21896 :=
  @tile test 21892 4 (by kernel_check_true)

private theorem tile21896 : Holds test 21896 21900 :=
  @tile test 21896 4 (by kernel_check_true)

private theorem tile21900 : Holds test 21900 21904 :=
  @tile test 21900 4 (by kernel_check_true)

private theorem tile21904 : Holds test 21904 21908 :=
  @tile test 21904 4 (by kernel_check_true)

private theorem tile21908 : Holds test 21908 21912 :=
  @tile test 21908 4 (by kernel_check_true)

private theorem tile21912 : Holds test 21912 21916 :=
  @tile test 21912 4 (by kernel_check_true)

private theorem tile21916 : Holds test 21916 21920 :=
  @tile test 21916 4 (by kernel_check_true)

private theorem tile21920 : Holds test 21920 21924 :=
  @tile test 21920 4 (by kernel_check_true)

private theorem tile21924 : Holds test 21924 21928 :=
  @tile test 21924 4 (by kernel_check_true)

private theorem tile21928 : Holds test 21928 21932 :=
  @tile test 21928 4 (by kernel_check_true)

private theorem tile21932 : Holds test 21932 21936 :=
  @tile test 21932 4 (by kernel_check_true)

private theorem tile21936 : Holds test 21936 21940 :=
  @tile test 21936 4 (by kernel_check_true)

private theorem tile21940 : Holds test 21940 21944 :=
  @tile test 21940 4 (by kernel_check_true)

private theorem tile21944 : Holds test 21944 21948 :=
  @tile test 21944 4 (by kernel_check_true)

private theorem tile21948 : Holds test 21948 21952 :=
  @tile test 21948 4 (by kernel_check_true)

private theorem tile21952 : Holds test 21952 21956 :=
  @tile test 21952 4 (by kernel_check_true)

private theorem tile21956 : Holds test 21956 21960 :=
  @tile test 21956 4 (by kernel_check_true)

private theorem tile21960 : Holds test 21960 21964 :=
  @tile test 21960 4 (by kernel_check_true)

private theorem tile21964 : Holds test 21964 21968 :=
  @tile test 21964 4 (by kernel_check_true)

private theorem tile21968 : Holds test 21968 21972 :=
  @tile test 21968 4 (by kernel_check_true)

private theorem tile21972 : Holds test 21972 21976 :=
  @tile test 21972 4 (by kernel_check_true)

private theorem tile21976 : Holds test 21976 21980 :=
  @tile test 21976 4 (by kernel_check_true)

private theorem tile21980 : Holds test 21980 21984 :=
  @tile test 21980 4 (by kernel_check_true)

private theorem tile21984 : Holds test 21984 21988 :=
  @tile test 21984 4 (by kernel_check_true)

private theorem tile21988 : Holds test 21988 21992 :=
  @tile test 21988 4 (by kernel_check_true)

private theorem tile21992 : Holds test 21992 21996 :=
  @tile test 21992 4 (by kernel_check_true)

private theorem tile21996 : Holds test 21996 22000 :=
  @tile test 21996 4 (by kernel_check_true)

private theorem tile22000 : Holds test 22000 22004 :=
  @tile test 22000 4 (by kernel_check_true)

private theorem tile22004 : Holds test 22004 22008 :=
  @tile test 22004 4 (by kernel_check_true)

private theorem tile22008 : Holds test 22008 22012 :=
  @tile test 22008 4 (by kernel_check_true)

private theorem tile22012 : Holds test 22012 22016 :=
  @tile test 22012 4 (by kernel_check_true)

theorem rows21760 : Holds test 21760 22016 :=
  (join (join (join (join (join (join tile21760 tile21764) (join tile21768 tile21772)) (join (join tile21776 tile21780) (join tile21784 tile21788))) (join (join (join tile21792 tile21796) (join tile21800 tile21804)) (join (join tile21808 tile21812) (join tile21816 tile21820)))) (join (join (join (join tile21824 tile21828) (join tile21832 tile21836)) (join (join tile21840 tile21844) (join tile21848 tile21852))) (join (join (join tile21856 tile21860) (join tile21864 tile21868)) (join (join tile21872 tile21876) (join tile21880 tile21884))))) (join (join (join (join (join tile21888 tile21892) (join tile21896 tile21900)) (join (join tile21904 tile21908) (join tile21912 tile21916))) (join (join (join tile21920 tile21924) (join tile21928 tile21932)) (join (join tile21936 tile21940) (join tile21944 tile21948)))) (join (join (join (join tile21952 tile21956) (join tile21960 tile21964)) (join (join tile21968 tile21972) (join tile21976 tile21980))) (join (join (join tile21984 tile21988) (join tile21992 tile21996)) (join (join tile22000 tile22004) (join tile22008 tile22012))))))

end Levine.RankThreeLowModel
