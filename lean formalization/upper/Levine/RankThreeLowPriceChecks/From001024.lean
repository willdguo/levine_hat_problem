import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile1024 : Holds test 1024 1028 :=
  @tile test 1024 4 (by kernel_check_true)

private theorem tile1028 : Holds test 1028 1032 :=
  @tile test 1028 4 (by kernel_check_true)

private theorem tile1032 : Holds test 1032 1036 :=
  @tile test 1032 4 (by kernel_check_true)

private theorem tile1036 : Holds test 1036 1040 :=
  @tile test 1036 4 (by kernel_check_true)

private theorem tile1040 : Holds test 1040 1044 :=
  @tile test 1040 4 (by kernel_check_true)

private theorem tile1044 : Holds test 1044 1048 :=
  @tile test 1044 4 (by kernel_check_true)

private theorem tile1048 : Holds test 1048 1052 :=
  @tile test 1048 4 (by kernel_check_true)

private theorem tile1052 : Holds test 1052 1056 :=
  @tile test 1052 4 (by kernel_check_true)

private theorem tile1056 : Holds test 1056 1060 :=
  @tile test 1056 4 (by kernel_check_true)

private theorem tile1060 : Holds test 1060 1064 :=
  @tile test 1060 4 (by kernel_check_true)

private theorem tile1064 : Holds test 1064 1068 :=
  @tile test 1064 4 (by kernel_check_true)

private theorem tile1068 : Holds test 1068 1072 :=
  @tile test 1068 4 (by kernel_check_true)

private theorem tile1072 : Holds test 1072 1076 :=
  @tile test 1072 4 (by kernel_check_true)

private theorem tile1076 : Holds test 1076 1080 :=
  @tile test 1076 4 (by kernel_check_true)

private theorem tile1080 : Holds test 1080 1084 :=
  @tile test 1080 4 (by kernel_check_true)

private theorem tile1084 : Holds test 1084 1088 :=
  @tile test 1084 4 (by kernel_check_true)

private theorem tile1088 : Holds test 1088 1092 :=
  @tile test 1088 4 (by kernel_check_true)

private theorem tile1092 : Holds test 1092 1096 :=
  @tile test 1092 4 (by kernel_check_true)

private theorem tile1096 : Holds test 1096 1100 :=
  @tile test 1096 4 (by kernel_check_true)

private theorem tile1100 : Holds test 1100 1104 :=
  @tile test 1100 4 (by kernel_check_true)

private theorem tile1104 : Holds test 1104 1108 :=
  @tile test 1104 4 (by kernel_check_true)

private theorem tile1108 : Holds test 1108 1112 :=
  @tile test 1108 4 (by kernel_check_true)

private theorem tile1112 : Holds test 1112 1116 :=
  @tile test 1112 4 (by kernel_check_true)

private theorem tile1116 : Holds test 1116 1120 :=
  @tile test 1116 4 (by kernel_check_true)

private theorem tile1120 : Holds test 1120 1124 :=
  @tile test 1120 4 (by kernel_check_true)

private theorem tile1124 : Holds test 1124 1128 :=
  @tile test 1124 4 (by kernel_check_true)

private theorem tile1128 : Holds test 1128 1132 :=
  @tile test 1128 4 (by kernel_check_true)

private theorem tile1132 : Holds test 1132 1136 :=
  @tile test 1132 4 (by kernel_check_true)

private theorem tile1136 : Holds test 1136 1140 :=
  @tile test 1136 4 (by kernel_check_true)

private theorem tile1140 : Holds test 1140 1144 :=
  @tile test 1140 4 (by kernel_check_true)

private theorem tile1144 : Holds test 1144 1148 :=
  @tile test 1144 4 (by kernel_check_true)

private theorem tile1148 : Holds test 1148 1152 :=
  @tile test 1148 4 (by kernel_check_true)

private theorem tile1152 : Holds test 1152 1156 :=
  @tile test 1152 4 (by kernel_check_true)

private theorem tile1156 : Holds test 1156 1160 :=
  @tile test 1156 4 (by kernel_check_true)

private theorem tile1160 : Holds test 1160 1164 :=
  @tile test 1160 4 (by kernel_check_true)

private theorem tile1164 : Holds test 1164 1168 :=
  @tile test 1164 4 (by kernel_check_true)

private theorem tile1168 : Holds test 1168 1172 :=
  @tile test 1168 4 (by kernel_check_true)

