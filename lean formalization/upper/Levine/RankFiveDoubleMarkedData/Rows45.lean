import Levine.RankFiveDoubleMarkedPacked

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem p980 : Holds accept 980 1069 := @tile accept 980 89 (by kernel_check_true)
private theorem p1069 : Holds accept 1069 1093 := @tile accept 1069 24 (by kernel_check_true)
private theorem p1093 : Holds accept 1093 1149 := @tile accept 1093 56 (by kernel_check_true)
private theorem p1149 : Holds accept 1149 1158 := @tile accept 1149 9 (by kernel_check_true)
private theorem p1158 : Holds accept 1158 1159 := @tile accept 1158 1 (by kernel_check_true)
private theorem p1159 : Holds accept 1159 1162 := @tile accept 1159 3 (by kernel_check_true)
private theorem p1162 : Holds accept 1162 1168 := @tile accept 1162 6 (by kernel_check_true)
private theorem p1168 : Holds accept 1168 1176 := @tile accept 1168 8 (by kernel_check_true)
private theorem p1176 : Holds accept 1176 1177 := @tile accept 1176 1 (by kernel_check_true)
private theorem p1177 : Holds accept 1177 1181 := @tile accept 1177 4 (by kernel_check_true)
private theorem p1181 : Holds accept 1181 1182 := @tile accept 1181 1 (by kernel_check_true)
private theorem p1182 : Holds accept 1182 1186 := @tile accept 1182 4 (by kernel_check_true)
private theorem p1186 : Holds accept 1186 1192 := @tile accept 1186 6 (by kernel_check_true)
private theorem p1192 : Holds accept 1192 1302 := @tile accept 1192 110 (by kernel_check_true)
private theorem p1302 : Holds accept 1302 1303 := @tile accept 1302 1 (by kernel_check_true)

theorem rows45 : Holds accept 980 1303 :=
  (join (join (join p980 (join p1069 p1093)) (join (join p1149 p1158) (join p1159 p1162))) (join (join (join p1168 p1176) (join p1177 p1181)) (join (join p1182 p1186) (join p1192 p1302))))

end Levine.RankFiveDoubleMarked
