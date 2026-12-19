import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile49920 : Holds test 49920 49924 :=
  @tile test 49920 4 (by kernel_check_true)

private theorem tile49924 : Holds test 49924 49928 :=
  @tile test 49924 4 (by kernel_check_true)

private theorem tile49928 : Holds test 49928 49932 :=
  @tile test 49928 4 (by kernel_check_true)

private theorem tile49932 : Holds test 49932 49936 :=
  @tile test 49932 4 (by kernel_check_true)

private theorem tile49936 : Holds test 49936 49940 :=
  @tile test 49936 4 (by kernel_check_true)

private theorem tile49940 : Holds test 49940 49944 :=
  @tile test 49940 4 (by kernel_check_true)

private theorem tile49944 : Holds test 49944 49948 :=
  @tile test 49944 4 (by kernel_check_true)

private theorem tile49948 : Holds test 49948 49952 :=
  @tile test 49948 4 (by kernel_check_true)

private theorem tile49952 : Holds test 49952 49956 :=
  @tile test 49952 4 (by kernel_check_true)

private theorem tile49956 : Holds test 49956 49960 :=
  @tile test 49956 4 (by kernel_check_true)

private theorem tile49960 : Holds test 49960 49964 :=
  @tile test 49960 4 (by kernel_check_true)

private theorem tile49964 : Holds test 49964 49968 :=
  @tile test 49964 4 (by kernel_check_true)

private theorem tile49968 : Holds test 49968 49972 :=
  @tile test 49968 4 (by kernel_check_true)

private theorem tile49972 : Holds test 49972 49976 :=
  @tile test 49972 4 (by kernel_check_true)

private theorem tile49976 : Holds test 49976 49980 :=
  @tile test 49976 4 (by kernel_check_true)

private theorem tile49980 : Holds test 49980 49984 :=
  @tile test 49980 4 (by kernel_check_true)

private theorem tile49984 : Holds test 49984 49988 :=
  @tile test 49984 4 (by kernel_check_true)

private theorem tile49988 : Holds test 49988 49992 :=
  @tile test 49988 4 (by kernel_check_true)

private theorem tile49992 : Holds test 49992 49996 :=
  @tile test 49992 4 (by kernel_check_true)

private theorem tile49996 : Holds test 49996 50000 :=
  @tile test 49996 4 (by kernel_check_true)

private theorem tile50000 : Holds test 50000 50004 :=
  @tile test 50000 4 (by kernel_check_true)

private theorem tile50004 : Holds test 50004 50008 :=
  @tile test 50004 4 (by kernel_check_true)

private theorem tile50008 : Holds test 50008 50012 :=
  @tile test 50008 4 (by kernel_check_true)

private theorem tile50012 : Holds test 50012 50016 :=
  @tile test 50012 4 (by kernel_check_true)

private theorem tile50016 : Holds test 50016 50020 :=
  @tile test 50016 4 (by kernel_check_true)

private theorem tile50020 : Holds test 50020 50024 :=
  @tile test 50020 4 (by kernel_check_true)

private theorem tile50024 : Holds test 50024 50028 :=
  @tile test 50024 4 (by kernel_check_true)

private theorem tile50028 : Holds test 50028 50032 :=
  @tile test 50028 4 (by kernel_check_true)

private theorem tile50032 : Holds test 50032 50036 :=
  @tile test 50032 4 (by kernel_check_true)

private theorem tile50036 : Holds test 50036 50040 :=
  @tile test 50036 4 (by kernel_check_true)

private theorem tile50040 : Holds test 50040 50044 :=
  @tile test 50040 4 (by kernel_check_true)

private theorem tile50044 : Holds test 50044 50048 :=
  @tile test 50044 4 (by kernel_check_true)

private theorem tile50048 : Holds test 50048 50052 :=
  @tile test 50048 4 (by kernel_check_true)

private theorem tile50052 : Holds test 50052 50056 :=
  @tile test 50052 4 (by kernel_check_true)

private theorem tile50056 : Holds test 50056 50060 :=
  @tile test 50056 4 (by kernel_check_true)

private theorem tile50060 : Holds test 50060 50064 :=
  @tile test 50060 4 (by kernel_check_true)

private theorem tile50064 : Holds test 50064 50068 :=
  @tile test 50064 4 (by kernel_check_true)

