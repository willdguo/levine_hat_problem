import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile7936 : Holds test 7936 7940 :=
  @tile test 7936 4 (by kernel_check_true)

private theorem tile7940 : Holds test 7940 7944 :=
  @tile test 7940 4 (by kernel_check_true)

private theorem tile7944 : Holds test 7944 7948 :=
  @tile test 7944 4 (by kernel_check_true)

private theorem tile7948 : Holds test 7948 7952 :=
  @tile test 7948 4 (by kernel_check_true)

private theorem tile7952 : Holds test 7952 7956 :=
  @tile test 7952 4 (by kernel_check_true)

private theorem tile7956 : Holds test 7956 7960 :=
  @tile test 7956 4 (by kernel_check_true)

private theorem tile7960 : Holds test 7960 7964 :=
  @tile test 7960 4 (by kernel_check_true)

private theorem tile7964 : Holds test 7964 7968 :=
  @tile test 7964 4 (by kernel_check_true)

private theorem tile7968 : Holds test 7968 7972 :=
  @tile test 7968 4 (by kernel_check_true)

private theorem tile7972 : Holds test 7972 7976 :=
  @tile test 7972 4 (by kernel_check_true)

private theorem tile7976 : Holds test 7976 7980 :=
  @tile test 7976 4 (by kernel_check_true)

private theorem tile7980 : Holds test 7980 7984 :=
  @tile test 7980 4 (by kernel_check_true)

private theorem tile7984 : Holds test 7984 7988 :=
  @tile test 7984 4 (by kernel_check_true)

private theorem tile7988 : Holds test 7988 7992 :=
  @tile test 7988 4 (by kernel_check_true)

private theorem tile7992 : Holds test 7992 7996 :=
  @tile test 7992 4 (by kernel_check_true)

private theorem tile7996 : Holds test 7996 8000 :=
  @tile test 7996 4 (by kernel_check_true)

private theorem tile8000 : Holds test 8000 8004 :=
  @tile test 8000 4 (by kernel_check_true)

private theorem tile8004 : Holds test 8004 8008 :=
  @tile test 8004 4 (by kernel_check_true)

private theorem tile8008 : Holds test 8008 8012 :=
  @tile test 8008 4 (by kernel_check_true)

private theorem tile8012 : Holds test 8012 8016 :=
  @tile test 8012 4 (by kernel_check_true)

private theorem tile8016 : Holds test 8016 8020 :=
  @tile test 8016 4 (by kernel_check_true)

private theorem tile8020 : Holds test 8020 8024 :=
  @tile test 8020 4 (by kernel_check_true)

private theorem tile8024 : Holds test 8024 8028 :=
  @tile test 8024 4 (by kernel_check_true)

private theorem tile8028 : Holds test 8028 8032 :=
  @tile test 8028 4 (by kernel_check_true)

private theorem tile8032 : Holds test 8032 8036 :=
  @tile test 8032 4 (by kernel_check_true)

private theorem tile8036 : Holds test 8036 8040 :=
  @tile test 8036 4 (by kernel_check_true)

private theorem tile8040 : Holds test 8040 8044 :=
  @tile test 8040 4 (by kernel_check_true)

private theorem tile8044 : Holds test 8044 8048 :=
  @tile test 8044 4 (by kernel_check_true)

private theorem tile8048 : Holds test 8048 8052 :=
  @tile test 8048 4 (by kernel_check_true)

private theorem tile8052 : Holds test 8052 8056 :=
  @tile test 8052 4 (by kernel_check_true)

private theorem tile8056 : Holds test 8056 8060 :=
  @tile test 8056 4 (by kernel_check_true)

private theorem tile8060 : Holds test 8060 8064 :=
  @tile test 8060 4 (by kernel_check_true)

private theorem tile8064 : Holds test 8064 8068 :=
  @tile test 8064 4 (by kernel_check_true)

private theorem tile8068 : Holds test 8068 8072 :=
  @tile test 8068 4 (by kernel_check_true)

private theorem tile8072 : Holds test 8072 8076 :=
  @tile test 8072 4 (by kernel_check_true)

private theorem tile8076 : Holds test 8076 8080 :=
  @tile test 8076 4 (by kernel_check_true)

private theorem tile8080 : Holds test 8080 8084 :=
  @tile test 8080 4 (by kernel_check_true)

