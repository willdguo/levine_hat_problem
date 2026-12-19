import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile33792 : Holds test 33792 33796 :=
  @tile test 33792 4 (by kernel_check_true)

private theorem tile33796 : Holds test 33796 33800 :=
  @tile test 33796 4 (by kernel_check_true)

private theorem tile33800 : Holds test 33800 33804 :=
  @tile test 33800 4 (by kernel_check_true)

private theorem tile33804 : Holds test 33804 33808 :=
  @tile test 33804 4 (by kernel_check_true)

private theorem tile33808 : Holds test 33808 33812 :=
  @tile test 33808 4 (by kernel_check_true)

private theorem tile33812 : Holds test 33812 33816 :=
  @tile test 33812 4 (by kernel_check_true)

private theorem tile33816 : Holds test 33816 33820 :=
  @tile test 33816 4 (by kernel_check_true)

private theorem tile33820 : Holds test 33820 33824 :=
  @tile test 33820 4 (by kernel_check_true)

private theorem tile33824 : Holds test 33824 33828 :=
  @tile test 33824 4 (by kernel_check_true)

private theorem tile33828 : Holds test 33828 33832 :=
  @tile test 33828 4 (by kernel_check_true)

private theorem tile33832 : Holds test 33832 33836 :=
  @tile test 33832 4 (by kernel_check_true)

private theorem tile33836 : Holds test 33836 33840 :=
  @tile test 33836 4 (by kernel_check_true)

private theorem tile33840 : Holds test 33840 33844 :=
  @tile test 33840 4 (by kernel_check_true)

private theorem tile33844 : Holds test 33844 33848 :=
  @tile test 33844 4 (by kernel_check_true)

private theorem tile33848 : Holds test 33848 33852 :=
  @tile test 33848 4 (by kernel_check_true)

private theorem tile33852 : Holds test 33852 33856 :=
  @tile test 33852 4 (by kernel_check_true)

private theorem tile33856 : Holds test 33856 33860 :=
  @tile test 33856 4 (by kernel_check_true)

private theorem tile33860 : Holds test 33860 33864 :=
  @tile test 33860 4 (by kernel_check_true)

private theorem tile33864 : Holds test 33864 33868 :=
  @tile test 33864 4 (by kernel_check_true)

private theorem tile33868 : Holds test 33868 33872 :=
  @tile test 33868 4 (by kernel_check_true)

private theorem tile33872 : Holds test 33872 33876 :=
  @tile test 33872 4 (by kernel_check_true)

private theorem tile33876 : Holds test 33876 33880 :=
  @tile test 33876 4 (by kernel_check_true)

private theorem tile33880 : Holds test 33880 33884 :=
  @tile test 33880 4 (by kernel_check_true)

private theorem tile33884 : Holds test 33884 33888 :=
  @tile test 33884 4 (by kernel_check_true)

private theorem tile33888 : Holds test 33888 33892 :=
  @tile test 33888 4 (by kernel_check_true)

private theorem tile33892 : Holds test 33892 33896 :=
  @tile test 33892 4 (by kernel_check_true)

private theorem tile33896 : Holds test 33896 33900 :=
  @tile test 33896 4 (by kernel_check_true)

private theorem tile33900 : Holds test 33900 33904 :=
  @tile test 33900 4 (by kernel_check_true)

private theorem tile33904 : Holds test 33904 33908 :=
  @tile test 33904 4 (by kernel_check_true)

private theorem tile33908 : Holds test 33908 33912 :=
  @tile test 33908 4 (by kernel_check_true)

private theorem tile33912 : Holds test 33912 33916 :=
  @tile test 33912 4 (by kernel_check_true)

private theorem tile33916 : Holds test 33916 33920 :=
  @tile test 33916 4 (by kernel_check_true)

private theorem tile33920 : Holds test 33920 33924 :=
  @tile test 33920 4 (by kernel_check_true)

private theorem tile33924 : Holds test 33924 33928 :=
  @tile test 33924 4 (by kernel_check_true)

private theorem tile33928 : Holds test 33928 33932 :=
  @tile test 33928 4 (by kernel_check_true)

private theorem tile33932 : Holds test 33932 33936 :=
  @tile test 33932 4 (by kernel_check_true)

private theorem tile33936 : Holds test 33936 33940 :=
  @tile test 33936 4 (by kernel_check_true)

