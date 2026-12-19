import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile44800 : Holds test 44800 44804 :=
  @tile test 44800 4 (by kernel_check_true)

private theorem tile44804 : Holds test 44804 44808 :=
  @tile test 44804 4 (by kernel_check_true)

private theorem tile44808 : Holds test 44808 44812 :=
  @tile test 44808 4 (by kernel_check_true)

private theorem tile44812 : Holds test 44812 44816 :=
  @tile test 44812 4 (by kernel_check_true)

private theorem tile44816 : Holds test 44816 44820 :=
  @tile test 44816 4 (by kernel_check_true)

private theorem tile44820 : Holds test 44820 44824 :=
  @tile test 44820 4 (by kernel_check_true)

private theorem tile44824 : Holds test 44824 44828 :=
  @tile test 44824 4 (by kernel_check_true)

private theorem tile44828 : Holds test 44828 44832 :=
  @tile test 44828 4 (by kernel_check_true)

private theorem tile44832 : Holds test 44832 44836 :=
  @tile test 44832 4 (by kernel_check_true)

private theorem tile44836 : Holds test 44836 44840 :=
  @tile test 44836 4 (by kernel_check_true)

private theorem tile44840 : Holds test 44840 44844 :=
  @tile test 44840 4 (by kernel_check_true)

private theorem tile44844 : Holds test 44844 44848 :=
  @tile test 44844 4 (by kernel_check_true)

private theorem tile44848 : Holds test 44848 44852 :=
  @tile test 44848 4 (by kernel_check_true)

private theorem tile44852 : Holds test 44852 44856 :=
  @tile test 44852 4 (by kernel_check_true)

private theorem tile44856 : Holds test 44856 44860 :=
  @tile test 44856 4 (by kernel_check_true)

private theorem tile44860 : Holds test 44860 44864 :=
  @tile test 44860 4 (by kernel_check_true)

private theorem tile44864 : Holds test 44864 44868 :=
  @tile test 44864 4 (by kernel_check_true)

private theorem tile44868 : Holds test 44868 44872 :=
  @tile test 44868 4 (by kernel_check_true)

private theorem tile44872 : Holds test 44872 44876 :=
  @tile test 44872 4 (by kernel_check_true)

private theorem tile44876 : Holds test 44876 44880 :=
  @tile test 44876 4 (by kernel_check_true)

private theorem tile44880 : Holds test 44880 44884 :=
  @tile test 44880 4 (by kernel_check_true)

private theorem tile44884 : Holds test 44884 44888 :=
  @tile test 44884 4 (by kernel_check_true)

private theorem tile44888 : Holds test 44888 44892 :=
  @tile test 44888 4 (by kernel_check_true)

private theorem tile44892 : Holds test 44892 44896 :=
  @tile test 44892 4 (by kernel_check_true)

private theorem tile44896 : Holds test 44896 44900 :=
  @tile test 44896 4 (by kernel_check_true)

private theorem tile44900 : Holds test 44900 44904 :=
  @tile test 44900 4 (by kernel_check_true)

private theorem tile44904 : Holds test 44904 44908 :=
  @tile test 44904 4 (by kernel_check_true)

private theorem tile44908 : Holds test 44908 44912 :=
  @tile test 44908 4 (by kernel_check_true)

private theorem tile44912 : Holds test 44912 44916 :=
  @tile test 44912 4 (by kernel_check_true)

private theorem tile44916 : Holds test 44916 44920 :=
  @tile test 44916 4 (by kernel_check_true)

private theorem tile44920 : Holds test 44920 44924 :=
  @tile test 44920 4 (by kernel_check_true)

private theorem tile44924 : Holds test 44924 44928 :=
  @tile test 44924 4 (by kernel_check_true)

private theorem tile44928 : Holds test 44928 44932 :=
  @tile test 44928 4 (by kernel_check_true)

private theorem tile44932 : Holds test 44932 44936 :=
  @tile test 44932 4 (by kernel_check_true)

private theorem tile44936 : Holds test 44936 44940 :=
  @tile test 44936 4 (by kernel_check_true)

private theorem tile44940 : Holds test 44940 44944 :=
  @tile test 44940 4 (by kernel_check_true)

private theorem tile44944 : Holds test 44944 44948 :=
  @tile test 44944 4 (by kernel_check_true)

