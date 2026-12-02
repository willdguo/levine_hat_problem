import Levine.Quotient.Archive.Model

namespace Levine.SpaceCensus.Archive

open CensusTable PackedActions

set_option maxRecDepth 32768
set_option exponentiation.threshold 4096
set_option maxHeartbeats 32000000

private theorem tile_rows3_960 : Holds (rowTest 3) 960 968 := @tile (rowTest 3) 960 8 (by decide)

private theorem tile_rows3_968 : Holds (rowTest 3) 968 976 := @tile (rowTest 3) 968 8 (by decide)

private theorem tile_rows3_976 : Holds (rowTest 3) 976 984 := @tile (rowTest 3) 976 8 (by decide)

private theorem tile_rows3_984 : Holds (rowTest 3) 984 992 := @tile (rowTest 3) 984 8 (by decide)

private theorem tile_rows3_992 : Holds (rowTest 3) 992 1000 := @tile (rowTest 3) 992 8 (by decide)

private theorem tile_rows3_1000 : Holds (rowTest 3) 1000 1008 := @tile (rowTest 3) 1000 8 (by decide)

private theorem tile_rows3_1008 : Holds (rowTest 3) 1008 1016 := @tile (rowTest 3) 1008 8 (by decide)

private theorem tile_rows3_1016 : Holds (rowTest 3) 1016 1024 := @tile (rowTest 3) 1016 8 (by decide)

private theorem tile_rows3_1024 : Holds (rowTest 3) 1024 1032 := @tile (rowTest 3) 1024 8 (by decide)

private theorem tile_rows3_1032 : Holds (rowTest 3) 1032 1040 := @tile (rowTest 3) 1032 8 (by decide)

private theorem tile_rows3_1040 : Holds (rowTest 3) 1040 1048 := @tile (rowTest 3) 1040 8 (by decide)

private theorem tile_rows3_1048 : Holds (rowTest 3) 1048 1056 := @tile (rowTest 3) 1048 8 (by decide)

private theorem tile_rows3_1056 : Holds (rowTest 3) 1056 1064 := @tile (rowTest 3) 1056 8 (by decide)

private theorem tile_rows3_1064 : Holds (rowTest 3) 1064 1072 := @tile (rowTest 3) 1064 8 (by decide)

private theorem tile_rows3_1072 : Holds (rowTest 3) 1072 1080 := @tile (rowTest 3) 1072 8 (by decide)

private theorem tile_rows3_1080 : Holds (rowTest 3) 1080 1088 := @tile (rowTest 3) 1080 8 (by decide)

private theorem tile_rows3_1088 : Holds (rowTest 3) 1088 1096 := @tile (rowTest 3) 1088 8 (by decide)

private theorem tile_rows3_1096 : Holds (rowTest 3) 1096 1104 := @tile (rowTest 3) 1096 8 (by decide)

private theorem tile_rows3_1104 : Holds (rowTest 3) 1104 1112 := @tile (rowTest 3) 1104 8 (by decide)

private theorem tile_rows3_1112 : Holds (rowTest 3) 1112 1120 := @tile (rowTest 3) 1112 8 (by decide)

private theorem tile_rows3_1120 : Holds (rowTest 3) 1120 1128 := @tile (rowTest 3) 1120 8 (by decide)

private theorem tile_rows3_1128 : Holds (rowTest 3) 1128 1136 := @tile (rowTest 3) 1128 8 (by decide)

private theorem tile_rows3_1136 : Holds (rowTest 3) 1136 1144 := @tile (rowTest 3) 1136 8 (by decide)

private theorem tile_rows3_1144 : Holds (rowTest 3) 1144 1152 := @tile (rowTest 3) 1144 8 (by decide)

private theorem tile_rows3_1152 : Holds (rowTest 3) 1152 1160 := @tile (rowTest 3) 1152 8 (by decide)

private theorem tile_rows3_1160 : Holds (rowTest 3) 1160 1168 := @tile (rowTest 3) 1160 8 (by decide)

private theorem tile_rows3_1168 : Holds (rowTest 3) 1168 1176 := @tile (rowTest 3) 1168 8 (by decide)

private theorem tile_rows3_1176 : Holds (rowTest 3) 1176 1184 := @tile (rowTest 3) 1176 8 (by decide)

private theorem tile_rows3_1184 : Holds (rowTest 3) 1184 1192 := @tile (rowTest 3) 1184 8 (by decide)

private theorem tile_rows3_1192 : Holds (rowTest 3) 1192 1200 := @tile (rowTest 3) 1192 8 (by decide)

private theorem tile_rows3_1200 : Holds (rowTest 3) 1200 1208 := @tile (rowTest 3) 1200 8 (by decide)

private theorem tile_rows3_1208 : Holds (rowTest 3) 1208 1216 := @tile (rowTest 3) 1208 8 (by decide)

private theorem tile_rows3_1216 : Holds (rowTest 3) 1216 1224 := @tile (rowTest 3) 1216 8 (by decide)

private theorem tile_rows3_1224 : Holds (rowTest 3) 1224 1232 := @tile (rowTest 3) 1224 8 (by decide)

private theorem tile_rows3_1232 : Holds (rowTest 3) 1232 1240 := @tile (rowTest 3) 1232 8 (by decide)

private theorem tile_rows3_1240 : Holds (rowTest 3) 1240 1248 := @tile (rowTest 3) 1240 8 (by decide)

private theorem tile_rows3_1248 : Holds (rowTest 3) 1248 1256 := @tile (rowTest 3) 1248 8 (by decide)

private theorem tile_rows3_1256 : Holds (rowTest 3) 1256 1264 := @tile (rowTest 3) 1256 8 (by decide)

private theorem tile_rows3_1264 : Holds (rowTest 3) 1264 1272 := @tile (rowTest 3) 1264 8 (by decide)

private theorem tile_rows3_1272 : Holds (rowTest 3) 1272 1280 := @tile (rowTest 3) 1272 8 (by decide)

theorem rows3_960 : Holds (rowTest 3) 960 1280 :=
  (join (join (join (join (join tile_rows3_960 tile_rows3_968) (join tile_rows3_976 (join tile_rows3_984 tile_rows3_992))) (join (join tile_rows3_1000 tile_rows3_1008) (join tile_rows3_1016 (join tile_rows3_1024 tile_rows3_1032)))) (join (join (join tile_rows3_1040 tile_rows3_1048) (join tile_rows3_1056 (join tile_rows3_1064 tile_rows3_1072))) (join (join tile_rows3_1080 tile_rows3_1088) (join tile_rows3_1096 (join tile_rows3_1104 tile_rows3_1112))))) (join (join (join (join tile_rows3_1120 tile_rows3_1128) (join tile_rows3_1136 (join tile_rows3_1144 tile_rows3_1152))) (join (join tile_rows3_1160 tile_rows3_1168) (join tile_rows3_1176 (join tile_rows3_1184 tile_rows3_1192)))) (join (join (join tile_rows3_1200 tile_rows3_1208) (join tile_rows3_1216 (join tile_rows3_1224 tile_rows3_1232))) (join (join tile_rows3_1240 tile_rows3_1248) (join tile_rows3_1256 (join tile_rows3_1264 tile_rows3_1272))))))

end Levine.SpaceCensus.Archive
