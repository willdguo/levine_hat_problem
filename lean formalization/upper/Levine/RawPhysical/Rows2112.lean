import Levine.RawPhysical.Tables

namespace Levine.RawPhysical

open SpaceCensus.CensusTable

set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

private theorem part2112 : Holds entry 2112 2120 := @tile entry 2112 8 (by kernel_check_true)
private theorem part2120 : Holds entry 2120 2128 := @tile entry 2120 8 (by kernel_check_true)
private theorem part2128 : Holds entry 2128 2136 := @tile entry 2128 8 (by kernel_check_true)
private theorem part2136 : Holds entry 2136 2144 := @tile entry 2136 8 (by kernel_check_true)
private theorem part2144 : Holds entry 2144 2152 := @tile entry 2144 8 (by kernel_check_true)
private theorem part2152 : Holds entry 2152 2160 := @tile entry 2152 8 (by kernel_check_true)
private theorem part2160 : Holds entry 2160 2168 := @tile entry 2160 8 (by kernel_check_true)
private theorem part2168 : Holds entry 2168 2176 := @tile entry 2168 8 (by kernel_check_true)
private theorem part2176 : Holds entry 2176 2184 := @tile entry 2176 8 (by kernel_check_true)
private theorem part2184 : Holds entry 2184 2192 := @tile entry 2184 8 (by kernel_check_true)
private theorem part2192 : Holds entry 2192 2200 := @tile entry 2192 8 (by kernel_check_true)
private theorem part2200 : Holds entry 2200 2208 := @tile entry 2200 8 (by kernel_check_true)

theorem check2112 : Holds entry 2112 2208 := (join (join (join part2112 (join part2120 part2128)) (join part2136 (join part2144 part2152))) (join (join part2160 (join part2168 part2176)) (join part2184 (join part2192 part2200))))

end Levine.RawPhysical
