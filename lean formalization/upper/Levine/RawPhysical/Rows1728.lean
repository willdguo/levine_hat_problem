import Levine.RawPhysical.Tables

namespace Levine.RawPhysical

open SpaceCensus.CensusTable

set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

private theorem part1728 : Holds entry 1728 1736 := @tile entry 1728 8 (by kernel_check_true)
private theorem part1736 : Holds entry 1736 1744 := @tile entry 1736 8 (by kernel_check_true)
private theorem part1744 : Holds entry 1744 1752 := @tile entry 1744 8 (by kernel_check_true)
private theorem part1752 : Holds entry 1752 1760 := @tile entry 1752 8 (by kernel_check_true)
private theorem part1760 : Holds entry 1760 1768 := @tile entry 1760 8 (by kernel_check_true)
private theorem part1768 : Holds entry 1768 1776 := @tile entry 1768 8 (by kernel_check_true)
private theorem part1776 : Holds entry 1776 1784 := @tile entry 1776 8 (by kernel_check_true)
private theorem part1784 : Holds entry 1784 1792 := @tile entry 1784 8 (by kernel_check_true)
private theorem part1792 : Holds entry 1792 1800 := @tile entry 1792 8 (by kernel_check_true)
private theorem part1800 : Holds entry 1800 1808 := @tile entry 1800 8 (by kernel_check_true)
private theorem part1808 : Holds entry 1808 1816 := @tile entry 1808 8 (by kernel_check_true)
private theorem part1816 : Holds entry 1816 1824 := @tile entry 1816 8 (by kernel_check_true)

theorem check1728 : Holds entry 1728 1824 := (join (join (join part1728 (join part1736 part1744)) (join part1752 (join part1760 part1768))) (join (join part1776 (join part1784 part1792)) (join part1800 (join part1808 part1816))))

end Levine.RawPhysical
