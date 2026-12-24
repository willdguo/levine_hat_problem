import Levine.SmallCutArchiveCheck

namespace Levine.SmallCutTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p4_1024 : Holds (test 4) 1024 1036 := @tile (test 4) 1024 12 (by kernel_check_true)
private theorem p4_1036 : Holds (test 4) 1036 1048 := @tile (test 4) 1036 12 (by kernel_check_true)
private theorem p4_1048 : Holds (test 4) 1048 1060 := @tile (test 4) 1048 12 (by kernel_check_true)
private theorem p4_1060 : Holds (test 4) 1060 1072 := @tile (test 4) 1060 12 (by kernel_check_true)
private theorem p4_1072 : Holds (test 4) 1072 1084 := @tile (test 4) 1072 12 (by kernel_check_true)
private theorem p4_1084 : Holds (test 4) 1084 1096 := @tile (test 4) 1084 12 (by kernel_check_true)
private theorem p4_1096 : Holds (test 4) 1096 1108 := @tile (test 4) 1096 12 (by kernel_check_true)
private theorem p4_1108 : Holds (test 4) 1108 1120 := @tile (test 4) 1108 12 (by kernel_check_true)
private theorem p4_1120 : Holds (test 4) 1120 1132 := @tile (test 4) 1120 12 (by kernel_check_true)
private theorem p4_1132 : Holds (test 4) 1132 1144 := @tile (test 4) 1132 12 (by kernel_check_true)
private theorem p4_1144 : Holds (test 4) 1144 1156 := @tile (test 4) 1144 12 (by kernel_check_true)
private theorem p4_1156 : Holds (test 4) 1156 1168 := @tile (test 4) 1156 12 (by kernel_check_true)
private theorem p4_1168 : Holds (test 4) 1168 1180 := @tile (test 4) 1168 12 (by kernel_check_true)
private theorem p4_1180 : Holds (test 4) 1180 1192 := @tile (test 4) 1180 12 (by kernel_check_true)
private theorem p4_1192 : Holds (test 4) 1192 1204 := @tile (test 4) 1192 12 (by kernel_check_true)
private theorem p4_1204 : Holds (test 4) 1204 1216 := @tile (test 4) 1204 12 (by kernel_check_true)
private theorem p4_1216 : Holds (test 4) 1216 1228 := @tile (test 4) 1216 12 (by kernel_check_true)
private theorem p4_1228 : Holds (test 4) 1228 1240 := @tile (test 4) 1228 12 (by kernel_check_true)
private theorem p4_1240 : Holds (test 4) 1240 1252 := @tile (test 4) 1240 12 (by kernel_check_true)
private theorem p4_1252 : Holds (test 4) 1252 1264 := @tile (test 4) 1252 12 (by kernel_check_true)
private theorem p4_1264 : Holds (test 4) 1264 1276 := @tile (test 4) 1264 12 (by kernel_check_true)
private theorem p4_1276 : Holds (test 4) 1276 1280 := @tile (test 4) 1276 4 (by kernel_check_true)

theorem segment4_1024 : Holds (test 4) 1024 1280 := (join (join (join (join p4_1024 p4_1036) (join p4_1048 (join p4_1060 p4_1072))) (join (join p4_1084 (join p4_1096 p4_1108)) (join p4_1120 (join p4_1132 p4_1144)))) (join (join (join p4_1156 p4_1168) (join p4_1180 (join p4_1192 p4_1204))) (join (join p4_1216 (join p4_1228 p4_1240)) (join p4_1252 (join p4_1264 p4_1276)))))

end Levine.SmallCutTests
