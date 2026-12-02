import Levine.RawPhysical.Tables

namespace Levine.RawPhysical

open SpaceCensus.CensusTable

set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

private theorem part1536 : Holds entry 1536 1544 := @tile entry 1536 8 (by kernel_check_true)
private theorem part1544 : Holds entry 1544 1552 := @tile entry 1544 8 (by kernel_check_true)
private theorem part1552 : Holds entry 1552 1560 := @tile entry 1552 8 (by kernel_check_true)
private theorem part1560 : Holds entry 1560 1568 := @tile entry 1560 8 (by kernel_check_true)
private theorem part1568 : Holds entry 1568 1576 := @tile entry 1568 8 (by kernel_check_true)
private theorem part1576 : Holds entry 1576 1584 := @tile entry 1576 8 (by kernel_check_true)
private theorem part1584 : Holds entry 1584 1592 := @tile entry 1584 8 (by kernel_check_true)
private theorem part1592 : Holds entry 1592 1600 := @tile entry 1592 8 (by kernel_check_true)
private theorem part1600 : Holds entry 1600 1608 := @tile entry 1600 8 (by kernel_check_true)
private theorem part1608 : Holds entry 1608 1616 := @tile entry 1608 8 (by kernel_check_true)
private theorem part1616 : Holds entry 1616 1624 := @tile entry 1616 8 (by kernel_check_true)
private theorem part1624 : Holds entry 1624 1632 := @tile entry 1624 8 (by kernel_check_true)

theorem check1536 : Holds entry 1536 1632 := (join (join (join part1536 (join part1544 part1552)) (join part1560 (join part1568 part1576))) (join (join part1584 (join part1592 part1600)) (join part1608 (join part1616 part1624))))

end Levine.RawPhysical
