import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile42752 : Holds test 42752 42756 :=
  @tile test 42752 4 (by kernel_check_true)

private theorem tile42756 : Holds test 42756 42760 :=
  @tile test 42756 4 (by kernel_check_true)

private theorem tile42760 : Holds test 42760 42764 :=
  @tile test 42760 4 (by kernel_check_true)

private theorem tile42764 : Holds test 42764 42768 :=
  @tile test 42764 4 (by kernel_check_true)

private theorem tile42768 : Holds test 42768 42772 :=
  @tile test 42768 4 (by kernel_check_true)

private theorem tile42772 : Holds test 42772 42776 :=
  @tile test 42772 4 (by kernel_check_true)

private theorem tile42776 : Holds test 42776 42780 :=
  @tile test 42776 4 (by kernel_check_true)

private theorem tile42780 : Holds test 42780 42784 :=
  @tile test 42780 4 (by kernel_check_true)

private theorem tile42784 : Holds test 42784 42788 :=
  @tile test 42784 4 (by kernel_check_true)

private theorem tile42788 : Holds test 42788 42792 :=
  @tile test 42788 4 (by kernel_check_true)

private theorem tile42792 : Holds test 42792 42796 :=
  @tile test 42792 4 (by kernel_check_true)

private theorem tile42796 : Holds test 42796 42800 :=
  @tile test 42796 4 (by kernel_check_true)

private theorem tile42800 : Holds test 42800 42804 :=
  @tile test 42800 4 (by kernel_check_true)

private theorem tile42804 : Holds test 42804 42808 :=
  @tile test 42804 4 (by kernel_check_true)

private theorem tile42808 : Holds test 42808 42812 :=
  @tile test 42808 4 (by kernel_check_true)

private theorem tile42812 : Holds test 42812 42816 :=
  @tile test 42812 4 (by kernel_check_true)

private theorem tile42816 : Holds test 42816 42820 :=
  @tile test 42816 4 (by kernel_check_true)

private theorem tile42820 : Holds test 42820 42824 :=
  @tile test 42820 4 (by kernel_check_true)

private theorem tile42824 : Holds test 42824 42828 :=
  @tile test 42824 4 (by kernel_check_true)

private theorem tile42828 : Holds test 42828 42832 :=
  @tile test 42828 4 (by kernel_check_true)

private theorem tile42832 : Holds test 42832 42836 :=
  @tile test 42832 4 (by kernel_check_true)

private theorem tile42836 : Holds test 42836 42840 :=
  @tile test 42836 4 (by kernel_check_true)

private theorem tile42840 : Holds test 42840 42844 :=
  @tile test 42840 4 (by kernel_check_true)

private theorem tile42844 : Holds test 42844 42848 :=
  @tile test 42844 4 (by kernel_check_true)

private theorem tile42848 : Holds test 42848 42852 :=
  @tile test 42848 4 (by kernel_check_true)

private theorem tile42852 : Holds test 42852 42856 :=
  @tile test 42852 4 (by kernel_check_true)

private theorem tile42856 : Holds test 42856 42860 :=
  @tile test 42856 4 (by kernel_check_true)

private theorem tile42860 : Holds test 42860 42864 :=
  @tile test 42860 4 (by kernel_check_true)

private theorem tile42864 : Holds test 42864 42868 :=
  @tile test 42864 4 (by kernel_check_true)

private theorem tile42868 : Holds test 42868 42872 :=
  @tile test 42868 4 (by kernel_check_true)

private theorem tile42872 : Holds test 42872 42876 :=
  @tile test 42872 4 (by kernel_check_true)

private theorem tile42876 : Holds test 42876 42880 :=
  @tile test 42876 4 (by kernel_check_true)

private theorem tile42880 : Holds test 42880 42884 :=
  @tile test 42880 4 (by kernel_check_true)

private theorem tile42884 : Holds test 42884 42888 :=
  @tile test 42884 4 (by kernel_check_true)

private theorem tile42888 : Holds test 42888 42892 :=
  @tile test 42888 4 (by kernel_check_true)

private theorem tile42892 : Holds test 42892 42896 :=
  @tile test 42892 4 (by kernel_check_true)

private theorem tile42896 : Holds test 42896 42900 :=
  @tile test 42896 4 (by kernel_check_true)

private theorem tile42900 : Holds test 42900 42904 :=
  @tile test 42900 4 (by kernel_check_true)

