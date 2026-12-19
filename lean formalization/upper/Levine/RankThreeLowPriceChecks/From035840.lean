import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile35840 : Holds test 35840 35844 :=
  @tile test 35840 4 (by kernel_check_true)

private theorem tile35844 : Holds test 35844 35848 :=
  @tile test 35844 4 (by kernel_check_true)

private theorem tile35848 : Holds test 35848 35852 :=
  @tile test 35848 4 (by kernel_check_true)

private theorem tile35852 : Holds test 35852 35856 :=
  @tile test 35852 4 (by kernel_check_true)

private theorem tile35856 : Holds test 35856 35860 :=
  @tile test 35856 4 (by kernel_check_true)

private theorem tile35860 : Holds test 35860 35864 :=
  @tile test 35860 4 (by kernel_check_true)

private theorem tile35864 : Holds test 35864 35868 :=
  @tile test 35864 4 (by kernel_check_true)

private theorem tile35868 : Holds test 35868 35872 :=
  @tile test 35868 4 (by kernel_check_true)

private theorem tile35872 : Holds test 35872 35876 :=
  @tile test 35872 4 (by kernel_check_true)

private theorem tile35876 : Holds test 35876 35880 :=
  @tile test 35876 4 (by kernel_check_true)

private theorem tile35880 : Holds test 35880 35884 :=
  @tile test 35880 4 (by kernel_check_true)

private theorem tile35884 : Holds test 35884 35888 :=
  @tile test 35884 4 (by kernel_check_true)

private theorem tile35888 : Holds test 35888 35892 :=
  @tile test 35888 4 (by kernel_check_true)

private theorem tile35892 : Holds test 35892 35896 :=
  @tile test 35892 4 (by kernel_check_true)

private theorem tile35896 : Holds test 35896 35900 :=
  @tile test 35896 4 (by kernel_check_true)

private theorem tile35900 : Holds test 35900 35904 :=
  @tile test 35900 4 (by kernel_check_true)

private theorem tile35904 : Holds test 35904 35908 :=
  @tile test 35904 4 (by kernel_check_true)

private theorem tile35908 : Holds test 35908 35912 :=
  @tile test 35908 4 (by kernel_check_true)

private theorem tile35912 : Holds test 35912 35916 :=
  @tile test 35912 4 (by kernel_check_true)

private theorem tile35916 : Holds test 35916 35920 :=
  @tile test 35916 4 (by kernel_check_true)

private theorem tile35920 : Holds test 35920 35924 :=
  @tile test 35920 4 (by kernel_check_true)

private theorem tile35924 : Holds test 35924 35928 :=
  @tile test 35924 4 (by kernel_check_true)

private theorem tile35928 : Holds test 35928 35932 :=
  @tile test 35928 4 (by kernel_check_true)

private theorem tile35932 : Holds test 35932 35936 :=
  @tile test 35932 4 (by kernel_check_true)

private theorem tile35936 : Holds test 35936 35940 :=
  @tile test 35936 4 (by kernel_check_true)

private theorem tile35940 : Holds test 35940 35944 :=
  @tile test 35940 4 (by kernel_check_true)

private theorem tile35944 : Holds test 35944 35948 :=
  @tile test 35944 4 (by kernel_check_true)

private theorem tile35948 : Holds test 35948 35952 :=
  @tile test 35948 4 (by kernel_check_true)

private theorem tile35952 : Holds test 35952 35956 :=
  @tile test 35952 4 (by kernel_check_true)

private theorem tile35956 : Holds test 35956 35960 :=
  @tile test 35956 4 (by kernel_check_true)

private theorem tile35960 : Holds test 35960 35964 :=
  @tile test 35960 4 (by kernel_check_true)

private theorem tile35964 : Holds test 35964 35968 :=
  @tile test 35964 4 (by kernel_check_true)

private theorem tile35968 : Holds test 35968 35972 :=
  @tile test 35968 4 (by kernel_check_true)

private theorem tile35972 : Holds test 35972 35976 :=
  @tile test 35972 4 (by kernel_check_true)

private theorem tile35976 : Holds test 35976 35980 :=
  @tile test 35976 4 (by kernel_check_true)

private theorem tile35980 : Holds test 35980 35984 :=
  @tile test 35980 4 (by kernel_check_true)

private theorem tile35984 : Holds test 35984 35988 :=
  @tile test 35984 4 (by kernel_check_true)

