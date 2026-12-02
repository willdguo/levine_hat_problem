import Levine.RawPhysical.Tables

namespace Levine.RawPhysical

open SpaceCensus.CensusTable

set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

private theorem part1344 : Holds entry 1344 1352 := @tile entry 1344 8 (by kernel_check_true)
private theorem part1352 : Holds entry 1352 1360 := @tile entry 1352 8 (by kernel_check_true)
private theorem part1360 : Holds entry 1360 1368 := @tile entry 1360 8 (by kernel_check_true)
private theorem part1368 : Holds entry 1368 1376 := @tile entry 1368 8 (by kernel_check_true)
private theorem part1376 : Holds entry 1376 1384 := @tile entry 1376 8 (by kernel_check_true)
private theorem part1384 : Holds entry 1384 1392 := @tile entry 1384 8 (by kernel_check_true)
private theorem part1392 : Holds entry 1392 1400 := @tile entry 1392 8 (by kernel_check_true)
private theorem part1400 : Holds entry 1400 1408 := @tile entry 1400 8 (by kernel_check_true)
private theorem part1408 : Holds entry 1408 1416 := @tile entry 1408 8 (by kernel_check_true)
private theorem part1416 : Holds entry 1416 1424 := @tile entry 1416 8 (by kernel_check_true)
private theorem part1424 : Holds entry 1424 1432 := @tile entry 1424 8 (by kernel_check_true)
private theorem part1432 : Holds entry 1432 1440 := @tile entry 1432 8 (by kernel_check_true)

theorem check1344 : Holds entry 1344 1440 := (join (join (join part1344 (join part1352 part1360)) (join part1368 (join part1376 part1384))) (join (join part1392 (join part1400 part1408)) (join part1416 (join part1424 part1432))))

end Levine.RawPhysical