private theorem tile42904 : Holds test 42904 42908 :=
  @tile test 42904 4 (by kernel_check_true)

private theorem tile42908 : Holds test 42908 42912 :=
  @tile test 42908 4 (by kernel_check_true)

private theorem tile42912 : Holds test 42912 42916 :=
  @tile test 42912 4 (by kernel_check_true)

private theorem tile42916 : Holds test 42916 42920 :=
  @tile test 42916 4 (by kernel_check_true)

private theorem tile42920 : Holds test 42920 42924 :=
  @tile test 42920 4 (by kernel_check_true)

private theorem tile42924 : Holds test 42924 42928 :=
  @tile test 42924 4 (by kernel_check_true)

private theorem tile42928 : Holds test 42928 42932 :=
  @tile test 42928 4 (by kernel_check_true)

private theorem tile42932 : Holds test 42932 42936 :=
  @tile test 42932 4 (by kernel_check_true)

private theorem tile42936 : Holds test 42936 42940 :=
  @tile test 42936 4 (by kernel_check_true)

private theorem tile42940 : Holds test 42940 42944 :=
  @tile test 42940 4 (by kernel_check_true)

private theorem tile42944 : Holds test 42944 42948 :=
  @tile test 42944 4 (by kernel_check_true)

private theorem tile42948 : Holds test 42948 42952 :=
  @tile test 42948 4 (by kernel_check_true)

private theorem tile42952 : Holds test 42952 42956 :=
  @tile test 42952 4 (by kernel_check_true)

private theorem tile42956 : Holds test 42956 42960 :=
  @tile test 42956 4 (by kernel_check_true)

private theorem tile42960 : Holds test 42960 42964 :=
  @tile test 42960 4 (by kernel_check_true)

private theorem tile42964 : Holds test 42964 42968 :=
  @tile test 42964 4 (by kernel_check_true)

private theorem tile42968 : Holds test 42968 42972 :=
  @tile test 42968 4 (by kernel_check_true)

private theorem tile42972 : Holds test 42972 42976 :=
  @tile test 42972 4 (by kernel_check_true)

private theorem tile42976 : Holds test 42976 42980 :=
  @tile test 42976 4 (by kernel_check_true)

private theorem tile42980 : Holds test 42980 42984 :=
  @tile test 42980 4 (by kernel_check_true)

private theorem tile42984 : Holds test 42984 42988 :=
  @tile test 42984 4 (by kernel_check_true)

private theorem tile42988 : Holds test 42988 42992 :=
  @tile test 42988 4 (by kernel_check_true)

private theorem tile42992 : Holds test 42992 42996 :=
  @tile test 42992 4 (by kernel_check_true)

private theorem tile42996 : Holds test 42996 43000 :=
  @tile test 42996 4 (by kernel_check_true)

private theorem tile43000 : Holds test 43000 43004 :=
  @tile test 43000 4 (by kernel_check_true)

private theorem tile43004 : Holds test 43004 43008 :=
  @tile test 43004 4 (by kernel_check_true)

theorem rows42752 : Holds test 42752 43008 :=
  (join (join (join (join (join (join tile42752 tile42756) (join tile42760 tile42764)) (join (join tile42768 tile42772) (join tile42776 tile42780))) (join (join (join tile42784 tile42788) (join tile42792 tile42796)) (join (join tile42800 tile42804) (join tile42808 tile42812)))) (join (join (join (join tile42816 tile42820) (join tile42824 tile42828)) (join (join tile42832 tile42836) (join tile42840 tile42844))) (join (join (join tile42848 tile42852) (join tile42856 tile42860)) (join (join tile42864 tile42868) (join tile42872 tile42876))))) (join (join (join (join (join tile42880 tile42884) (join tile42888 tile42892)) (join (join tile42896 tile42900) (join tile42904 tile42908))) (join (join (join tile42912 tile42916) (join tile42920 tile42924)) (join (join tile42928 tile42932) (join tile42936 tile42940)))) (join (join (join (join tile42944 tile42948) (join tile42952 tile42956)) (join (join tile42960 tile42964) (join tile42968 tile42972))) (join (join (join tile42976 tile42980) (join tile42984 tile42988)) (join (join tile42992 tile42996) (join tile43000 tile43004))))))

end Levine.RankThreeLowModel
