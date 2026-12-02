import Levine.RawPhysical.Tables

namespace Levine.RawPhysical

open SpaceCensus.CensusTable

set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

private theorem part2208 : Holds entry 2208 2216 := @tile entry 2208 8 (by kernel_check_true)
private theorem part2216 : Holds entry 2216 2224 := @tile entry 2216 8 (by kernel_check_true)
private theorem part2224 : Holds entry 2224 2232 := @tile entry 2224 8 (by kernel_check_true)
private theorem part2232 : Holds entry 2232 2240 := @tile entry 2232 8 (by kernel_check_true)
private theorem part2240 : Holds entry 2240 2248 := @tile entry 2240 8 (by kernel_check_true)
private theorem part2248 : Holds entry 2248 2256 := @tile entry 2248 8 (by kernel_check_true)
private theorem part2256 : Holds entry 2256 2264 := @tile entry 2256 8 (by kernel_check_true)
private theorem part2264 : Holds entry 2264 2272 := @tile entry 2264 8 (by kernel_check_true)
private theorem part2272 : Holds entry 2272 2280 := @tile entry 2272 8 (by kernel_check_true)
private theorem part2280 : Holds entry 2280 2288 := @tile entry 2280 8 (by kernel_check_true)
private theorem part2288 : Holds entry 2288 2296 := @tile entry 2288 8 (by kernel_check_true)
private theorem part2296 : Holds entry 2296 2304 := @tile entry 2296 8 (by kernel_check_true)

theorem check2208 : Holds entry 2208 2304 := (join (join (join part2208 (join part2216 part2224)) (join part2232 (join part2240 part2248))) (join (join part2256 (join part2264 part2272)) (join part2280 (join part2288 part2296))))

end Levine.RawPhysical
