import Levine.RawPhysical.Tables

namespace Levine.RawPhysical

open SpaceCensus.CensusTable

set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

private theorem part1440 : Holds entry 1440 1448 := @tile entry 1440 8 (by kernel_check_true)
private theorem part1448 : Holds entry 1448 1456 := @tile entry 1448 8 (by kernel_check_true)
private theorem part1456 : Holds entry 1456 1464 := @tile entry 1456 8 (by kernel_check_true)
private theorem part1464 : Holds entry 1464 1472 := @tile entry 1464 8 (by kernel_check_true)
private theorem part1472 : Holds entry 1472 1480 := @tile entry 1472 8 (by kernel_check_true)
private theorem part1480 : Holds entry 1480 1488 := @tile entry 1480 8 (by kernel_check_true)
private theorem part1488 : Holds entry 1488 1496 := @tile entry 1488 8 (by kernel_check_true)
private theorem part1496 : Holds entry 1496 1504 := @tile entry 1496 8 (by kernel_check_true)
private theorem part1504 : Holds entry 1504 1512 := @tile entry 1504 8 (by kernel_check_true)
private theorem part1512 : Holds entry 1512 1520 := @tile entry 1512 8 (by kernel_check_true)
private theorem part1520 : Holds entry 1520 1528 := @tile entry 1520 8 (by kernel_check_true)
private theorem part1528 : Holds entry 1528 1536 := @tile entry 1528 8 (by kernel_check_true)

theorem check1440 : Holds entry 1440 1536 := (join (join (join part1440 (join part1448 part1456)) (join part1464 (join part1472 part1480))) (join (join part1488 (join part1496 part1504)) (join part1512 (join part1520 part1528))))

end Levine.RawPhysical