private theorem tile33940 : Holds test 33940 33944 :=
  @tile test 33940 4 (by kernel_check_true)

private theorem tile33944 : Holds test 33944 33948 :=
  @tile test 33944 4 (by kernel_check_true)

private theorem tile33948 : Holds test 33948 33952 :=
  @tile test 33948 4 (by kernel_check_true)

private theorem tile33952 : Holds test 33952 33956 :=
  @tile test 33952 4 (by kernel_check_true)

private theorem tile33956 : Holds test 33956 33960 :=
  @tile test 33956 4 (by kernel_check_true)

private theorem tile33960 : Holds test 33960 33964 :=
  @tile test 33960 4 (by kernel_check_true)

private theorem tile33964 : Holds test 33964 33968 :=
  @tile test 33964 4 (by kernel_check_true)

private theorem tile33968 : Holds test 33968 33972 :=
  @tile test 33968 4 (by kernel_check_true)

private theorem tile33972 : Holds test 33972 33976 :=
  @tile test 33972 4 (by kernel_check_true)

private theorem tile33976 : Holds test 33976 33980 :=
  @tile test 33976 4 (by kernel_check_true)

private theorem tile33980 : Holds test 33980 33984 :=
  @tile test 33980 4 (by kernel_check_true)

private theorem tile33984 : Holds test 33984 33988 :=
  @tile test 33984 4 (by kernel_check_true)

private theorem tile33988 : Holds test 33988 33992 :=
  @tile test 33988 4 (by kernel_check_true)

private theorem tile33992 : Holds test 33992 33996 :=
  @tile test 33992 4 (by kernel_check_true)

private theorem tile33996 : Holds test 33996 34000 :=
  @tile test 33996 4 (by kernel_check_true)

private theorem tile34000 : Holds test 34000 34004 :=
  @tile test 34000 4 (by kernel_check_true)

private theorem tile34004 : Holds test 34004 34008 :=
  @tile test 34004 4 (by kernel_check_true)

private theorem tile34008 : Holds test 34008 34012 :=
  @tile test 34008 4 (by kernel_check_true)

private theorem tile34012 : Holds test 34012 34016 :=
  @tile test 34012 4 (by kernel_check_true)

private theorem tile34016 : Holds test 34016 34020 :=
  @tile test 34016 4 (by kernel_check_true)

private theorem tile34020 : Holds test 34020 34024 :=
  @tile test 34020 4 (by kernel_check_true)

private theorem tile34024 : Holds test 34024 34028 :=
  @tile test 34024 4 (by kernel_check_true)

private theorem tile34028 : Holds test 34028 34032 :=
  @tile test 34028 4 (by kernel_check_true)

private theorem tile34032 : Holds test 34032 34036 :=
  @tile test 34032 4 (by kernel_check_true)

private theorem tile34036 : Holds test 34036 34040 :=
  @tile test 34036 4 (by kernel_check_true)

private theorem tile34040 : Holds test 34040 34044 :=
  @tile test 34040 4 (by kernel_check_true)

private theorem tile34044 : Holds test 34044 34048 :=
  @tile test 34044 4 (by kernel_check_true)

theorem rows33792 : Holds test 33792 34048 :=
  (join (join (join (join (join (join tile33792 tile33796) (join tile33800 tile33804)) (join (join tile33808 tile33812) (join tile33816 tile33820))) (join (join (join tile33824 tile33828) (join tile33832 tile33836)) (join (join tile33840 tile33844) (join tile33848 tile33852)))) (join (join (join (join tile33856 tile33860) (join tile33864 tile33868)) (join (join tile33872 tile33876) (join tile33880 tile33884))) (join (join (join tile33888 tile33892) (join tile33896 tile33900)) (join (join tile33904 tile33908) (join tile33912 tile33916))))) (join (join (join (join (join tile33920 tile33924) (join tile33928 tile33932)) (join (join tile33936 tile33940) (join tile33944 tile33948))) (join (join (join tile33952 tile33956) (join tile33960 tile33964)) (join (join tile33968 tile33972) (join tile33976 tile33980)))) (join (join (join (join tile33984 tile33988) (join tile33992 tile33996)) (join (join tile34000 tile34004) (join tile34008 tile34012))) (join (join (join tile34016 tile34020) (join tile34024 tile34028)) (join (join tile34032 tile34036) (join tile34040 tile34044))))))

end Levine.RankThreeLowModel
