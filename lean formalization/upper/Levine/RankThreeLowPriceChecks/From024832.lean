import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile24832 : Holds test 24832 24836 :=
  @tile test 24832 4 (by kernel_check_true)

private theorem tile24836 : Holds test 24836 24840 :=
  @tile test 24836 4 (by kernel_check_true)

private theorem tile24840 : Holds test 24840 24844 :=
  @tile test 24840 4 (by kernel_check_true)

private theorem tile24844 : Holds test 24844 24848 :=
  @tile test 24844 4 (by kernel_check_true)

private theorem tile24848 : Holds test 24848 24852 :=
  @tile test 24848 4 (by kernel_check_true)

private theorem tile24852 : Holds test 24852 24856 :=
  @tile test 24852 4 (by kernel_check_true)

private theorem tile24856 : Holds test 24856 24860 :=
  @tile test 24856 4 (by kernel_check_true)

private theorem tile24860 : Holds test 24860 24864 :=
  @tile test 24860 4 (by kernel_check_true)

private theorem tile24864 : Holds test 24864 24868 :=
  @tile test 24864 4 (by kernel_check_true)

private theorem tile24868 : Holds test 24868 24872 :=
  @tile test 24868 4 (by kernel_check_true)

private theorem tile24872 : Holds test 24872 24876 :=
  @tile test 24872 4 (by kernel_check_true)

private theorem tile24876 : Holds test 24876 24880 :=
  @tile test 24876 4 (by kernel_check_true)

private theorem tile24880 : Holds test 24880 24884 :=
  @tile test 24880 4 (by kernel_check_true)

private theorem tile24884 : Holds test 24884 24888 :=
  @tile test 24884 4 (by kernel_check_true)

private theorem tile24888 : Holds test 24888 24892 :=
  @tile test 24888 4 (by kernel_check_true)

private theorem tile24892 : Holds test 24892 24896 :=
  @tile test 24892 4 (by kernel_check_true)

private theorem tile24896 : Holds test 24896 24900 :=
  @tile test 24896 4 (by kernel_check_true)

private theorem tile24900 : Holds test 24900 24904 :=
  @tile test 24900 4 (by kernel_check_true)

private theorem tile24904 : Holds test 24904 24908 :=
  @tile test 24904 4 (by kernel_check_true)

private theorem tile24908 : Holds test 24908 24912 :=
  @tile test 24908 4 (by kernel_check_true)

private theorem tile24912 : Holds test 24912 24916 :=
  @tile test 24912 4 (by kernel_check_true)

private theorem tile24916 : Holds test 24916 24920 :=
  @tile test 24916 4 (by kernel_check_true)

private theorem tile24920 : Holds test 24920 24924 :=
  @tile test 24920 4 (by kernel_check_true)

private theorem tile24924 : Holds test 24924 24928 :=
  @tile test 24924 4 (by kernel_check_true)

private theorem tile24928 : Holds test 24928 24932 :=
  @tile test 24928 4 (by kernel_check_true)

private theorem tile24932 : Holds test 24932 24936 :=
  @tile test 24932 4 (by kernel_check_true)

private theorem tile24936 : Holds test 24936 24940 :=
  @tile test 24936 4 (by kernel_check_true)

private theorem tile24940 : Holds test 24940 24944 :=
  @tile test 24940 4 (by kernel_check_true)

private theorem tile24944 : Holds test 24944 24948 :=
  @tile test 24944 4 (by kernel_check_true)

private theorem tile24948 : Holds test 24948 24952 :=
  @tile test 24948 4 (by kernel_check_true)

private theorem tile24952 : Holds test 24952 24956 :=
  @tile test 24952 4 (by kernel_check_true)

private theorem tile24956 : Holds test 24956 24960 :=
  @tile test 24956 4 (by kernel_check_true)

private theorem tile24960 : Holds test 24960 24964 :=
  @tile test 24960 4 (by kernel_check_true)

private theorem tile24964 : Holds test 24964 24968 :=
  @tile test 24964 4 (by kernel_check_true)

private theorem tile24968 : Holds test 24968 24972 :=
  @tile test 24968 4 (by kernel_check_true)

private theorem tile24972 : Holds test 24972 24976 :=
  @tile test 24972 4 (by kernel_check_true)

private theorem tile24976 : Holds test 24976 24980 :=
  @tile test 24976 4 (by kernel_check_true)