private theorem tile35988 : Holds test 35988 35992 :=
  @tile test 35988 4 (by kernel_check_true)

private theorem tile35992 : Holds test 35992 35996 :=
  @tile test 35992 4 (by kernel_check_true)

private theorem tile35996 : Holds test 35996 36000 :=
  @tile test 35996 4 (by kernel_check_true)

private theorem tile36000 : Holds test 36000 36004 :=
  @tile test 36000 4 (by kernel_check_true)

private theorem tile36004 : Holds test 36004 36008 :=
  @tile test 36004 4 (by kernel_check_true)

private theorem tile36008 : Holds test 36008 36012 :=
  @tile test 36008 4 (by kernel_check_true)

private theorem tile36012 : Holds test 36012 36016 :=
  @tile test 36012 4 (by kernel_check_true)

private theorem tile36016 : Holds test 36016 36020 :=
  @tile test 36016 4 (by kernel_check_true)

private theorem tile36020 : Holds test 36020 36024 :=
  @tile test 36020 4 (by kernel_check_true)

private theorem tile36024 : Holds test 36024 36028 :=
  @tile test 36024 4 (by kernel_check_true)

private theorem tile36028 : Holds test 36028 36032 :=
  @tile test 36028 4 (by kernel_check_true)

private theorem tile36032 : Holds test 36032 36036 :=
  @tile test 36032 4 (by kernel_check_true)

private theorem tile36036 : Holds test 36036 36040 :=
  @tile test 36036 4 (by kernel_check_true)

private theorem tile36040 : Holds test 36040 36044 :=
  @tile test 36040 4 (by kernel_check_true)

private theorem tile36044 : Holds test 36044 36048 :=
  @tile test 36044 4 (by kernel_check_true)

private theorem tile36048 : Holds test 36048 36052 :=
  @tile test 36048 4 (by kernel_check_true)

private theorem tile36052 : Holds test 36052 36056 :=
  @tile test 36052 4 (by kernel_check_true)

private theorem tile36056 : Holds test 36056 36060 :=
  @tile test 36056 4 (by kernel_check_true)

private theorem tile36060 : Holds test 36060 36064 :=
  @tile test 36060 4 (by kernel_check_true)

private theorem tile36064 : Holds test 36064 36068 :=
  @tile test 36064 4 (by kernel_check_true)

private theorem tile36068 : Holds test 36068 36072 :=
  @tile test 36068 4 (by kernel_check_true)

private theorem tile36072 : Holds test 36072 36076 :=
  @tile test 36072 4 (by kernel_check_true)

private theorem tile36076 : Holds test 36076 36080 :=
  @tile test 36076 4 (by kernel_check_true)

private theorem tile36080 : Holds test 36080 36084 :=
  @tile test 36080 4 (by kernel_check_true)

private theorem tile36084 : Holds test 36084 36088 :=
  @tile test 36084 4 (by kernel_check_true)

private theorem tile36088 : Holds test 36088 36092 :=
  @tile test 36088 4 (by kernel_check_true)

private theorem tile36092 : Holds test 36092 36096 :=
  @tile test 36092 4 (by kernel_check_true)

theorem rows35840 : Holds test 35840 36096 :=
  (join (join (join (join (join (join tile35840 tile35844) (join tile35848 tile35852)) (join (join tile35856 tile35860) (join tile35864 tile35868))) (join (join (join tile35872 tile35876) (join tile35880 tile35884)) (join (join tile35888 tile35892) (join tile35896 tile35900)))) (join (join (join (join tile35904 tile35908) (join tile35912 tile35916)) (join (join tile35920 tile35924) (join tile35928 tile35932))) (join (join (join tile35936 tile35940) (join tile35944 tile35948)) (join (join tile35952 tile35956) (join tile35960 tile35964))))) (join (join (join (join (join tile35968 tile35972) (join tile35976 tile35980)) (join (join tile35984 tile35988) (join tile35992 tile35996))) (join (join (join tile36000 tile36004) (join tile36008 tile36012)) (join (join tile36016 tile36020) (join tile36024 tile36028)))) (join (join (join (join tile36032 tile36036) (join tile36040 tile36044)) (join (join tile36048 tile36052) (join tile36056 tile36060))) (join (join (join tile36064 tile36068) (join tile36072 tile36076)) (join (join tile36080 tile36084) (join tile36088 tile36092))))))

end Levine.RankThreeLowModel
