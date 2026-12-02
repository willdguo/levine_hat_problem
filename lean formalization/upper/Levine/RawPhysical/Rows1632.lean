import Levine.RawPhysical.Tables

namespace Levine.RawPhysical

open SpaceCensus.CensusTable

set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

private theorem part1632 : Holds entry 1632 1640 := @tile entry 1632 8 (by kernel_check_true)
private theorem part1640 : Holds entry 1640 1648 := @tile entry 1640 8 (by kernel_check_true)
private theorem part1648 : Holds entry 1648 1656 := @tile entry 1648 8 (by kernel_check_true)
private theorem part1656 : Holds entry 1656 1664 := @tile entry 1656 8 (by kernel_check_true)
private theorem part1664 : Holds entry 1664 1672 := @tile entry 1664 8 (by kernel_check_true)
private theorem part1672 : Holds entry 1672 1680 := @tile entry 1672 8 (by kernel_check_true)
private theorem part1680 : Holds entry 1680 1688 := @tile entry 1680 8 (by kernel_check_true)
private theorem part1688 : Holds entry 1688 1696 := @tile entry 1688 8 (by kernel_check_true)
private theorem part1696 : Holds entry 1696 1704 := @tile entry 1696 8 (by kernel_check_true)
private theorem part1704 : Holds entry 1704 1712 := @tile entry 1704 8 (by kernel_check_true)
private theorem part1712 : Holds entry 1712 1720 := @tile entry 1712 8 (by kernel_check_true)
private theorem part1720 : Holds entry 1720 1728 := @tile entry 1720 8 (by kernel_check_true)

theorem check1632 : Holds entry 1632 1728 := (join (join (join part1632 (join part1640 part1648)) (join part1656 (join part1664 part1672))) (join (join part1680 (join part1688 part1696)) (join part1704 (join part1712 part1720))))

end Levine.RawPhysical
