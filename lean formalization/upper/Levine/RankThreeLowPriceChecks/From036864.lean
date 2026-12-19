import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile36864 : Holds test 36864 36868 :=
  @tile test 36864 4 (by kernel_check_true)

private theorem tile36868 : Holds test 36868 36872 :=
  @tile test 36868 4 (by kernel_check_true)

private theorem tile36872 : Holds test 36872 36876 :=
  @tile test 36872 4 (by kernel_check_true)

private theorem tile36876 : Holds test 36876 36880 :=
  @tile test 36876 4 (by kernel_check_true)

private theorem tile36880 : Holds test 36880 36884 :=
  @tile test 36880 4 (by kernel_check_true)

private theorem tile36884 : Holds test 36884 36888 :=
  @tile test 36884 4 (by kernel_check_true)

private theorem tile36888 : Holds test 36888 36892 :=
  @tile test 36888 4 (by kernel_check_true)

private theorem tile36892 : Holds test 36892 36896 :=
  @tile test 36892 4 (by kernel_check_true)

private theorem tile36896 : Holds test 36896 36900 :=
  @tile test 36896 4 (by kernel_check_true)

private theorem tile36900 : Holds test 36900 36904 :=
  @tile test 36900 4 (by kernel_check_true)

private theorem tile36904 : Holds test 36904 36908 :=
  @tile test 36904 4 (by kernel_check_true)

private theorem tile36908 : Holds test 36908 36912 :=
  @tile test 36908 4 (by kernel_check_true)

private theorem tile36912 : Holds test 36912 36916 :=
  @tile test 36912 4 (by kernel_check_true)

private theorem tile36916 : Holds test 36916 36920 :=
  @tile test 36916 4 (by kernel_check_true)

private theorem tile36920 : Holds test 36920 36924 :=
  @tile test 36920 4 (by kernel_check_true)

private theorem tile36924 : Holds test 36924 36928 :=
  @tile test 36924 4 (by kernel_check_true)

private theorem tile36928 : Holds test 36928 36932 :=
  @tile test 36928 4 (by kernel_check_true)

private theorem tile36932 : Holds test 36932 36936 :=
  @tile test 36932 4 (by kernel_check_true)

private theorem tile36936 : Holds test 36936 36940 :=
  @tile test 36936 4 (by kernel_check_true)

private theorem tile36940 : Holds test 36940 36944 :=
  @tile test 36940 4 (by kernel_check_true)

private theorem tile36944 : Holds test 36944 36948 :=
  @tile test 36944 4 (by kernel_check_true)

private theorem tile36948 : Holds test 36948 36952 :=
  @tile test 36948 4 (by kernel_check_true)

private theorem tile36952 : Holds test 36952 36956 :=
  @tile test 36952 4 (by kernel_check_true)

private theorem tile36956 : Holds test 36956 36960 :=
  @tile test 36956 4 (by kernel_check_true)

private theorem tile36960 : Holds test 36960 36964 :=
  @tile test 36960 4 (by kernel_check_true)

private theorem tile36964 : Holds test 36964 36968 :=
  @tile test 36964 4 (by kernel_check_true)

private theorem tile36968 : Holds test 36968 36972 :=
  @tile test 36968 4 (by kernel_check_true)

private theorem tile36972 : Holds test 36972 36976 :=
  @tile test 36972 4 (by kernel_check_true)

private theorem tile36976 : Holds test 36976 36980 :=
  @tile test 36976 4 (by kernel_check_true)

private theorem tile36980 : Holds test 36980 36984 :=
  @tile test 36980 4 (by kernel_check_true)

private theorem tile36984 : Holds test 36984 36988 :=
  @tile test 36984 4 (by kernel_check_true)

private theorem tile36988 : Holds test 36988 36992 :=
  @tile test 36988 4 (by kernel_check_true)

private theorem tile36992 : Holds test 36992 36996 :=
  @tile test 36992 4 (by kernel_check_true)

private theorem tile36996 : Holds test 36996 37000 :=
  @tile test 36996 4 (by kernel_check_true)

private theorem tile37000 : Holds test 37000 37004 :=
  @tile test 37000 4 (by kernel_check_true)

private theorem tile37004 : Holds test 37004 37008 :=
  @tile test 37004 4 (by kernel_check_true)

private theorem tile37008 : Holds test 37008 37012 :=
  @tile test 37008 4 (by kernel_check_true)

