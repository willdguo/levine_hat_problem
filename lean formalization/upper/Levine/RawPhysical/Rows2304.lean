import Levine.RawPhysical.Tables

namespace Levine.RawPhysical

open SpaceCensus.CensusTable

set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

private theorem part2304 : Holds entry 2304 2312 := @tile entry 2304 8 (by kernel_check_true)
private theorem part2312 : Holds entry 2312 2320 := @tile entry 2312 8 (by kernel_check_true)
private theorem part2320 : Holds entry 2320 2328 := @tile entry 2320 8 (by kernel_check_true)
private theorem part2328 : Holds entry 2328 2336 := @tile entry 2328 8 (by kernel_check_true)
private theorem part2336 : Holds entry 2336 2344 := @tile entry 2336 8 (by kernel_check_true)
private theorem part2344 : Holds entry 2344 2352 := @tile entry 2344 8 (by kernel_check_true)
private theorem part2352 : Holds entry 2352 2360 := @tile entry 2352 8 (by kernel_check_true)
private theorem part2360 : Holds entry 2360 2368 := @tile entry 2360 8 (by kernel_check_true)
private theorem part2368 : Holds entry 2368 2376 := @tile entry 2368 8 (by kernel_check_true)
private theorem part2376 : Holds entry 2376 2384 := @tile entry 2376 8 (by kernel_check_true)
private theorem part2384 : Holds entry 2384 2392 := @tile entry 2384 8 (by kernel_check_true)
private theorem part2392 : Holds entry 2392 2400 := @tile entry 2392 8 (by kernel_check_true)

theorem check2304 : Holds entry 2304 2400 := (join (join (join part2304 (join part2312 part2320)) (join part2328 (join part2336 part2344))) (join (join part2352 (join part2360 part2368)) (join part2376 (join part2384 part2392))))

end Levine.RawPhysical
