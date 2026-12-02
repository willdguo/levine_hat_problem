import Levine.RawPhysical.Tables

namespace Levine.RawPhysical

open SpaceCensus.CensusTable

set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

private theorem part1152 : Holds entry 1152 1160 := @tile entry 1152 8 (by kernel_check_true)
private theorem part1160 : Holds entry 1160 1168 := @tile entry 1160 8 (by kernel_check_true)
private theorem part1168 : Holds entry 1168 1176 := @tile entry 1168 8 (by kernel_check_true)
private theorem part1176 : Holds entry 1176 1184 := @tile entry 1176 8 (by kernel_check_true)
private theorem part1184 : Holds entry 1184 1192 := @tile entry 1184 8 (by kernel_check_true)
private theorem part1192 : Holds entry 1192 1200 := @tile entry 1192 8 (by kernel_check_true)
private theorem part1200 : Holds entry 1200 1208 := @tile entry 1200 8 (by kernel_check_true)
private theorem part1208 : Holds entry 1208 1216 := @tile entry 1208 8 (by kernel_check_true)
private theorem part1216 : Holds entry 1216 1224 := @tile entry 1216 8 (by kernel_check_true)
private theorem part1224 : Holds entry 1224 1232 := @tile entry 1224 8 (by kernel_check_true)
private theorem part1232 : Holds entry 1232 1240 := @tile entry 1232 8 (by kernel_check_true)
private theorem part1240 : Holds entry 1240 1248 := @tile entry 1240 8 (by kernel_check_true)

theorem check1152 : Holds entry 1152 1248 := (join (join (join part1152 (join part1160 part1168)) (join part1176 (join part1184 part1192))) (join (join part1200 (join part1208 part1216)) (join part1224 (join part1232 part1240))))

end Levine.RawPhysical