private theorem tile1172 : Holds test 1172 1176 :=
  @tile test 1172 4 (by kernel_check_true)

private theorem tile1176 : Holds test 1176 1180 :=
  @tile test 1176 4 (by kernel_check_true)

private theorem tile1180 : Holds test 1180 1184 :=
  @tile test 1180 4 (by kernel_check_true)

private theorem tile1184 : Holds test 1184 1188 :=
  @tile test 1184 4 (by kernel_check_true)

private theorem tile1188 : Holds test 1188 1192 :=
  @tile test 1188 4 (by kernel_check_true)

private theorem tile1192 : Holds test 1192 1196 :=
  @tile test 1192 4 (by kernel_check_true)

private theorem tile1196 : Holds test 1196 1200 :=
  @tile test 1196 4 (by kernel_check_true)

private theorem tile1200 : Holds test 1200 1204 :=
  @tile test 1200 4 (by kernel_check_true)

private theorem tile1204 : Holds test 1204 1208 :=
  @tile test 1204 4 (by kernel_check_true)

private theorem tile1208 : Holds test 1208 1212 :=
  @tile test 1208 4 (by kernel_check_true)

private theorem tile1212 : Holds test 1212 1216 :=
  @tile test 1212 4 (by kernel_check_true)

private theorem tile1216 : Holds test 1216 1220 :=
  @tile test 1216 4 (by kernel_check_true)

private theorem tile1220 : Holds test 1220 1224 :=
  @tile test 1220 4 (by kernel_check_true)

private theorem tile1224 : Holds test 1224 1228 :=
  @tile test 1224 4 (by kernel_check_true)

private theorem tile1228 : Holds test 1228 1232 :=
  @tile test 1228 4 (by kernel_check_true)

private theorem tile1232 : Holds test 1232 1236 :=
  @tile test 1232 4 (by kernel_check_true)

private theorem tile1236 : Holds test 1236 1240 :=
  @tile test 1236 4 (by kernel_check_true)

private theorem tile1240 : Holds test 1240 1244 :=
  @tile test 1240 4 (by kernel_check_true)

private theorem tile1244 : Holds test 1244 1248 :=
  @tile test 1244 4 (by kernel_check_true)

private theorem tile1248 : Holds test 1248 1252 :=
  @tile test 1248 4 (by kernel_check_true)

private theorem tile1252 : Holds test 1252 1256 :=
  @tile test 1252 4 (by kernel_check_true)

private theorem tile1256 : Holds test 1256 1260 :=
  @tile test 1256 4 (by kernel_check_true)

private theorem tile1260 : Holds test 1260 1264 :=
  @tile test 1260 4 (by kernel_check_true)

private theorem tile1264 : Holds test 1264 1268 :=
  @tile test 1264 4 (by kernel_check_true)

private theorem tile1268 : Holds test 1268 1272 :=
  @tile test 1268 4 (by kernel_check_true)

private theorem tile1272 : Holds test 1272 1276 :=
  @tile test 1272 4 (by kernel_check_true)

private theorem tile1276 : Holds test 1276 1280 :=
  @tile test 1276 4 (by kernel_check_true)

theorem rows1024 : Holds test 1024 1280 :=
  (join (join (join (join (join (join tile1024 tile1028) (join tile1032 tile1036)) (join (join tile1040 tile1044) (join tile1048 tile1052))) (join (join (join tile1056 tile1060) (join tile1064 tile1068)) (join (join tile1072 tile1076) (join tile1080 tile1084)))) (join (join (join (join tile1088 tile1092) (join tile1096 tile1100)) (join (join tile1104 tile1108) (join tile1112 tile1116))) (join (join (join tile1120 tile1124) (join tile1128 tile1132)) (join (join tile1136 tile1140) (join tile1144 tile1148))))) (join (join (join (join (join tile1152 tile1156) (join tile1160 tile1164)) (join (join tile1168 tile1172) (join tile1176 tile1180))) (join (join (join tile1184 tile1188) (join tile1192 tile1196)) (join (join tile1200 tile1204) (join tile1208 tile1212)))) (join (join (join (join tile1216 tile1220) (join tile1224 tile1228)) (join (join tile1232 tile1236) (join tile1240 tile1244))) (join (join (join tile1248 tile1252) (join tile1256 tile1260)) (join (join tile1264 tile1268) (join tile1272 tile1276))))))

end Levine.RankThreeLowModel