private theorem tile44948 : Holds test 44948 44952 :=
  @tile test 44948 4 (by kernel_check_true)

private theorem tile44952 : Holds test 44952 44956 :=
  @tile test 44952 4 (by kernel_check_true)

private theorem tile44956 : Holds test 44956 44960 :=
  @tile test 44956 4 (by kernel_check_true)

private theorem tile44960 : Holds test 44960 44964 :=
  @tile test 44960 4 (by kernel_check_true)

private theorem tile44964 : Holds test 44964 44968 :=
  @tile test 44964 4 (by kernel_check_true)

private theorem tile44968 : Holds test 44968 44972 :=
  @tile test 44968 4 (by kernel_check_true)

private theorem tile44972 : Holds test 44972 44976 :=
  @tile test 44972 4 (by kernel_check_true)

private theorem tile44976 : Holds test 44976 44980 :=
  @tile test 44976 4 (by kernel_check_true)

private theorem tile44980 : Holds test 44980 44984 :=
  @tile test 44980 4 (by kernel_check_true)

private theorem tile44984 : Holds test 44984 44988 :=
  @tile test 44984 4 (by kernel_check_true)

private theorem tile44988 : Holds test 44988 44992 :=
  @tile test 44988 4 (by kernel_check_true)

private theorem tile44992 : Holds test 44992 44996 :=
  @tile test 44992 4 (by kernel_check_true)

private theorem tile44996 : Holds test 44996 45000 :=
  @tile test 44996 4 (by kernel_check_true)

private theorem tile45000 : Holds test 45000 45004 :=
  @tile test 45000 4 (by kernel_check_true)

private theorem tile45004 : Holds test 45004 45008 :=
  @tile test 45004 4 (by kernel_check_true)

private theorem tile45008 : Holds test 45008 45012 :=
  @tile test 45008 4 (by kernel_check_true)

private theorem tile45012 : Holds test 45012 45016 :=
  @tile test 45012 4 (by kernel_check_true)

private theorem tile45016 : Holds test 45016 45020 :=
  @tile test 45016 4 (by kernel_check_true)

private theorem tile45020 : Holds test 45020 45024 :=
  @tile test 45020 4 (by kernel_check_true)

private theorem tile45024 : Holds test 45024 45028 :=
  @tile test 45024 4 (by kernel_check_true)

private theorem tile45028 : Holds test 45028 45032 :=
  @tile test 45028 4 (by kernel_check_true)

private theorem tile45032 : Holds test 45032 45036 :=
  @tile test 45032 4 (by kernel_check_true)

private theorem tile45036 : Holds test 45036 45040 :=
  @tile test 45036 4 (by kernel_check_true)

private theorem tile45040 : Holds test 45040 45044 :=
  @tile test 45040 4 (by kernel_check_true)

private theorem tile45044 : Holds test 45044 45048 :=
  @tile test 45044 4 (by kernel_check_true)

private theorem tile45048 : Holds test 45048 45052 :=
  @tile test 45048 4 (by kernel_check_true)

private theorem tile45052 : Holds test 45052 45056 :=
  @tile test 45052 4 (by kernel_check_true)

theorem rows44800 : Holds test 44800 45056 :=
  (join (join (join (join (join (join tile44800 tile44804) (join tile44808 tile44812)) (join (join tile44816 tile44820) (join tile44824 tile44828))) (join (join (join tile44832 tile44836) (join tile44840 tile44844)) (join (join tile44848 tile44852) (join tile44856 tile44860)))) (join (join (join (join tile44864 tile44868) (join tile44872 tile44876)) (join (join tile44880 tile44884) (join tile44888 tile44892))) (join (join (join tile44896 tile44900) (join tile44904 tile44908)) (join (join tile44912 tile44916) (join tile44920 tile44924))))) (join (join (join (join (join tile44928 tile44932) (join tile44936 tile44940)) (join (join tile44944 tile44948) (join tile44952 tile44956))) (join (join (join tile44960 tile44964) (join tile44968 tile44972)) (join (join tile44976 tile44980) (join tile44984 tile44988)))) (join (join (join (join tile44992 tile44996) (join tile45000 tile45004)) (join (join tile45008 tile45012) (join tile45016 tile45020))) (join (join (join tile45024 tile45028) (join tile45032 tile45036)) (join (join tile45040 tile45044) (join tile45048 tile45052))))))

end Levine.RankThreeLowModel
