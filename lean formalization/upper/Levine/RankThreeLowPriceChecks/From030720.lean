import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile30720 : Holds test 30720 30724 :=
  @tile test 30720 4 (by kernel_check_true)

private theorem tile30724 : Holds test 30724 30728 :=
  @tile test 30724 4 (by kernel_check_true)

private theorem tile30728 : Holds test 30728 30732 :=
  @tile test 30728 4 (by kernel_check_true)

private theorem tile30732 : Holds test 30732 30736 :=
  @tile test 30732 4 (by kernel_check_true)

private theorem tile30736 : Holds test 30736 30740 :=
  @tile test 30736 4 (by kernel_check_true)

private theorem tile30740 : Holds test 30740 30744 :=
  @tile test 30740 4 (by kernel_check_true)

private theorem tile30744 : Holds test 30744 30748 :=
  @tile test 30744 4 (by kernel_check_true)

private theorem tile30748 : Holds test 30748 30752 :=
  @tile test 30748 4 (by kernel_check_true)

private theorem tile30752 : Holds test 30752 30756 :=
  @tile test 30752 4 (by kernel_check_true)

private theorem tile30756 : Holds test 30756 30760 :=
  @tile test 30756 4 (by kernel_check_true)

private theorem tile30760 : Holds test 30760 30764 :=
  @tile test 30760 4 (by kernel_check_true)

private theorem tile30764 : Holds test 30764 30768 :=
  @tile test 30764 4 (by kernel_check_true)

private theorem tile30768 : Holds test 30768 30772 :=
  @tile test 30768 4 (by kernel_check_true)

private theorem tile30772 : Holds test 30772 30776 :=
  @tile test 30772 4 (by kernel_check_true)

private theorem tile30776 : Holds test 30776 30780 :=
  @tile test 30776 4 (by kernel_check_true)

private theorem tile30780 : Holds test 30780 30784 :=
  @tile test 30780 4 (by kernel_check_true)

private theorem tile30784 : Holds test 30784 30788 :=
  @tile test 30784 4 (by kernel_check_true)

private theorem tile30788 : Holds test 30788 30792 :=
  @tile test 30788 4 (by kernel_check_true)

private theorem tile30792 : Holds test 30792 30796 :=
  @tile test 30792 4 (by kernel_check_true)

private theorem tile30796 : Holds test 30796 30800 :=
  @tile test 30796 4 (by kernel_check_true)

private theorem tile30800 : Holds test 30800 30804 :=
  @tile test 30800 4 (by kernel_check_true)

private theorem tile30804 : Holds test 30804 30808 :=
  @tile test 30804 4 (by kernel_check_true)

private theorem tile30808 : Holds test 30808 30812 :=
  @tile test 30808 4 (by kernel_check_true)

private theorem tile30812 : Holds test 30812 30816 :=
  @tile test 30812 4 (by kernel_check_true)

private theorem tile30816 : Holds test 30816 30820 :=
  @tile test 30816 4 (by kernel_check_true)

private theorem tile30820 : Holds test 30820 30824 :=
  @tile test 30820 4 (by kernel_check_true)

private theorem tile30824 : Holds test 30824 30828 :=
  @tile test 30824 4 (by kernel_check_true)

private theorem tile30828 : Holds test 30828 30832 :=
  @tile test 30828 4 (by kernel_check_true)

private theorem tile30832 : Holds test 30832 30836 :=
  @tile test 30832 4 (by kernel_check_true)

private theorem tile30836 : Holds test 30836 30840 :=
  @tile test 30836 4 (by kernel_check_true)

private theorem tile30840 : Holds test 30840 30844 :=
  @tile test 30840 4 (by kernel_check_true)

private theorem tile30844 : Holds test 30844 30848 :=
  @tile test 30844 4 (by kernel_check_true)

private theorem tile30848 : Holds test 30848 30852 :=
  @tile test 30848 4 (by kernel_check_true)

private theorem tile30852 : Holds test 30852 30856 :=
  @tile test 30852 4 (by kernel_check_true)

private theorem tile30856 : Holds test 30856 30860 :=
  @tile test 30856 4 (by kernel_check_true)

private theorem tile30860 : Holds test 30860 30864 :=
  @tile test 30860 4 (by kernel_check_true)

private theorem tile30864 : Holds test 30864 30868 :=
  @tile test 30864 4 (by kernel_check_true)