private theorem tile24980 : Holds test 24980 24984 :=
  @tile test 24980 4 (by kernel_check_true)

private theorem tile24984 : Holds test 24984 24988 :=
  @tile test 24984 4 (by kernel_check_true)

private theorem tile24988 : Holds test 24988 24992 :=
  @tile test 24988 4 (by kernel_check_true)

private theorem tile24992 : Holds test 24992 24996 :=
  @tile test 24992 4 (by kernel_check_true)

private theorem tile24996 : Holds test 24996 25000 :=
  @tile test 24996 4 (by kernel_check_true)

private theorem tile25000 : Holds test 25000 25004 :=
  @tile test 25000 4 (by kernel_check_true)

private theorem tile25004 : Holds test 25004 25008 :=
  @tile test 25004 4 (by kernel_check_true)

private theorem tile25008 : Holds test 25008 25012 :=
  @tile test 25008 4 (by kernel_check_true)

private theorem tile25012 : Holds test 25012 25016 :=
  @tile test 25012 4 (by kernel_check_true)

private theorem tile25016 : Holds test 25016 25020 :=
  @tile test 25016 4 (by kernel_check_true)

private theorem tile25020 : Holds test 25020 25024 :=
  @tile test 25020 4 (by kernel_check_true)

private theorem tile25024 : Holds test 25024 25028 :=
  @tile test 25024 4 (by kernel_check_true)

private theorem tile25028 : Holds test 25028 25032 :=
  @tile test 25028 4 (by kernel_check_true)

private theorem tile25032 : Holds test 25032 25036 :=
  @tile test 25032 4 (by kernel_check_true)

private theorem tile25036 : Holds test 25036 25040 :=
  @tile test 25036 4 (by kernel_check_true)

private theorem tile25040 : Holds test 25040 25044 :=
  @tile test 25040 4 (by kernel_check_true)

private theorem tile25044 : Holds test 25044 25048 :=
  @tile test 25044 4 (by kernel_check_true)

private theorem tile25048 : Holds test 25048 25052 :=
  @tile test 25048 4 (by kernel_check_true)

private theorem tile25052 : Holds test 25052 25056 :=
  @tile test 25052 4 (by kernel_check_true)

private theorem tile25056 : Holds test 25056 25060 :=
  @tile test 25056 4 (by kernel_check_true)

private theorem tile25060 : Holds test 25060 25064 :=
  @tile test 25060 4 (by kernel_check_true)

private theorem tile25064 : Holds test 25064 25068 :=
  @tile test 25064 4 (by kernel_check_true)

private theorem tile25068 : Holds test 25068 25072 :=
  @tile test 25068 4 (by kernel_check_true)

private theorem tile25072 : Holds test 25072 25076 :=
  @tile test 25072 4 (by kernel_check_true)

private theorem tile25076 : Holds test 25076 25080 :=
  @tile test 25076 4 (by kernel_check_true)

private theorem tile25080 : Holds test 25080 25084 :=
  @tile test 25080 4 (by kernel_check_true)

private theorem tile25084 : Holds test 25084 25088 :=
  @tile test 25084 4 (by kernel_check_true)

theorem rows24832 : Holds test 24832 25088 :=
  (join (join (join (join (join (join tile24832 tile24836) (join tile24840 tile24844)) (join (join tile24848 tile24852) (join tile24856 tile24860))) (join (join (join tile24864 tile24868) (join tile24872 tile24876)) (join (join tile24880 tile24884) (join tile24888 tile24892)))) (join (join (join (join tile24896 tile24900) (join tile24904 tile24908)) (join (join tile24912 tile24916) (join tile24920 tile24924))) (join (join (join tile24928 tile24932) (join tile24936 tile24940)) (join (join tile24944 tile24948) (join tile24952 tile24956))))) (join (join (join (join (join tile24960 tile24964) (join tile24968 tile24972)) (join (join tile24976 tile24980) (join tile24984 tile24988))) (join (join (join tile24992 tile24996) (join tile25000 tile25004)) (join (join tile25008 tile25012) (join tile25016 tile25020)))) (join (join (join (join tile25024 tile25028) (join tile25032 tile25036)) (join (join tile25040 tile25044) (join tile25048 tile25052))) (join (join (join tile25056 tile25060) (join tile25064 tile25068)) (join (join tile25072 tile25076) (join tile25080 tile25084))))))

end Levine.RankThreeLowModel