private theorem tile37012 : Holds test 37012 37016 :=
  @tile test 37012 4 (by kernel_check_true)

private theorem tile37016 : Holds test 37016 37020 :=
  @tile test 37016 4 (by kernel_check_true)

private theorem tile37020 : Holds test 37020 37024 :=
  @tile test 37020 4 (by kernel_check_true)

private theorem tile37024 : Holds test 37024 37028 :=
  @tile test 37024 4 (by kernel_check_true)

private theorem tile37028 : Holds test 37028 37032 :=
  @tile test 37028 4 (by kernel_check_true)

private theorem tile37032 : Holds test 37032 37036 :=
  @tile test 37032 4 (by kernel_check_true)

private theorem tile37036 : Holds test 37036 37040 :=
  @tile test 37036 4 (by kernel_check_true)

private theorem tile37040 : Holds test 37040 37044 :=
  @tile test 37040 4 (by kernel_check_true)

private theorem tile37044 : Holds test 37044 37048 :=
  @tile test 37044 4 (by kernel_check_true)

private theorem tile37048 : Holds test 37048 37052 :=
  @tile test 37048 4 (by kernel_check_true)

private theorem tile37052 : Holds test 37052 37056 :=
  @tile test 37052 4 (by kernel_check_true)

private theorem tile37056 : Holds test 37056 37060 :=
  @tile test 37056 4 (by kernel_check_true)

private theorem tile37060 : Holds test 37060 37064 :=
  @tile test 37060 4 (by kernel_check_true)

private theorem tile37064 : Holds test 37064 37068 :=
  @tile test 37064 4 (by kernel_check_true)

private theorem tile37068 : Holds test 37068 37072 :=
  @tile test 37068 4 (by kernel_check_true)

private theorem tile37072 : Holds test 37072 37076 :=
  @tile test 37072 4 (by kernel_check_true)

private theorem tile37076 : Holds test 37076 37080 :=
  @tile test 37076 4 (by kernel_check_true)

private theorem tile37080 : Holds test 37080 37084 :=
  @tile test 37080 4 (by kernel_check_true)

private theorem tile37084 : Holds test 37084 37088 :=
  @tile test 37084 4 (by kernel_check_true)

private theorem tile37088 : Holds test 37088 37092 :=
  @tile test 37088 4 (by kernel_check_true)

private theorem tile37092 : Holds test 37092 37096 :=
  @tile test 37092 4 (by kernel_check_true)

private theorem tile37096 : Holds test 37096 37100 :=
  @tile test 37096 4 (by kernel_check_true)

private theorem tile37100 : Holds test 37100 37104 :=
  @tile test 37100 4 (by kernel_check_true)

private theorem tile37104 : Holds test 37104 37108 :=
  @tile test 37104 4 (by kernel_check_true)

private theorem tile37108 : Holds test 37108 37112 :=
  @tile test 37108 4 (by kernel_check_true)

private theorem tile37112 : Holds test 37112 37116 :=
  @tile test 37112 4 (by kernel_check_true)

private theorem tile37116 : Holds test 37116 37120 :=
  @tile test 37116 4 (by kernel_check_true)

theorem rows36864 : Holds test 36864 37120 :=
  (join (join (join (join (join (join tile36864 tile36868) (join tile36872 tile36876)) (join (join tile36880 tile36884) (join tile36888 tile36892))) (join (join (join tile36896 tile36900) (join tile36904 tile36908)) (join (join tile36912 tile36916) (join tile36920 tile36924)))) (join (join (join (join tile36928 tile36932) (join tile36936 tile36940)) (join (join tile36944 tile36948) (join tile36952 tile36956))) (join (join (join tile36960 tile36964) (join tile36968 tile36972)) (join (join tile36976 tile36980) (join tile36984 tile36988))))) (join (join (join (join (join tile36992 tile36996) (join tile37000 tile37004)) (join (join tile37008 tile37012) (join tile37016 tile37020))) (join (join (join tile37024 tile37028) (join tile37032 tile37036)) (join (join tile37040 tile37044) (join tile37048 tile37052)))) (join (join (join (join tile37056 tile37060) (join tile37064 tile37068)) (join (join tile37072 tile37076) (join tile37080 tile37084))) (join (join (join tile37088 tile37092) (join tile37096 tile37100)) (join (join tile37104 tile37108) (join tile37112 tile37116))))))

end Levine.RankThreeLowModel
