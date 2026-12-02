import Levine.RawPhysical.Tables

namespace Levine.RawPhysical

open SpaceCensus.CensusTable

set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

private theorem part1056 : Holds entry 1056 1064 := @tile entry 1056 8 (by kernel_check_true)
private theorem part1064 : Holds entry 1064 1072 := @tile entry 1064 8 (by kernel_check_true)
private theorem part1072 : Holds entry 1072 1080 := @tile entry 1072 8 (by kernel_check_true)
private theorem part1080 : Holds entry 1080 1088 := @tile entry 1080 8 (by kernel_check_true)
private theorem part1088 : Holds entry 1088 1096 := @tile entry 1088 8 (by kernel_check_true)
private theorem part1096 : Holds entry 1096 1104 := @tile entry 1096 8 (by kernel_check_true)
private theorem part1104 : Holds entry 1104 1112 := @tile entry 1104 8 (by kernel_check_true)
private theorem part1112 : Holds entry 1112 1120 := @tile entry 1112 8 (by kernel_check_true)
private theorem part1120 : Holds entry 1120 1128 := @tile entry 1120 8 (by kernel_check_true)
private theorem part1128 : Holds entry 1128 1136 := @tile entry 1128 8 (by kernel_check_true)
private theorem part1136 : Holds entry 1136 1144 := @tile entry 1136 8 (by kernel_check_true)
private theorem part1144 : Holds entry 1144 1152 := @tile entry 1144 8 (by kernel_check_true)

theorem check1056 : Holds entry 1056 1152 := (join (join (join part1056 (join part1064 part1072)) (join part1080 (join part1088 part1096))) (join (join part1104 (join part1112 part1120)) (join part1128 (join part1136 part1144))))

end Levine.RawPhysical