private theorem tile30868 : Holds test 30868 30872 :=
  @tile test 30868 4 (by kernel_check_true)

private theorem tile30872 : Holds test 30872 30876 :=
  @tile test 30872 4 (by kernel_check_true)

private theorem tile30876 : Holds test 30876 30880 :=
  @tile test 30876 4 (by kernel_check_true)

private theorem tile30880 : Holds test 30880 30884 :=
  @tile test 30880 4 (by kernel_check_true)

private theorem tile30884 : Holds test 30884 30888 :=
  @tile test 30884 4 (by kernel_check_true)

private theorem tile30888 : Holds test 30888 30892 :=
  @tile test 30888 4 (by kernel_check_true)

private theorem tile30892 : Holds test 30892 30896 :=
  @tile test 30892 4 (by kernel_check_true)

private theorem tile30896 : Holds test 30896 30900 :=
  @tile test 30896 4 (by kernel_check_true)

private theorem tile30900 : Holds test 30900 30904 :=
  @tile test 30900 4 (by kernel_check_true)

private theorem tile30904 : Holds test 30904 30908 :=
  @tile test 30904 4 (by kernel_check_true)

private theorem tile30908 : Holds test 30908 30912 :=
  @tile test 30908 4 (by kernel_check_true)

private theorem tile30912 : Holds test 30912 30916 :=
  @tile test 30912 4 (by kernel_check_true)

private theorem tile30916 : Holds test 30916 30920 :=
  @tile test 30916 4 (by kernel_check_true)

private theorem tile30920 : Holds test 30920 30924 :=
  @tile test 30920 4 (by kernel_check_true)

private theorem tile30924 : Holds test 30924 30928 :=
  @tile test 30924 4 (by kernel_check_true)

private theorem tile30928 : Holds test 30928 30932 :=
  @tile test 30928 4 (by kernel_check_true)

private theorem tile30932 : Holds test 30932 30936 :=
  @tile test 30932 4 (by kernel_check_true)

private theorem tile30936 : Holds test 30936 30940 :=
  @tile test 30936 4 (by kernel_check_true)

private theorem tile30940 : Holds test 30940 30944 :=
  @tile test 30940 4 (by kernel_check_true)

private theorem tile30944 : Holds test 30944 30948 :=
  @tile test 30944 4 (by kernel_check_true)

private theorem tile30948 : Holds test 30948 30952 :=
  @tile test 30948 4 (by kernel_check_true)

private theorem tile30952 : Holds test 30952 30956 :=
  @tile test 30952 4 (by kernel_check_true)

private theorem tile30956 : Holds test 30956 30960 :=
  @tile test 30956 4 (by kernel_check_true)

private theorem tile30960 : Holds test 30960 30964 :=
  @tile test 30960 4 (by kernel_check_true)

private theorem tile30964 : Holds test 30964 30968 :=
  @tile test 30964 4 (by kernel_check_true)

private theorem tile30968 : Holds test 30968 30972 :=
  @tile test 30968 4 (by kernel_check_true)

private theorem tile30972 : Holds test 30972 30976 :=
  @tile test 30972 4 (by kernel_check_true)

theorem rows30720 : Holds test 30720 30976 :=
  (join (join (join (join (join (join tile30720 tile30724) (join tile30728 tile30732)) (join (join tile30736 tile30740) (join tile30744 tile30748))) (join (join (join tile30752 tile30756) (join tile30760 tile30764)) (join (join tile30768 tile30772) (join tile30776 tile30780)))) (join (join (join (join tile30784 tile30788) (join tile30792 tile30796)) (join (join tile30800 tile30804) (join tile30808 tile30812))) (join (join (join tile30816 tile30820) (join tile30824 tile30828)) (join (join tile30832 tile30836) (join tile30840 tile30844))))) (join (join (join (join (join tile30848 tile30852) (join tile30856 tile30860)) (join (join tile30864 tile30868) (join tile30872 tile30876))) (join (join (join tile30880 tile30884) (join tile30888 tile30892)) (join (join tile30896 tile30900) (join tile30904 tile30908)))) (join (join (join (join tile30912 tile30916) (join tile30920 tile30924)) (join (join tile30928 tile30932) (join tile30936 tile30940))) (join (join (join tile30944 tile30948) (join tile30952 tile30956)) (join (join tile30960 tile30964) (join tile30968 tile30972))))))

end Levine.RankThreeLowModel