private theorem tile50068 : Holds test 50068 50072 :=
  @tile test 50068 4 (by kernel_check_true)

private theorem tile50072 : Holds test 50072 50076 :=
  @tile test 50072 4 (by kernel_check_true)

private theorem tile50076 : Holds test 50076 50080 :=
  @tile test 50076 4 (by kernel_check_true)

private theorem tile50080 : Holds test 50080 50084 :=
  @tile test 50080 4 (by kernel_check_true)

private theorem tile50084 : Holds test 50084 50088 :=
  @tile test 50084 4 (by kernel_check_true)

private theorem tile50088 : Holds test 50088 50092 :=
  @tile test 50088 4 (by kernel_check_true)

private theorem tile50092 : Holds test 50092 50096 :=
  @tile test 50092 4 (by kernel_check_true)

private theorem tile50096 : Holds test 50096 50100 :=
  @tile test 50096 4 (by kernel_check_true)

private theorem tile50100 : Holds test 50100 50104 :=
  @tile test 50100 4 (by kernel_check_true)

private theorem tile50104 : Holds test 50104 50108 :=
  @tile test 50104 4 (by kernel_check_true)

private theorem tile50108 : Holds test 50108 50112 :=
  @tile test 50108 4 (by kernel_check_true)

private theorem tile50112 : Holds test 50112 50116 :=
  @tile test 50112 4 (by kernel_check_true)

private theorem tile50116 : Holds test 50116 50120 :=
  @tile test 50116 4 (by kernel_check_true)

private theorem tile50120 : Holds test 50120 50124 :=
  @tile test 50120 4 (by kernel_check_true)

private theorem tile50124 : Holds test 50124 50128 :=
  @tile test 50124 4 (by kernel_check_true)

private theorem tile50128 : Holds test 50128 50132 :=
  @tile test 50128 4 (by kernel_check_true)

private theorem tile50132 : Holds test 50132 50136 :=
  @tile test 50132 4 (by kernel_check_true)

private theorem tile50136 : Holds test 50136 50140 :=
  @tile test 50136 4 (by kernel_check_true)

private theorem tile50140 : Holds test 50140 50144 :=
  @tile test 50140 4 (by kernel_check_true)

private theorem tile50144 : Holds test 50144 50148 :=
  @tile test 50144 4 (by kernel_check_true)

private theorem tile50148 : Holds test 50148 50152 :=
  @tile test 50148 4 (by kernel_check_true)

private theorem tile50152 : Holds test 50152 50156 :=
  @tile test 50152 4 (by kernel_check_true)

private theorem tile50156 : Holds test 50156 50160 :=
  @tile test 50156 4 (by kernel_check_true)

private theorem tile50160 : Holds test 50160 50164 :=
  @tile test 50160 4 (by kernel_check_true)

private theorem tile50164 : Holds test 50164 50168 :=
  @tile test 50164 4 (by kernel_check_true)

private theorem tile50168 : Holds test 50168 50172 :=
  @tile test 50168 4 (by kernel_check_true)

private theorem tile50172 : Holds test 50172 50176 :=
  @tile test 50172 4 (by kernel_check_true)

theorem rows49920 : Holds test 49920 50176 :=
  (join (join (join (join (join (join tile49920 tile49924) (join tile49928 tile49932)) (join (join tile49936 tile49940) (join tile49944 tile49948))) (join (join (join tile49952 tile49956) (join tile49960 tile49964)) (join (join tile49968 tile49972) (join tile49976 tile49980)))) (join (join (join (join tile49984 tile49988) (join tile49992 tile49996)) (join (join tile50000 tile50004) (join tile50008 tile50012))) (join (join (join tile50016 tile50020) (join tile50024 tile50028)) (join (join tile50032 tile50036) (join tile50040 tile50044))))) (join (join (join (join (join tile50048 tile50052) (join tile50056 tile50060)) (join (join tile50064 tile50068) (join tile50072 tile50076))) (join (join (join tile50080 tile50084) (join tile50088 tile50092)) (join (join tile50096 tile50100) (join tile50104 tile50108)))) (join (join (join (join tile50112 tile50116) (join tile50120 tile50124)) (join (join tile50128 tile50132) (join tile50136 tile50140))) (join (join (join tile50144 tile50148) (join tile50152 tile50156)) (join (join tile50160 tile50164) (join tile50168 tile50172))))))

end Levine.RankThreeLowModel
