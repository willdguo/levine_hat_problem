import Levine.RawPhysical.Tables

namespace Levine.RawPhysical

open SpaceCensus.CensusTable

set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

private theorem part1248 : Holds entry 1248 1256 := @tile entry 1248 8 (by kernel_check_true)
private theorem part1256 : Holds entry 1256 1264 := @tile entry 1256 8 (by kernel_check_true)
private theorem part1264 : Holds entry 1264 1272 := @tile entry 1264 8 (by kernel_check_true)
private theorem part1272 : Holds entry 1272 1280 := @tile entry 1272 8 (by kernel_check_true)
private theorem part1280 : Holds entry 1280 1288 := @tile entry 1280 8 (by kernel_check_true)
private theorem part1288 : Holds entry 1288 1296 := @tile entry 1288 8 (by kernel_check_true)
private theorem part1296 : Holds entry 1296 1304 := @tile entry 1296 8 (by kernel_check_true)
private theorem part1304 : Holds entry 1304 1312 := @tile entry 1304 8 (by kernel_check_true)
private theorem part1312 : Holds entry 1312 1320 := @tile entry 1312 8 (by kernel_check_true)
private theorem part1320 : Holds entry 1320 1328 := @tile entry 1320 8 (by kernel_check_true)
private theorem part1328 : Holds entry 1328 1336 := @tile entry 1328 8 (by kernel_check_true)
private theorem part1336 : Holds entry 1336 1344 := @tile entry 1336 8 (by kernel_check_true)

theorem check1248 : Holds entry 1248 1344 := (join (join (join part1248 (join part1256 part1264)) (join part1272 (join part1280 part1288))) (join (join part1296 (join part1304 part1312)) (join part1320 (join part1328 part1336))))

end Levine.RawPhysical