private theorem tile8084 : Holds test 8084 8088 :=
  @tile test 8084 4 (by kernel_check_true)

private theorem tile8088 : Holds test 8088 8092 :=
  @tile test 8088 4 (by kernel_check_true)

private theorem tile8092 : Holds test 8092 8096 :=
  @tile test 8092 4 (by kernel_check_true)

private theorem tile8096 : Holds test 8096 8100 :=
  @tile test 8096 4 (by kernel_check_true)

private theorem tile8100 : Holds test 8100 8104 :=
  @tile test 8100 4 (by kernel_check_true)

private theorem tile8104 : Holds test 8104 8108 :=
  @tile test 8104 4 (by kernel_check_true)

private theorem tile8108 : Holds test 8108 8112 :=
  @tile test 8108 4 (by kernel_check_true)

private theorem tile8112 : Holds test 8112 8116 :=
  @tile test 8112 4 (by kernel_check_true)

private theorem tile8116 : Holds test 8116 8120 :=
  @tile test 8116 4 (by kernel_check_true)

private theorem tile8120 : Holds test 8120 8124 :=
  @tile test 8120 4 (by kernel_check_true)

private theorem tile8124 : Holds test 8124 8128 :=
  @tile test 8124 4 (by kernel_check_true)

private theorem tile8128 : Holds test 8128 8132 :=
  @tile test 8128 4 (by kernel_check_true)

private theorem tile8132 : Holds test 8132 8136 :=
  @tile test 8132 4 (by kernel_check_true)

private theorem tile8136 : Holds test 8136 8140 :=
  @tile test 8136 4 (by kernel_check_true)

private theorem tile8140 : Holds test 8140 8144 :=
  @tile test 8140 4 (by kernel_check_true)

private theorem tile8144 : Holds test 8144 8148 :=
  @tile test 8144 4 (by kernel_check_true)

private theorem tile8148 : Holds test 8148 8152 :=
  @tile test 8148 4 (by kernel_check_true)

private theorem tile8152 : Holds test 8152 8156 :=
  @tile test 8152 4 (by kernel_check_true)

private theorem tile8156 : Holds test 8156 8160 :=
  @tile test 8156 4 (by kernel_check_true)

private theorem tile8160 : Holds test 8160 8164 :=
  @tile test 8160 4 (by kernel_check_true)

private theorem tile8164 : Holds test 8164 8168 :=
  @tile test 8164 4 (by kernel_check_true)

private theorem tile8168 : Holds test 8168 8172 :=
  @tile test 8168 4 (by kernel_check_true)

private theorem tile8172 : Holds test 8172 8176 :=
  @tile test 8172 4 (by kernel_check_true)

private theorem tile8176 : Holds test 8176 8180 :=
  @tile test 8176 4 (by kernel_check_true)

private theorem tile8180 : Holds test 8180 8184 :=
  @tile test 8180 4 (by kernel_check_true)

private theorem tile8184 : Holds test 8184 8188 :=
  @tile test 8184 4 (by kernel_check_true)

private theorem tile8188 : Holds test 8188 8192 :=
  @tile test 8188 4 (by kernel_check_true)

theorem rows7936 : Holds test 7936 8192 :=
  (join (join (join (join (join (join tile7936 tile7940) (join tile7944 tile7948)) (join (join tile7952 tile7956) (join tile7960 tile7964))) (join (join (join tile7968 tile7972) (join tile7976 tile7980)) (join (join tile7984 tile7988) (join tile7992 tile7996)))) (join (join (join (join tile8000 tile8004) (join tile8008 tile8012)) (join (join tile8016 tile8020) (join tile8024 tile8028))) (join (join (join tile8032 tile8036) (join tile8040 tile8044)) (join (join tile8048 tile8052) (join tile8056 tile8060))))) (join (join (join (join (join tile8064 tile8068) (join tile8072 tile8076)) (join (join tile8080 tile8084) (join tile8088 tile8092))) (join (join (join tile8096 tile8100) (join tile8104 tile8108)) (join (join tile8112 tile8116) (join tile8120 tile8124)))) (join (join (join (join tile8128 tile8132) (join tile8136 tile8140)) (join (join tile8144 tile8148) (join tile8152 tile8156))) (join (join (join tile8160 tile8164) (join tile8168 tile8172)) (join (join tile8176 tile8180) (join tile8184 tile8188))))))

end Levine.RankThreeLowModel
